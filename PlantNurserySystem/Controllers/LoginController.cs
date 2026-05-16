using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PlantNurserySystem.Data;
using PlantNurserySystem.Models;
using Microsoft.AspNetCore.Http;

namespace PlantNurserySystem.Controllers
{
    public class LoginController : Controller
    {
        private readonly AppDbContext _context;

        public LoginController(AppDbContext context)
        {
            _context = context;
        }

        [HttpGet]
        public IActionResult Index()
        {
            if (HttpContext.Session.GetString("Username") != null)
            {
                return RedirectToAction("Index", "Dashboard");
            }
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Index(string username, string password)
        {
            // 1. First, find the user account without the Join (Include)
            // This prevents the 'EmployeeId1' exception from firing
            var userAccount = await _context.Users
                .AsNoTracking()
                .FirstOrDefaultAsync(u => u.Username == username && u.Password == password);

            if (userAccount != null)
            {
                HttpContext.Session.Clear();

                // 2. Now manually fetch the Employee name using the EmployeeId found
                string displayName = userAccount.Username;
                if (userAccount.EmployeeId.HasValue)
                {
                    var employee = await _context.Employees
                        .AsNoTracking()
                        .FirstOrDefaultAsync(e => e.EmployeeId == userAccount.EmployeeId);

                    if (employee != null)
                    {
                        displayName = employee.Name;
                    }
                }

                // 3. Set Session Data
                HttpContext.Session.SetString("Username", userAccount.Username);
                HttpContext.Session.SetString("DisplayName", displayName);
                HttpContext.Session.SetString("UserRole", userAccount.Role ?? "Staff");

                return RedirectToAction("Index", "Dashboard");
            }

            ViewBag.Error = "Access Denied: Invalid credentials.";
            return View();
        }

        public IActionResult Logout()
        {
            HttpContext.Session.Clear();
            return RedirectToAction("Index");
        }
    }
}