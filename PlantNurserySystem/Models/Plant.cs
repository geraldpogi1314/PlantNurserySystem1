using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PlantNurserySystem.Models
{
    [Table("plants")]
    public class Plant
    {
        [Key]
        [Column("plant_id")]
        public int PlantId { get; set; }

        [Required(ErrorMessage = "Plant name is required")]
        [Column("name")]
        // FIX: Added string.Empty to resolve "Non-null value" warning
        public string Name { get; set; } = string.Empty;

        // FIX: Added the missing Species property
        [Column("species")]
        public string? Species { get; set; }

        [Required(ErrorMessage = "Price is required")]
        [Column("price")]
        public decimal Price { get; set; }

        [Required(ErrorMessage = "Stock quantity is required")]
        [Column("stock_quantity")]
        public int StockQuantity { get; set; }

        [Required(ErrorMessage = "Please select a supplier")]
        [Column("supplier_id")]
        public int SupplierId { get; set; }

        [ForeignKey("SupplierId")]
        public virtual Supplier? Supplier { get; set; }
    }
}