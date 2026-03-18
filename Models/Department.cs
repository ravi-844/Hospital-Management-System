using System.ComponentModel;
using System.ComponentModel.DataAnnotations;

namespace hospital.Models
{
    public class Department
    {
        public int DepartmentID { get; set; }
        [Required]
        [DisplayName("Department Name")]
        public string DepartmentName { get; set; }
        [Required]
        [DisplayName("Description")]
        public string Description { get; set; }
      
        public bool IsActive {  get; set; }
       
        public DateTime Created { get; set; }
        public DateTime Modified { get; set; }
        public int UserID { get; set; }
      
    }
}
