using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PlantNurserySystem.Models
{
    [Table("employees")]
    public class Employee
    {
        [Key]
        [Column("employee_id")]
        public int EmployeeId { get; set; }

        [Column("name")]
        public string Name { get; set; } = string.Empty;

        [Column("role")]
        public string? Role { get; set; }

        [Column("email")]
        public string? Email { get; set; }

        [Column("contact_number")]
        public string? ContactNumber { get; set; }
    }
}