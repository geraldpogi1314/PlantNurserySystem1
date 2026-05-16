using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PlantNurserySystem.Models
{
    [Table("analytics")]
    public class Analytics
    {
        [Key]
        [Column("analytics_id")]
        public int AnalyticsId { get; set; }

        [Column("plant_id")]
        public int? PlantId { get; set; }

        [Column("total_sold")]
        public int? TotalSold { get; set; }

        [Column("total_revenue")]
        public decimal? TotalRevenue { get; set; }

        [Column("report_date")]
        public DateTime? ReportDate { get; set; }
    }
}