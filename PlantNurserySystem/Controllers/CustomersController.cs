using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PlantNurserySystem.Data;
using PlantNurserySystem.Models;

namespace PlantNurserySystem.Controllers
{
    public class CustomersController : SecureController
    {
        private readonly AppDbContext _context;

        // Dependency Injection to access the Database Context
        public CustomersController(AppDbContext context)
        {
            _context = context;
        }

        // 1. READ (INDEX) - Display all customers
        // URL: /Customers
        public async Task<IActionResult> Index()
        {
            // .ToListAsync() requires 'using Microsoft.EntityFrameworkCore;'
            var customers = await _context.Customers.ToListAsync();
            return View(customers);
        }

        // 2. CREATE (GET) - Show the empty form
        // URL: /Customers/Create
        public IActionResult Create()
        {
            return View();
        }

        // 3. CREATE (POST) - Save the new customer to MySQL
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create(Customer customer)
        {
            if (ModelState.IsValid)
            {
                _context.Add(customer);
                await _context.SaveChangesAsync();
                return RedirectToAction(nameof(Index));
            }
            return View(customer);
        }

        // 4. EDIT (GET) - Find customer by ID and show their data in a form
        // URL: /Customers/Edit/5
        public async Task<IActionResult> Edit(int id)
        {
            var customer = await _context.Customers.FindAsync(id);
            if (customer == null)
            {
                return NotFound();
            }
            return View(customer);
        }

        // 5. EDIT (POST) - Save the updated changes
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, Customer customer)
        {
            // Security check: ensure the ID in the URL matches the ID in the form
            if (id != customer.CustomerId)
            {
                return NotFound();
            }

            if (ModelState.IsValid)
            {
                try
                {
                    _context.Update(customer);
                    await _context.SaveChangesAsync();
                }
                catch (DbUpdateConcurrencyException)
                {
                    if (!_context.Customers.Any(e => e.CustomerId == customer.CustomerId))
                    {
                        return NotFound();
                    }
                    else
                    {
                        throw;
                    }
                }
                return RedirectToAction(nameof(Index));
            }
            return View(customer);
        }

        // 6. DELETE (GET) - Show confirmation page
        // URL: /Customers/Delete/5
        public async Task<IActionResult> Delete(int id)
        {
            var customer = await _context.Customers.FindAsync(id);
            if (customer == null)
            {
                return NotFound();
            }
            return View(customer);
        }

        // 7. DELETE (POST) - Actually remove the record from the database
        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int id)
        {
            var customer = await _context.Customers.FindAsync(id);
            if (customer != null)
            {
                _context.Customers.Remove(customer);
                await _context.SaveChangesAsync();
            }
            return RedirectToAction(nameof(Index));
        }
    }
}