using Microsoft.AspNetCore.Mvc;
using PlantNurserySystem.Data;
using PlantNurserySystem.Models;
using Microsoft.EntityFrameworkCore;

namespace PlantNurserySystem.Controllers
{
    public class PlantCategoriesController : Controller
    {
        private readonly AppDbContext _context;
        public PlantCategoriesController(AppDbContext context) => _context = context;

        public async Task<IActionResult> Index() => View(await _context.PlantCategories.ToListAsync());

        public IActionResult Create() => View();

        [HttpPost]
        public async Task<IActionResult> Create(PlantCategory category)
        {
            if (ModelState.IsValid)
            {
                _context.Add(category);
                await _context.SaveChangesAsync();
                return RedirectToAction(nameof(Index));
            }
            return View(category);
        }
        // Add Edit/Delete following the same pattern as Suppliers...
    }
}