using PlantNurserySystem.Models;
using System.Linq;

namespace PlantNurserySystem.Data
{
    public static class DbInitializer
    {
        public static void Initialize(AppDbContext context)
        {
            context.Database.EnsureCreated();

            if (context.Plants.Any()) return;

            // 1. Seed a Supplier first (Normalized Relationship)
            var supplier = new Supplier { Name = "Botanical Wholesale Ltd", Contact = "0911-222-3333" };
            context.Suppliers.Add(supplier);
            context.SaveChanges();

            // 2. Generate 5,000 Plants
            var species = new[] { "Fern", "Succulent", "Palm", "Tropical", "Indoor" };
            for (int i = 1; i <= 5000; i++)
            {
                context.Plants.Add(new Plant
                {
                    Name = $"Plant-{i:D4}",
                    Species = species[new Random().Next(species.Length)],
                    Price = new Random().Next(100, 5000),
                    StockQuantity = new Random().Next(10, 100),
                    SupplierId = supplier.SupplierId
                });

                if (i % 1000 == 0) context.SaveChanges(); // Performance batching
            }
            context.SaveChanges();
        }
    }
}