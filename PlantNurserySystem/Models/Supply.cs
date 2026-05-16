using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PlantNurserySystem.Models
{
    [Table("supplies")]
    public class Supply
    {
        [Key]
        [Column("supply_id")]
        public int SupplyId { get; set; }

        [Column("name")]
        public string? Name { get; set; }

        [Column("type")]
        public string? Type { get; set; }

        [Column("stock_quantity")]
        public int? StockQuantity { get; set; }

        [Column("supplier_id")]
        public int? SupplierId { get; set; }

        [Column("price")]
        public decimal? Price { get; set; }
    }
}