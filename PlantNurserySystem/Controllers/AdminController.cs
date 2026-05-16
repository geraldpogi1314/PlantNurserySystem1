using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Http;
using Microsoft.EntityFrameworkCore;
using PlantNurserySystem.Data;
using PlantNurserySystem.Models;

namespace PlantNurserySystem.Controllers
{
    public class AdminController : Controller
    {
        private readonly AppDbContext _context;

        public AdminController(AppDbContext context)
        {
            _context = context;
        }

        // --- HELPER METHOD: Security Check ---
        private bool IsAdmin()
        {
            return HttpContext.Session.GetString("UserRole") == "Admin";
        }

        // GET: Admin/Index (Displays Employee List)
        public async Task<IActionResult> Index()
        {
            if (!IsAdmin()) return RedirectToAction("Index", "Dashboard");

            var employees = await _context.Employees.ToListAsync();
            return View(employees);
        }

        // GET: Admin/Create
        public IActionResult Create()
        {
            if (!IsAdmin()) return RedirectToAction("Index", "Dashboard");
            return View();
        }

        // UPDATED POST: Admin/Create
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create([Bind("EmployeeId,Name,Role,Email,ContactNumber")] Employee employee, string username, string password)
        {
            if (!IsAdmin()) return RedirectToAction("Index", "Dashboard");

            if (ModelState.IsValid)
            {
                // 1. Save the Employee profile to the 'employees' table first
                _context.Add(employee);
                await _context.SaveChangesAsync(); // This generates the EmployeeId

                // 2. Create the login record in the 'users' table
                var userAccount = new User
                {
                    Username = username,
                    Password = password,
                    Role = employee.Role ?? "Staff",
                    EmployeeId = employee.EmployeeId // The Link
                };

                _context.Users.Add(userAccount);
                await _context.SaveChangesAsync();

                return RedirectToAction(nameof(Index));
            }
            return View(employee);
        }

        // GET: Admin/Edit/5
        public async Task<IActionResult> Edit(int? id)
        {
            if (!IsAdmin()) return RedirectToAction("Index", "Dashboard");
            if (id == null) return NotFound();

            var employee = await _context.Employees.FindAsync(id);
            if (employee == null) return NotFound();

            return View(employee);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, Employee employee)
        {
            if (!IsAdmin()) return RedirectToAction("Index", "Dashboard");

            if (ModelState.IsValid)
            {
                try
                {
                    _context.Update(employee);
                    await _context.SaveChangesAsync();
                }
                catch (DbUpdateConcurrencyException)
                {
                    if (!_context.Employees.Any(e => e.EmployeeId == id)) return NotFound();
                    else throw;
                }
                return RedirectToAction(nameof(Index));
            }
            return View(employee);
        }

        // UPDATED POST: Admin/Delete/5
        public async Task<IActionResult> Delete(int id)
        {
            if (!IsAdmin()) return RedirectToAction("Index", "Dashboard");

            // Find the linked user first to avoid Foreign Key errors
            var linkedUser = await _context.Users.FirstOrDefaultAsync(u => u.EmployeeId == id);
            if (linkedUser != null)
            {
                _context.Users.Remove(linkedUser);
            }

            var emp = await _context.Employees.FindAsync(id);
            if (emp != null)
            {
                _context.Employees.Remove(emp);
                await _context.SaveChangesAsync();
            }
            return RedirectToAction(nameof(Index));
        }

        public IActionResult SystemSettings()
        {
            if (!IsAdmin()) return RedirectToAction("Index", "Dashboard");
            return View();
        }
    }
}