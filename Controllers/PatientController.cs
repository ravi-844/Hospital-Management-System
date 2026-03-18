//using Microsoft.AspNetCore.Mvc;

//namespace hospital.Controllers
//{
//    public class PatientController : Controller
//    {
//        public IActionResult Index()
//        {
//            return View();
//        }
//        public IActionResult AddPatient()
//        {
//            return View();
//        }
//    }
//}
using Microsoft.AspNetCore.Mvc;
using Microsoft.Extensions.Configuration;
using hospital.Models;
using System.Data.SqlClient;
using System.Collections.Generic;

namespace hospital.Controllers
{
    public class PatientController : Controller
    {
        private readonly IConfiguration _configuration;

        public PatientController(IConfiguration configuration)
        {
            _configuration = configuration;
        }

        // ✅ SELECT ALL
        public IActionResult Index()
        {
            List<Patient> patients = new List<Patient>();
            string connStr = _configuration.GetConnectionString("DefaultConnection");

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("SP_Patient_SelectAll", conn))
                {
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            patients.Add(new Patient
                            {
                                PatientID = Convert.ToInt32(reader["PatientID"]),
                                Name = reader["Name"].ToString(),
                                DateOfBirth = Convert.ToDateTime(reader["DateOfBirth"]),
                                Gender = reader["Gender"].ToString(),
                                Email = reader["Email"].ToString(),
                                Phone = Convert.ToInt32(reader["Phone"]),
                                Address = reader["Address"].ToString(),
                                City = reader["City"].ToString(),
                                State = reader["State"].ToString(),
                                IsActive = Convert.ToBoolean(reader["IsActive"]),
                                Created = Convert.ToDateTime(reader["Created"]),
                                Modified = Convert.ToDateTime(reader["Modified"]),
                                UserID = Convert.ToInt32(reader["UserID"])
                            });
                        }
                    }
                }
            }

            return View(patients);
        }

        // ✅ ADD / EDIT FORM
        public IActionResult AddPatient(int? id)
        {
            Patient model = new Patient();

            if (id.HasValue && id.Value > 0)
            {
                string connStr = _configuration.GetConnectionString("DefaultConnection");
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    using (SqlCommand cmd = new SqlCommand("SP_Patient_SelectByPK", conn))
                    {
                        cmd.CommandType = System.Data.CommandType.StoredProcedure;
                        cmd.Parameters.AddWithValue("@PatientID", id.Value);
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                model.PatientID = Convert.ToInt32(reader["PatientID"]);
                                model.Name = reader["Name"].ToString();
                                model.DateOfBirth = Convert.ToDateTime(reader["DateOfBirth"]);
                                model.Gender = reader["Gender"].ToString();
                                model.Email = reader["Email"].ToString();
                                model.Phone = Convert.ToInt32(reader["Phone"]);
                                model.Address = reader["Address"].ToString();
                                model.City = reader["City"].ToString();
                                model.State = reader["State"].ToString();
                                model.IsActive = Convert.ToBoolean(reader["IsActive"]);
                                model.Created = Convert.ToDateTime(reader["Created"]);
                                model.Modified = Convert.ToDateTime(reader["Modified"]);
                                model.UserID = Convert.ToInt32(reader["UserID"]);
                            }
                        }
                    }
                }
            }

            return View(model);
        }

        // ✅ SAVE (INSERT or UPDATE)
        [HttpPost]
        public IActionResult Save(Patient model)
        {
            if (ModelState.IsValid)
            {
                string connStr = _configuration.GetConnectionString("DefaultConnection");

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    using (SqlCommand cmd = conn.CreateCommand())
                    {
                        cmd.CommandType = System.Data.CommandType.StoredProcedure;

                        if (model.PatientID == 0)
                        {
                            cmd.CommandText = "SP_Patient_Insert";
                        }
                        else
                        {
                            cmd.CommandText = "SP_Patient_UpdateByPK";
                            cmd.Parameters.AddWithValue("@PatientID", model.PatientID);
                        }

                        cmd.Parameters.AddWithValue("@Name", model.Name);
                        cmd.Parameters.AddWithValue("@DateOfBirth", model.DateOfBirth);
                        cmd.Parameters.AddWithValue("@Gender", model.Gender);
                        cmd.Parameters.AddWithValue("@Email", model.Email);
                        cmd.Parameters.AddWithValue("@Phone", model.Phone);
                        cmd.Parameters.AddWithValue("@Address", model.Address);
                        cmd.Parameters.AddWithValue("@City", model.City);
                        cmd.Parameters.AddWithValue("@State", model.State);
                        cmd.Parameters.AddWithValue("@IsActive", model.IsActive);
                        cmd.Parameters.AddWithValue("@Modified", DateTime.Now);
                        cmd.Parameters.AddWithValue("@UserID", 1); // Replace with current logged-in user ID

                        cmd.ExecuteNonQuery();
                    }
                }

                TempData["Msg"] = "Patient saved successfully!";
                return RedirectToAction("Index");
            }

            return View("AddPatient", model);
        }

        // ✅ DELETE
        public IActionResult Delete(int id)
        {
            string connStr = _configuration.GetConnectionString("DefaultConnection");

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("SP_Patient_DeleteByPK", conn))
                {
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@PatientID", id);
                    cmd.ExecuteNonQuery();
                }
            }

            TempData["Msg"] = "Patient deleted successfully!";
            return RedirectToAction("Index");
        }
    }
}
