using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PlantNurserySystem.Data;
using PlantNurserySystem.Models;

namespace PlantNurserySystem.Controllers
{
    public class SuppliersController : SecureController
    {
        private readonly AppDbContext _context;

        public SuppliersController(AppDbContext context)
        {
            _context = context;
        }

        // =========================================================
        // INDEX
        // =========================================================
        public async Task<IActionResult> Index()
        {
            return View(await _context.Suppliers.ToListAsync());
        }

        // =========================================================
        // CREATE - GET
        // =========================================================
        public IActionResult Create()
        {
            return View();
        }

        // =========================================================
        // CREATE - POST
        // =========================================================
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create(Supplier supplier)
        {
            // =========================
            // MANUAL VALIDATION
            // =========================

            // NAME
            if (string.IsNullOrWhiteSpace(supplier.Name))
            {
                ModelState.AddModelError("Name", "Supplier name is required.");
            }
            else if (supplier.Name.Length < 3)
            {
                ModelState.AddModelError("Name", "Supplier name must be at least 3 characters.");
            }

            // EMAIL
            if (string.IsNullOrWhiteSpace(supplier.Email))
            {
                ModelState.AddModelError("Email", "Email address is required.");
            }
            else if (!new System.ComponentModel.DataAnnotations.EmailAddressAttribute()
                .IsValid(supplier.Email))
            {
                ModelState.AddModelError("Email", "Invalid email format.");
            }

            // CONTACT
            if (string.IsNullOrWhiteSpace(supplier.Contact))
            {
                ModelState.AddModelError("Contact", "Contact number is required.");
            }
            else if (supplier.Contact.Length != 11)
            {
                ModelState.AddModelError("Contact", "Contact number must be 11 digits.");
            }
            else if (!supplier.Contact.All(char.IsDigit))
            {
                ModelState.AddModelError("Contact", "Contact number must contain numbers only.");
            }

            // ADDRESS
            if (string.IsNullOrWhiteSpace(supplier.Address))
            {
                ModelState.AddModelError("Address", "Business address is required.");
            }
            else if (supplier.Address.Length < 10)
            {
                ModelState.AddModelError("Address", "Address must be at least 10 characters.");
            }

            // =========================
            // SAVE
            // =========================
            if (ModelState.IsValid)
            {
                _context.Suppliers.Add(supplier);
                await _context.SaveChangesAsync();

                TempData["Success"] = "Supplier created successfully.";

                return RedirectToAction(nameof(Index));
            }

            return View(supplier);
        }

        // =========================================================
        // EDIT - GET
        // =========================================================
        public async Task<IActionResult> Edit(int id)
        {
            var supplier = await _context.Suppliers.FindAsync(id);

            if (supplier == null)
            {
                return NotFound();
            }

            return View(supplier);
        }

        // =========================================================
        // EDIT - POST
        // =========================================================
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(Supplier supplier)
        {
            // =========================
            // MANUAL VALIDATION
            // =========================

            // NAME
            if (string.IsNullOrWhiteSpace(supplier.Name))
            {
                ModelState.AddModelError("Name", "Supplier name is required.");
            }
            else if (supplier.Name.Length < 3)
            {
                ModelState.AddModelError("Name", "Supplier name must be at least 3 characters.");
            }

            // EMAIL
            if (string.IsNullOrWhiteSpace(supplier.Email))
            {
                ModelState.AddModelError("Email", "Email address is required.");
            }
            else if (!new System.ComponentModel.DataAnnotations.EmailAddressAttribute()
                .IsValid(supplier.Email))
            {
                ModelState.AddModelError("Email", "Invalid email format.");
            }

            // CONTACT
            if (string.IsNullOrWhiteSpace(supplier.Contact))
            {
                ModelState.AddModelError("Contact", "Contact number is required.");
            }
            else if (supplier.Contact.Length != 11)
            {
                ModelState.AddModelError("Contact", "Contact number must be exactly 11 digits.");
            }
            else if (!supplier.Contact.All(char.IsDigit))
            {
                ModelState.AddModelError("Contact", "Contact number must contain numbers only.");
            }

            // ADDRESS
            if (string.IsNullOrWhiteSpace(supplier.Address))
            {
                ModelState.AddModelError("Address", "Business address is required.");
            }
            else if (supplier.Address.Length < 10)
            {
                ModelState.AddModelError("Address", "Address must be at least 10 characters.");
            }

            // =========================
            // UPDATE
            // =========================
            if (ModelState.IsValid)
            {
                try
                {
                    _context.Suppliers.Update(supplier);
                    await _context.SaveChangesAsync();

                    TempData["Success"] = "Supplier updated successfully.";
                }
                catch (DbUpdateConcurrencyException)
                {
                    if (!_context.Suppliers.Any(e => e.SupplierId == supplier.SupplierId))
                    {
                        return NotFound();
                    }

                    throw;
                }

                return RedirectToAction(nameof(Index));
            }

            return View(supplier);
        }

        // =========================================================
        // DELETE - GET
        // =========================================================
        public async Task<IActionResult> Delete(int id)
        {
            var supplier = await _context.Suppliers.FindAsync(id);

            if (supplier == null)
            {
                return NotFound();
            }

            return View(supplier);
        }

        // =========================================================
        // DELETE - POST
        // =========================================================
        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int id)
        {
            var supplier = await _context.Suppliers.FindAsync(id);

            if (supplier != null)
            {
                _context.Suppliers.Remove(supplier);
                await _context.SaveChangesAsync();

                TempData["Success"] = "Supplier deleted successfully.";
            }

            return RedirectToAction(nameof(Index));
        }
    }
}