using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PlantNurserySystem.Data;
using System.Threading.Tasks;

namespace PlantNurserySystem.Controllers
{
    // Inherit from SecureController so users must login to see the dashboard
    public class HomeController : SecureController
    {
        private readonly AppDbContext _context;

        public HomeController(AppDbContext context)
        {
            _context = context;
        }

        public async Task<IActionResult> Index()
        {
            // Count the records in each table
            ViewBag.PlantCount = await _context.Plants.CountAsync();
            ViewBag.CustomerCount = await _context.Customers.CountAsync();
            ViewBag.SupplierCount = await _context.Suppliers.CountAsync();

            return View();
        }
    }
}