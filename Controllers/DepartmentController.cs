using hospital.Models;
using Microsoft.AspNetCore.Mvc;
using System.Data;
using System.Data.SqlClient;

namespace hospital.Controllers
{
    public class DepartmentController : Controller
    {
        private readonly IConfiguration _configuration;

        public DepartmentController(IConfiguration configuration)
        {
            _configuration = configuration;
        }

        public IActionResult Index()
        {
            List<Department> departments = new List<Department>();
            string connectionStr = _configuration.GetConnectionString("DefaultConnection");

            using (SqlConnection conn = new SqlConnection(connectionStr))
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("SP_Department_SelectAll", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            departments.Add(new Department
                            {
                                DepartmentID = Convert.ToInt32(reader["DepartmentID"]),
                                DepartmentName = reader["DepartmentName"].ToString(),
                                Description = reader["Description"].ToString(),
                                IsActive = Convert.ToBoolean(reader["IsActive"]),
                                Created = Convert.ToDateTime(reader["Created"]),
                                Modified = Convert.ToDateTime(reader["Modified"]),
                                //UserID = Convert.ToInt32(reader["UserID"])
                            });
                        }
                    }
                }
            }

            return View("Index", departments);
        }


        public IActionResult AddDepartment(int? DepartmentID)
        {
            

            if (DepartmentID.HasValue)
            {
                string connectionstr = _configuration.GetConnectionString("DefaultConnection");

                DataTable dt = new DataTable();
                //Department model = new Department();
                using (SqlConnection conn = new SqlConnection(connectionstr))
                {
                    conn.Open();
                    using (SqlCommand cmd = conn.CreateCommand())
                    //using (SqlCommand cmd = new SqlCommand("SP_Department_SelectByPK", conn))
                   {
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.CommandText = "SP_Department_SelectByPK";
                        cmd.Parameters.AddWithValue("@DepartmentID", DepartmentID.Value);

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            dt.Load(reader);
                            //if (reader.Read())
                            //{
                            //    model.DepartmentID = Convert.ToInt32(reader["DepartmentID"]);
                            //    model.DepartmentName = reader["DepartmentName"].ToString();
                            //    model.Description = reader["Description"].ToString();
                            //    model.IsActive = Convert.ToBoolean(reader["IsActive"]);
                            //    model.Created = Convert.ToDateTime(reader["Created"]);
                            //    model.Modified = Convert.ToDateTime(reader["Modified"]);
                            //    //model.UserID = Convert.ToInt32(reader["UserID"]);
                            //}
                        }
                    }
                }
                if (dt.Rows.Count > 0)
                {
                    Department model = new Department();
                    foreach (DataRow dr in dt.Rows) {
                        model.DepartmentID = Convert.ToInt32(dr["DepartmentID"]);
                        model.DepartmentName = dr["DepartmentName"].ToString();
                        model.Description = dr["Description"].ToString();
                        model.IsActive = Convert.ToBoolean(dr["IsActive"]);
                        model.Created = Convert.ToDateTime(dr["Created"]);
                        model.Modified = Convert.ToDateTime(dr["Modified"]);
                    }
                    return View("AddDepartment", model);
                }

                
            }
            return View("AddDepartment", new Department());
        }


        [HttpPost]
        public IActionResult Save(Department model)
        {
            if (ModelState.IsValid)
            {
                string connStr = _configuration.GetConnectionString("DefaultConnection");

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    using (SqlCommand cmd = conn.CreateCommand())
                    {
                        cmd.CommandType = CommandType.StoredProcedure;

                        if (model.DepartmentID == 0)
                        {
                            cmd.CommandText = "SP_Department_Insert";
                            cmd.Parameters.AddWithValue("@Modified", DateTime.Now);
                        }
                        else
                        {
                            cmd.CommandText = "SP_Department_UpdateByPK";
                            cmd.Parameters.AddWithValue("@DepartmentID", model.DepartmentID);
                        }

                        cmd.Parameters.AddWithValue("@DepartmentName", model.DepartmentName);
                        cmd.Parameters.AddWithValue("@Description", model.Description ?? "");
                        cmd.Parameters.AddWithValue("@IsActive", model.IsActive);
                       
                        cmd.Parameters.AddWithValue("@UserID", 1); 

                        cmd.ExecuteNonQuery();
                    }
                }

                TempData["DepartmentMsg"] = "Record saved successfully!";
                return RedirectToAction("Index");
            }

            return View("AddDepartment", model);
        }


        public IActionResult Delete(int DepartmentID)
        {
            string connStr = _configuration.GetConnectionString("DefaultConnection");

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                using (SqlCommand sqlCommand = conn.CreateCommand())
                {
                    sqlCommand.CommandType = CommandType.StoredProcedure;
                    sqlCommand.CommandText = "SP_Department_DeleteByPK";
                    sqlCommand.Parameters.AddWithValue("@DepartmentID", DepartmentID);
                    sqlCommand.ExecuteNonQuery();
                }
            }

            TempData["DepartmentMsg"] = "Department deleted successfully!";
            return RedirectToAction("Index");
        }
    }
}
