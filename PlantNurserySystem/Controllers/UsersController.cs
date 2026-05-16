using Microsoft.AspNetCore.Mvc;
using PlantNurserySystem.Data;
using PlantNurserySystem.Models;
using Microsoft.EntityFrameworkCore;

namespace PlantNurserySystem.Controllers
{
    public class UsersController : Controller
    {
        private readonly AppDbContext _context;
        // Hardcoded protection identifier
        private const string ProtectedAdmin = "admin";

        public UsersController(AppDbContext context) => _context = context;

        // GET: Users
        public async Task<IActionResult> Index() => View(await _context.Users.ToListAsync());

        // GET: Users/Create
        public IActionResult Create() => View();

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create(User user)
        {
            if (ModelState.IsValid)
            {
                _context.Add(user);
                await _context.SaveChangesAsync();
                return RedirectToAction(nameof(Index));
            }
            return View(user);
        }

        // GET: Users/Delete/5
        public async Task<IActionResult> Delete(int? id)
        {
            if (id == null) return NotFound();

            var user = await _context.Users.FirstOrDefaultAsync(m => m.UserId == id);

            if (user == null) return NotFound();

            // SECURITY: Block the delete view for the super admin
            if (user.Username.ToLower() == ProtectedAdmin)
            {
                return RedirectToAction(nameof(Index));
            }

            return View(user);
        }

        // POST: Users/Delete/5
        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int id)
        {
            var user = await _context.Users.FindAsync(id);

            // SECURITY: Final backend check before removing from database
            if (user != null && user.Username.ToLower() != ProtectedAdmin)
            {
                _context.Users.Remove(user);
                await _context.SaveChangesAsync();
            }
            return RedirectToAction(nameof(Index));
        }
    }
}