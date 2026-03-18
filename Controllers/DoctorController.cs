using hospital.Models;
using Microsoft.AspNetCore.Mvc;
using System.Data;
using System.Data.SqlClient;
using System.Numerics;

namespace hospital.Controllers
{
    public class DoctorController : Controller
    {
        private readonly IConfiguration _configuration;

        public DoctorController(IConfiguration configuration)
        {
            _configuration = configuration;
        }
        public IActionResult Index()
        {
            List<Doctor> doctors = new List<Doctor>();
            string connectionStr = _configuration.GetConnectionString("DefaultConnection");

            using (SqlConnection conn = new SqlConnection(connectionStr))
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("SP_Doctor_SelectAll", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            doctors.Add(new Doctor
                            {
                               DoctorID = Convert.ToInt32(reader["DoctorID"]),
                               Name = reader["Name"].ToString(),
                                Phone= reader["Phone"].ToString(),
                        
                                Email = reader["Email"].ToString(),
                                Qualification= reader["Qualification"].ToString(),
                                Specialization= reader["Specialization"].ToString(),
                                IsActive = Convert.ToBoolean(reader["IsActive"]),
                                Created = Convert.ToDateTime(reader["Created"]),
                                Modified = Convert.ToDateTime(reader["Modified"]),
                                UserID = Convert.ToInt32(reader["UserID"])
                            });
                        }
                    }
                }
            }

            return View("Index", doctors);

            //return View("Index");
        }

        public IActionResult AddDoctor(int? DoctorID)
        {

            if (DoctorID.HasValue)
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
                        cmd.CommandText = "SP_Doctor_SelectByPK";
                        cmd.Parameters.AddWithValue("@DoctorID", DoctorID.Value);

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
                    Doctor model = new Doctor();
                    foreach (DataRow dr in dt.Rows)
                    {
                        model.DoctorID = Convert.ToInt32(dr["DoctorID"]);
                        model.Name = dr["Name"].ToString();
                        model.Phone = dr["Phone"].ToString();

                        model.Email = dr["Email"].ToString();
                        model.Qualification = dr["Qualification"].ToString();
                        model.Specialization = dr["Specialization"].ToString();
                        model.IsActive = Convert.ToBoolean(dr["IsActive"]);
                        model.Created = Convert.ToDateTime(dr["Created"]);
                        model.Modified = Convert.ToDateTime(dr["Modified"]);
                    }
                    return View("AddDoctor", model);
                }


            }
            return View("AddDoctor", new Doctor());
            //return View();
        }
        public IActionResult Save(Doctor model)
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

                        if (model.DoctorID == 0)
                        {
                            cmd.CommandText = "SP_Doctor_Insert";
                           
                        }
                        else
                        {
                            cmd.CommandText = "SP_Doctor_UpdateByPK";
                            cmd.Parameters.AddWithValue("@DoctorID", model.DoctorID);
                        }

                        cmd.Parameters.AddWithValue("@Name", model.Name);
                        cmd.Parameters.AddWithValue ("@Phone",model.Phone);
                        cmd.Parameters.AddWithValue("@Email",model.Email);
                        cmd.Parameters.AddWithValue("@Qualification",model.Qualification);
                        cmd.Parameters.AddWithValue("@Specialization", model.Specialization);
                        cmd.Parameters.AddWithValue("@IsActive", model.IsActive);
                        cmd.Parameters.AddWithValue("@Modified", DateTime.Now);
                        cmd.Parameters.AddWithValue("@UserID", 1);

                        cmd.ExecuteNonQuery();
                    }
                }

                TempData["DoctorMsg"] = "Record saved successfully!";
                return RedirectToAction("Index");
            }

            return View("AddDoctor", model);
        }

        public IActionResult Delete(int DoctorID)
        {
            string connStr = _configuration.GetConnectionString("DefaultConnection");

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                using (SqlCommand sqlCommand = conn.CreateCommand())
                {
                    sqlCommand.CommandType = CommandType.StoredProcedure;
                    sqlCommand.CommandText = "SP_Doctor_DeleteByPK";
                    sqlCommand.Parameters.AddWithValue("@DoctorID", DoctorID);
                    sqlCommand.ExecuteNonQuery();
                }
            }

            TempData["DoctorMsg"] = "Department deleted successfully!";
            return RedirectToAction("Index");
        }
    }
}
