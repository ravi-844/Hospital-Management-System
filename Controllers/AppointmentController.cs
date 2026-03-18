using Microsoft.AspNetCore.Mvc;
using System.Data.SqlClient;
using hospital.Models;
using Microsoft.Extensions.Configuration;
using Microsoft.AspNetCore.Mvc.Rendering;
namespace hospital.Controllers
{
    public class AppointmentController : Controller
    {
        private readonly IConfiguration _configuration;

        public AppointmentController(IConfiguration configuration)
        {
            _configuration = configuration;
        }

        public IActionResult Index()
        {
            List<Appointment> list = new List<Appointment>();
            string connStr = _configuration.GetConnectionString("DefaultConnection");

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("SP_Appointment_SelectAll", conn))
                {
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            list.Add(new Appointment
                            {
                                AppointmentID = Convert.ToInt32(reader["AppointmentID"]),
                                DoctorID = Convert.ToInt32(reader["DoctorID"]),
                                PatientID = Convert.ToInt32(reader["PatientID"]),
                                AppointmentDate = Convert.ToDateTime(reader["AppointmentDate"]),
                                AppointmentStatus = reader["AppointmentStatus"].ToString(),
                                Description = reader["Description"].ToString(),
                                SpecialRemarks = reader["SpecialRemarks"].ToString(),
                                Created = Convert.ToDateTime(reader["Created"]),
                                Modified = Convert.ToDateTime(reader["Modified"]),
                                UserID = Convert.ToInt32(reader["UserID"]),
                                TotalConsultedAmount = Convert.ToDecimal(reader["TotalConsultedAmount"])
                            });
                        }
                    }
                }
            }

            return View(list);
        }

        public IActionResult AddAppointment(int? id)
        {
            LoadDropdowns();
            Appointment model = new Appointment();

            if (id.HasValue)
            {
                string connStr = _configuration.GetConnectionString("DefaultConnection");

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    using (SqlCommand cmd = new SqlCommand("SP_Appointment_SelectByPK", conn))
                    {
                        cmd.CommandType = System.Data.CommandType.StoredProcedure;
                        cmd.Parameters.AddWithValue("@AppointmentID", id.Value);

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                model.AppointmentID = Convert.ToInt32(reader["AppointmentID"]);
                                model.DoctorID = Convert.ToInt32(reader["DoctorID"]);
                                model.PatientID = Convert.ToInt32(reader["PatientID"]);
                                model.AppointmentDate = Convert.ToDateTime(reader["AppointmentDate"]);
                                model.AppointmentStatus = reader["AppointmentStatus"].ToString();
                                model.Description = reader["Description"].ToString();
                                model.SpecialRemarks = reader["SpecialRemarks"].ToString();
                                model.Created = Convert.ToDateTime(reader["Created"]);
                                model.Modified = Convert.ToDateTime(reader["Modified"]);
                                model.UserID = Convert.ToInt32(reader["UserID"]);
                                model.TotalConsultedAmount = Convert.ToDecimal(reader["TotalConsultedAmount"]);
                            }
                        }
                    }
                }
            }

            return View(model);
        }

        [HttpPost]
        public IActionResult Save(Appointment model)
        {
            if (!ModelState.IsValid)
            {
                LoadDropdowns();
                return View("AddAppointment", model);
            }

            string connStr = _configuration.GetConnectionString("DefaultConnection");

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand())
                {
                    cmd.Connection = conn;
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;

                    if (model.AppointmentID == 0)
                    {
                        cmd.CommandText = "SP_Appointment_Insert";
                    }
                    else
                    {
                        cmd.CommandText = "SP_Appointment_UpdateByPK";
                        cmd.Parameters.AddWithValue("@AppointmentID", model.AppointmentID);
                    }
                    cmd.Parameters.AddWithValue("@PatientID", model.PatientID);
                    cmd.Parameters.AddWithValue("@DoctorID", model.DoctorID);
                    cmd.Parameters.AddWithValue("@AppointmentDate", model.AppointmentDate);
                    cmd.Parameters.AddWithValue("@AppointmentStatus", model.AppointmentStatus);
                    cmd.Parameters.AddWithValue("@Description", model.Description);
                    cmd.Parameters.AddWithValue("@SpecialRemarks", model.SpecialRemarks ?? (object)DBNull.Value);
                    cmd.Parameters.AddWithValue("@Modified", DateTime.Now);
                    cmd.Parameters.AddWithValue("@UserID", 1); // replace with logged in user
                    cmd.Parameters.AddWithValue("@TotalConsultedAmount", model.TotalConsultedAmount);

                    cmd.ExecuteNonQuery();
                }
            }

            TempData["Msg"] = "Appointment saved successfully.";
            return RedirectToAction("Index");
        }

        public IActionResult Delete(int id)
        {
            string connStr = _configuration.GetConnectionString("DefaultConnection");

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("SP_Appointment_DeleteByPK", conn))
                {
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@AppointmentID", id);
                    cmd.ExecuteNonQuery();
                }
            }

            TempData["Msg"] = "Appointment deleted.";
            return RedirectToAction("Index");
        }

        private void LoadDropdowns()
        {
            string connStr = _configuration.GetConnectionString("DefaultConnection");

            List<SelectListItem> doctors = new List<SelectListItem>();
            List<SelectListItem> patients = new List<SelectListItem>();

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                using (SqlCommand cmd = new SqlCommand("SP_Doctor_SelectAll", conn))
                {
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            doctors.Add(new SelectListItem
                            {
                                Value = reader["DoctorID"].ToString(),
                                Text = reader["Name"].ToString()
                            });
                        }
                    }
                }

                using (SqlCommand cmd = new SqlCommand("SP_Patient_SelectAll", conn))
                {
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            patients.Add(new SelectListItem
                            {
                                Value = reader["PatientID"].ToString(),
                                Text = reader["Name"].ToString()
                            });
                        }
                    }
                }
            }

            ViewBag.Doctors = doctors;
            ViewBag.Patients = patients;
        }
    }
}
