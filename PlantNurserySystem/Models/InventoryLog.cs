using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PlantNurserySystem.Models
{
    [Table("inventory_logs")]
    public class InventoryLog
    {
        [Key]
        [Column("log_id")]
        public int LogId { get; set; }

        [Column("plant_id")]
        public int? PlantId { get; set; }

        [Column("change_type")]
        public string? ChangeType { get; set; } // e.g., "Sale", "Return", "Restock"

        [Column("quantity")]
        public int? Quantity { get; set; }

        [Column("log_date")]
        public DateTime LogDate { get; set; } = DateTime.Now;

        [Column("remarks")]
        public string? Remarks { get; set; }

        // Navigation Property for professional reporting
        [ForeignKey("PlantId")]
        public virtual Plant? Plant { get; set; }
    }
}