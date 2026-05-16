using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using PlantNurserySystem.Data;
using PlantNurserySystem.Models;

namespace PlantNurserySystem.Controllers
{
    public class OrdersController : SecureController
    {
        private readonly AppDbContext _context;

        public OrdersController(AppDbContext context)
        {
            _context = context;
        }

        // ================= INDEX =================
        public async Task<IActionResult> Index()
        {
            var orders = await _context.Orders
                .Include(o => o.Customer)
                .OrderByDescending(o => o.OrderDate)
                .ToListAsync();

            return View(orders);
        }

        // ================= DETAILS =================
        public async Task<IActionResult> Details(int? id)
        {
            if (id == null) return NotFound();

            var order = await _context.Orders
                .Include(o => o.Customer)
                .Include(o => o.OrderItems)
                    .ThenInclude(i => i.Plant)
                .FirstOrDefaultAsync(o => o.OrderId == id);

            if (order == null) return NotFound();

            return View(order);
        }

        // ================= CREATE (GET) =================
        public IActionResult Create()
        {
            ViewBag.CustomerId = new SelectList(_context.Customers, "CustomerId", "Name");
            ViewBag.PlantsList = _context.Plants.AsNoTracking().Where(p => p.StockQuantity > 0).ToList();

            // ✅ FIX: Returning a new Order object prevents the ViewDataDictionary type mismatch error
            return View(new Order());
        }

        // ================= CREATE (POST) =================
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create(Order order, List<OrderItem> items, string PaymentMethod)
        {
            // Remove auto-generated/navigation fields from validation
            ModelState.Remove("Customer");
            ModelState.Remove("OrderItems");
            ModelState.Remove("OrderDate");

            if (items == null || items.Count == 0)
            {
                TempData["Error"] = "Please add at least one plant to the sale.";
                return Reload(order);
            }

            if (string.IsNullOrEmpty(PaymentMethod))
            {
                TempData["Error"] = "Please select a payment method.";
                return Reload(order);
            }

            using var transaction = await _context.Database.BeginTransactionAsync();

            try
            {
                // 1. Initialize and Save Order Header
                order.OrderDate = DateTime.Now;
                order.Status = "Completed";
                order.TotalAmount = 0; // Will update after calculating items

                _context.Orders.Add(order);
                await _context.SaveChangesAsync();

                decimal finalTotal = 0;

                // 2. Process Items and Inventory
                foreach (var item in items)
                {
                    var plant = await _context.Plants.FindAsync(item.PlantId);
                    if (plant == null) continue;

                    if (plant.StockQuantity < item.Quantity)
                    {
                        throw new Exception($"Insufficient stock for {plant.Name}.");
                    }

                    item.UnitPrice = plant.Price;
                    item.SubTotal = item.Quantity * item.UnitPrice;
                    item.OrderId = order.OrderId;

                    plant.StockQuantity -= item.Quantity;
                    _context.Update(plant);

                    _context.OrderItems.Add(item);
                    finalTotal += item.SubTotal;
                }

                // 3. Update Order Total
                order.TotalAmount = finalTotal;
                _context.Update(order);

                // 4. Create and Save the Payment record
                var payment = new Payment
                {
                    OrderId = order.OrderId,
                    Amount = finalTotal,
                    PaymentMethod = PaymentMethod,
                    PaymentDate = DateTime.Now
                };

                _context.Payments.Add(payment);

                await _context.SaveChangesAsync();
                await transaction.CommitAsync();

                TempData["Success"] = "Transaction and Payment completed successfully!";
                return RedirectToAction(nameof(Index));
            }
            catch (Exception ex)
            {
                await transaction.RollbackAsync();
                TempData["Error"] = "Critical Error: " + ex.Message;
                return Reload(order);
            }
        }

        // ================= EDIT (GET) =================
        public async Task<IActionResult> Edit(int? id)
        {
            if (id == null) return NotFound();

            var order = await _context.Orders.FindAsync(id);
            if (order == null) return NotFound();

            ViewBag.CustomerId = new SelectList(_context.Customers, "CustomerId", "Name", order.CustomerId);
            return View(order);
        }

        // ================= EDIT (POST) =================
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, Order order)
        {
            if (id != order.OrderId) return NotFound();

            try
            {
                var existingOrder = await _context.Orders.FindAsync(id);
                if (existingOrder == null) return NotFound();

                existingOrder.CustomerId = order.CustomerId;
                existingOrder.Status = order.Status;

                _context.Update(existingOrder);
                await _context.SaveChangesAsync();

                TempData["Success"] = "Order updated.";
                return RedirectToAction(nameof(Index));
            }
            catch (DbUpdateConcurrencyException)
            {
                return NotFound();
            }
        }

        // ================= DELETE =================
        public async Task<IActionResult> Delete(int? id)
        {
            if (id == null) return NotFound();

            var order = await _context.Orders
                .Include(o => o.Customer)
                .FirstOrDefaultAsync(m => m.OrderId == id);

            if (order == null) return NotFound();

            return View(order);
        }

        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int OrderId) // Changed 'id' to 'OrderId'
        {
            var order = await _context.Orders
                .Include(o => o.OrderItems)
                .FirstOrDefaultAsync(o => o.OrderId == OrderId); // Use OrderId here

            if (order != null)
            {
                using var transaction = await _context.Database.BeginTransactionAsync();
                try
                {
                    // Return stock to inventory
                    foreach (var item in order.OrderItems)
                    {
                        var plant = await _context.Plants.FindAsync(item.PlantId);
                        if (plant != null) plant.StockQuantity += item.Quantity;
                    }

                    // Delete associated payments first (if they exist)
                    var payments = _context.Payments.Where(p => p.OrderId == OrderId);
                    _context.Payments.RemoveRange(payments);

                    _context.OrderItems.RemoveRange(order.OrderItems);
                    _context.Orders.Remove(order);

                    await _context.SaveChangesAsync();
                    await transaction.CommitAsync();
                    TempData["Success"] = "Order deleted and stock returned.";
                }
                catch (Exception ex)
                {
                    await transaction.RollbackAsync();
                    TempData["Error"] = "Failed to delete order: " + ex.Message;
                }
            }

            return RedirectToAction(nameof(Index));
        }

        // ================= HELPER =================
        private IActionResult Reload(Order order)
        {
            ViewBag.CustomerId = new SelectList(_context.Customers, "CustomerId", "Name", order.CustomerId);
            ViewBag.PlantsList = _context.Plants.AsNoTracking().ToList();
            return View("Create", order);
        }
    }
}