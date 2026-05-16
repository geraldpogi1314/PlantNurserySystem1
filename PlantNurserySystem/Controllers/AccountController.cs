using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PlantNurserySystem.Data;
using PlantNurserySystem.Models;
using Microsoft.AspNetCore.Http;

namespace PlantNurserySystem.Controllers
{
    public class AccountController : Controller
    {
        private readonly AppDbContext _context;

        public AccountController(AppDbContext context)
        {
            _context = context;
        }

        [HttpGet]
        public IActionResult Login()
        {
            // If session already exists, jump straight to Dashboard
            if (HttpContext.Session.GetString("Username") != null)
            {
                return RedirectToAction("Index", "Dashboard");
            }
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Login(string username, string password)
        {
            // IMPORTANT: We include the 'Employee' profile so we can get the real Name
            var user = await _context.Users
                .Include(u => u.Employee)
                .FirstOrDefaultAsync(u => u.Username == username && u.Password == password);

            if (user != null)
            {
                // STEP 1: Clear any previous data
                HttpContext.Session.Clear();

                // STEP 2: Logic for Display Name
                // If an employee profile exists, use their real Name. If not, use the Username.
                string displayName = user.Employee?.Name ?? user.Username;
                string userRole = user.Role ?? "Staff";

                // STEP 3: Set Sessions to match your _Layout aesthetic
                HttpContext.Session.SetString("Username", user.Username);
                HttpContext.Session.SetString("DisplayName", displayName);
                HttpContext.Session.SetString("UserRole", userRole);

                return RedirectToAction("Index", "Dashboard");
            }

            // Error handling
            ViewBag.Error = "Access Denied: Invalid credentials.";
            return View();
        }

        // FULL LOGOUT LOGIC
        public IActionResult Logout()
        {
            // Wipe the session data completely
            HttpContext.Session.Clear();

            // Return to login screen
            return RedirectToAction("Login", "Account");
        }
    }
}