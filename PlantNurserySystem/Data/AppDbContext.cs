using Microsoft.EntityFrameworkCore;
using PlantNurserySystem.Models;

namespace PlantNurserySystem.Data
{
    public class AppDbContext : DbContext
    {
        public AppDbContext(DbContextOptions<AppDbContext> options)
            : base(options)
        {
        }

        public DbSet<Plant> Plants { get; set; }
        public DbSet<PlantCategory> PlantCategories { get; set; }
        public DbSet<Supplier> Suppliers { get; set; }
        public DbSet<Customer> Customers { get; set; }
        public DbSet<Employee> Employees { get; set; }
        public DbSet<Order> Orders { get; set; }
        public DbSet<OrderItem> OrderItems { get; set; }
        public DbSet<Payment> Payments { get; set; }
        public DbSet<InventoryLog> InventoryLogs { get; set; }
        public DbSet<Analytics> Analytics { get; set; }
        public DbSet<Supply> Supplies { get; set; }
        public DbSet<User> Users { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            // CUSTOMER
            modelBuilder.Entity<Customer>(entity =>
            {
                entity.ToTable("customers");

                entity.HasKey(e => e.CustomerId);

                entity.Property(e => e.CustomerId)
                      .HasColumnName("customer_id");

                entity.Property(e => e.Name)
                      .HasColumnName("name");

                entity.Property(e => e.Email)
                      .HasColumnName("email");

                entity.Property(e => e.ContactNumber)
                      .HasColumnName("contact_number");

                entity.Property(e => e.Address)
                      .HasColumnName("address");
            });

            // EMPLOYEE
            modelBuilder.Entity<Employee>(entity =>
            {
                entity.ToTable("employees");

                entity.HasKey(e => e.EmployeeId);

                entity.Property(e => e.EmployeeId)
                      .HasColumnName("employee_id");

                entity.Property(e => e.Name)
                      .HasColumnName("name");

                entity.Property(e => e.Role)
                      .HasColumnName("role");

                entity.Property(e => e.Email)
                      .HasColumnName("email");

                entity.Property(e => e.ContactNumber)
                      .HasColumnName("contact_number");
            });

            // USERS
            modelBuilder.Entity<User>(entity =>
            {
                entity.ToTable("users");

                entity.HasKey(e => e.UserId);

                entity.Property(e => e.UserId)
                      .HasColumnName("UserId");

                entity.Property(e => e.Username)
                      .HasColumnName("Username");

                entity.Property(e => e.Password)
                      .HasColumnName("Password");

                entity.Property(e => e.Role)
                      .HasColumnName("Role");

                entity.Property(e => e.EmployeeId)
                      .HasColumnName("EmployeeId");

                // FIXED RELATIONSHIP
                entity.HasOne(u => u.Employee)
                      .WithMany()
                      .HasForeignKey(u => u.EmployeeId)
                      .OnDelete(DeleteBehavior.Cascade);
            });

            // ORDERS
            modelBuilder.Entity<Order>(entity =>
            {
                entity.ToTable("orders");

                entity.HasKey(e => e.OrderId);

                entity.Property(e => e.OrderId)
                      .HasColumnName("order_id");

                entity.Property(e => e.CustomerId)
                      .HasColumnName("customer_id");

                entity.Property(e => e.EmployeeId)
                      .HasColumnName("employee_id");

                entity.Property(e => e.OrderDate)
                      .HasColumnName("order_date");

                entity.Property(e => e.TotalAmount)
                      .HasColumnName("total_amount")
                      .HasColumnType("decimal(18,2)");

                entity.Property(e => e.Status)
                      .HasColumnName("status");
            });

            // ORDER ITEMS
            modelBuilder.Entity<OrderItem>(entity =>
            {
                entity.ToTable("order_items");

                entity.HasKey(e => e.OrderItemId);

                entity.Property(e => e.OrderItemId)
                      .HasColumnName("order_item_id");

                entity.Property(e => e.OrderId)
                      .HasColumnName("order_id");

                entity.Property(e => e.PlantId)
                      .HasColumnName("plant_id");

                entity.Property(e => e.Quantity)
                      .HasColumnName("quantity");

                entity.Property(e => e.UnitPrice)
                      .HasColumnName("price")
                      .HasColumnType("decimal(18,2)");
            });

            // PLANTS
            modelBuilder.Entity<Plant>(entity =>
            {
                entity.ToTable("plants");

                entity.HasKey(e => e.PlantId);

                entity.Property(e => e.PlantId)
                      .HasColumnName("plant_id");

                entity.Property(e => e.Name)
                      .HasColumnName("name");

                entity.Property(e => e.StockQuantity)
                      .HasColumnName("stock_quantity");

                entity.Property(e => e.Price)
                      .HasColumnName("price")
                      .HasColumnType("decimal(18,2)");
            });

            // INVENTORY LOGS
            modelBuilder.Entity<InventoryLog>(entity =>
            {
                entity.ToTable("inventory_logs");

                entity.HasKey(e => e.LogId);

                entity.Property(e => e.LogId)
                      .HasColumnName("log_id");

                entity.Property(e => e.PlantId)
                      .HasColumnName("plant_id");

                entity.Property(e => e.Quantity)
                      .HasColumnName("quantity");

                entity.Property(e => e.ChangeType)
                      .HasColumnName("change_type");

                entity.Property(e => e.LogDate)
                      .HasColumnName("log_date");

                entity.Property(e => e.Remarks)
                      .HasColumnName("remarks");
            });

            // OTHER TABLES
            modelBuilder.Entity<PlantCategory>()
                        .ToTable("plant_categories");

            modelBuilder.Entity<Supplier>()
                        .ToTable("suppliers");

            modelBuilder.Entity<Payment>()
                        .ToTable("payments");

            modelBuilder.Entity<Analytics>()
                        .ToTable("analytics");

            modelBuilder.Entity<Supply>()
                        .ToTable("supplies");
        }
    }
}