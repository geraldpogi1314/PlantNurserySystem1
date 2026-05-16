using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using PlantNurserySystem.Data;
using PlantNurserySystem.Models;

namespace PlantNurserySystem.Controllers
{
    public class PlantsController : Controller
    {
        private readonly AppDbContext _context;

        public PlantsController(AppDbContext context) => _context = context;

        // ================= INDEX =================
        public async Task<IActionResult> Index(string searchString)
        {
            var query = _context.Plants.Include(p => p.Supplier).AsNoTracking();

            if (!string.IsNullOrEmpty(searchString))
            {
                query = query.Where(s => s.Name.Contains(searchString) ||
                                       (s.Species != null && s.Species.Contains(searchString)));
                ViewData["CurrentFilter"] = searchString;
            }

            var result = await query.OrderByDescending(p => p.PlantId).ToListAsync();
            return View(result);
        }

        // ================= DETAILS =================
        public async Task<IActionResult> Details(int? id)
        {
            if (id == null) return NotFound();

            var plant = await _context.Plants
                .Include(p => p.Supplier)
                .AsNoTracking()
                .FirstOrDefaultAsync(m => m.PlantId == id);

            if (plant == null) return NotFound();

            return View(plant);
        }

        // ================= CREATE =================
        public async Task<IActionResult> Create()
        {
            var suppliers = await _context.Suppliers.AsNoTracking().ToListAsync();
            ViewData["SupplierId"] = new SelectList(suppliers, "SupplierId", "Name");
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create([Bind("Name,Species,Price,StockQuantity,SupplierId")] Plant plant)
        {
            if (ModelState.IsValid)
            {
                _context.Add(plant);
                await _context.SaveChangesAsync();
                TempData["Success"] = "New plant added to inventory!";
                return RedirectToAction(nameof(Index));
            }

            var suppliers = await _context.Suppliers.AsNoTracking().ToListAsync();
            ViewData["SupplierId"] = new SelectList(suppliers, "SupplierId", "Name", plant.SupplierId);
            return View(plant);
        }

        // ================= EDIT =================
        public async Task<IActionResult> Edit(int? id)
        {
            if (id == null) return NotFound();

            var plant = await _context.Plants.FindAsync(id);
            if (plant == null) return NotFound();

            var suppliers = await _context.Suppliers.AsNoTracking().ToListAsync();
            ViewData["SupplierId"] = new SelectList(suppliers, "SupplierId", "Name", plant.SupplierId);
            return View(plant);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, [Bind("PlantId,Name,Species,Price,StockQuantity,SupplierId")] Plant plant)
        {
            if (id != plant.PlantId) return NotFound();

            if (ModelState.IsValid)
            {
                try
                {
                    _context.Update(plant);
                    await _context.SaveChangesAsync();
                    TempData["Success"] = "Inventory updated successfully.";
                }
                catch (DbUpdateConcurrencyException)
                {
                    if (!await PlantExists(plant.PlantId)) return NotFound();
                    else throw;
                }
                return RedirectToAction(nameof(Index));
            }

            var suppliers = await _context.Suppliers.AsNoTracking().ToListAsync();
            ViewData["SupplierId"] = new SelectList(suppliers, "SupplierId", "Name", plant.SupplierId);
            return View(plant);
        }

        // ================= DELETE (GET) =================
        // This loads the page shown in your screenshot
        public async Task<IActionResult> Delete(int? id)
        {
            if (id == null) return NotFound();

            var plant = await _context.Plants
                .Include(p => p.Supplier)
                .AsNoTracking()
                .FirstOrDefaultAsync(m => m.PlantId == id);

            if (plant == null) return NotFound();

            return View(plant);
        }

        // ================= DELETE (POST) =================
        // FIX: Changed parameter name from 'id' to 'PlantId' to match the View's hidden input
        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int PlantId)
        {
            var plant = await _context.Plants.FindAsync(PlantId);
            if (plant != null)
            {
                try
                {
                    _context.Plants.Remove(plant);
                    await _context.SaveChangesAsync();
                    TempData["Success"] = "Plant removed successfully.";
                }
                catch (DbUpdateException)
                {
                    // If 'isda' is tied to an existing Order, the DB will block deletion
                    TempData["Error"] = "Cannot delete: This plant has existing sales records.";
                }
            }
            return RedirectToAction(nameof(Index));
        }

        private async Task<bool> PlantExists(int id)
        {
            return await _context.Plants.AnyAsync(e => e.PlantId == id);
        }
    }
}