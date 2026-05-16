using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PlantNurserySystem.Controllers;
using PlantNurserySystem.Data;
using System.Linq;
using System.Threading.Tasks;

public class DashboardController : SecureController
{
    private readonly AppDbContext _context;

    public DashboardController(AppDbContext context)
    {
        _context = context;
    }

    public async Task<IActionResult> Index(string searchQuery)
    {
        // 1. Calculate Total Revenue with null handling
        ViewBag.TotalRevenue = await _context.Orders.SumAsync(o => (decimal?)o.TotalAmount) ?? 0m;

        // 2. Count Total Orders
        ViewBag.OrderCount = await _context.Orders.CountAsync();

        // 3. Count Total Customers
        ViewBag.CustomerCount = await _context.Customers.CountAsync();

        // 4. Build query with Include for the 'Client' column
        var ordersQuery = _context.Orders.Include(o => o.Customer).AsQueryable();

        // 5. Apply Search Filter with Null-Safety
        if (!string.IsNullOrEmpty(searchQuery))
        {
            ordersQuery = ordersQuery.Where(o =>
                (o.Customer != null && o.Customer.Name.Contains(searchQuery)) ||
                (o.Status != null && o.Status.Contains(searchQuery)) ||
                o.OrderId.ToString().Contains(searchQuery));

            ViewData["CurrentFilter"] = searchQuery;
        }

        // 6. Get the 5 most recent results
        var recentOrders = await ordersQuery
            .OrderByDescending(o => o.OrderDate)
            .Take(5)
            .ToListAsync();

        return View(recentOrders);
    }
}