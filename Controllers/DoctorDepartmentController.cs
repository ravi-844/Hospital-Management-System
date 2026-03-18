//using Microsoft.AspNetCore.Mvc;

//namespace hospital.Controllers
//{
//    public class DoctorDepartmentController : Controller
//    {
//        public IActionResult Index()
//        {
//            return View();
//        }
//        public IActionResult AddDoctordepartment()
//        {
//            return View();
//        }
//    }
//}

using hospital.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Extensions.Configuration;
using Microsoft.AspNetCore.Mvc.Rendering;
using System.Collections.Generic;
using System.Data.SqlClient;

namespace hospital.Controllers
{
    public class DoctorDepartmentController : Controller
    {
        private readonly IConfiguration _configuration;

        public DoctorDepartmentController(IConfiguration configuration)
        {
            _configuration = configuration;
        }

        // ✅ SelectAll
        public IActionResult Index()
        {
            List<DoctorDepartment> list = new List<DoctorDepartment>();
            string connStr = _configuration.GetConnectionString("DefaultConnection");

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("SP_DoctorDepartment_SelectAll", conn))
                {
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            list.Add(new DoctorDepartment
                            {
                                DoctorDepartmentID = Convert.ToInt32(reader["DoctorDepartmentID"]),
                                DoctorID = Convert.ToInt32(reader["DoctorID"]),
                                DepartmentID = Convert.ToInt32(reader["DepartmentID"]),
                                Created = Convert.ToDateTime(reader["Created"]),
                                Modified = Convert.ToDateTime(reader["Modified"]),
                                UserID = Convert.ToInt32(reader["UserID"])
                            });
                        }
                    }
                }
            }

            return View(list);
        }
        public IActionResult AddDoctordepartment(int? id)
        {
            DoctorDepartment model = new DoctorDepartment();
            LoadDropdowns();

            if (id.HasValue)
            {
                string connStr = _configuration.GetConnectionString("DefaultConnection");
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    using (SqlCommand cmd = new SqlCommand("SP_DoctorDepartment_SelectByPK", conn))
                    {
                        cmd.CommandType = System.Data.CommandType.StoredProcedure;
                        cmd.Parameters.AddWithValue("@DoctorDepartmentID", id.Value);

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                model.DoctorDepartmentID = Convert.ToInt32(reader["DoctorDepartmentID"]);
                                model.DoctorID = Convert.ToInt32(reader["DoctorID"]);
                                model.DepartmentID = Convert.ToInt32(reader["DepartmentID"]);
                                model.Created = Convert.ToDateTime(reader["Created"]);
                                model.Modified = Convert.ToDateTime(reader["Modified"]);
                                model.UserID = Convert.ToInt32(reader["UserID"]);
                            }
                        }
                    }
                }
            }

            return View(model); // ✅ Always return model
        }

        // ✅ Add/Edit Form
        //public IActionResult AddDoctordepartment(int? id)
        //{
        //    DoctorDepartment model = new DoctorDepartment();
        //    LoadDropdowns(); // Load ViewBag.Doctors and ViewBag.Departments

        //    if (id.HasValue)
        //    {
        //        string connStr = _configuration.GetConnectionString("DefaultConnection");
        //        using (SqlConnection conn = new SqlConnection(connStr))
        //        {
        //            conn.Open();
        //            using (SqlCommand cmd = new SqlCommand("SP_DoctorDepartment_SelectByPK", conn))
        //            {
        //                cmd.CommandType = System.Data.CommandType.StoredProcedure;
        //                cmd.Parameters.AddWithValue("@DoctorDepartmentID", id.Value);

        //                using (SqlDataReader reader = cmd.ExecuteReader())
        //                {
        //                    if (reader.Read())
        //                    {
        //                        model.DoctorDepartmentID = Convert.ToInt32(reader["DoctorDepartmentID"]);
        //                        model.DoctorID = Convert.ToInt32(reader["DoctorID"]);
        //                        model.DepartmentID = Convert.ToInt32(reader["DepartmentID"]);
        //                        model.Created = Convert.ToDateTime(reader["Created"]);
        //                        model.Modified = Convert.ToDateTime(reader["Modified"]);
        //                        model.UserID = Convert.ToInt32(reader["UserID"]);
        //                    }
        //                }
        //            }
        //        }
        //    }

        //    return View(model);
        //}

        // ✅ Save: Insert or Update
        [HttpPost]
        //public IActionResult Save(DoctorDepartment model)
        //{
        //    if (ModelState.IsValid)
        //    {
        //        string connStr = _configuration.GetConnectionString("DefaultConnection");

        //        using (SqlConnection conn = new SqlConnection(connStr))
        //        {
        //            conn.Open();
        //            using (SqlCommand cmd = conn.CreateCommand())
        //            {
        //                cmd.CommandType = System.Data.CommandType.StoredProcedure;

        //                if (model.DoctorDepartmentID == 0)
        //                {
        //                    cmd.CommandText = "SP_DoctorDepartment_Insert";
        //                }
        //                else
        //                {
        //                    cmd.CommandText = "SP_DoctorDepartment_UpdateByPK";
        //                    cmd.Parameters.AddWithValue("@DoctorDepartmentID", model.DoctorDepartmentID);
        //                }

        //                cmd.Parameters.AddWithValue("@DoctorID", model.DoctorID);
        //                cmd.Parameters.AddWithValue("@DepartmentID", model.DepartmentID);
        //                cmd.Parameters.AddWithValue("@Modified", DateTime.Now);
        //                cmd.Parameters.AddWithValue("@UserID", 1); // Replace with actual user ID

        //                cmd.ExecuteNonQuery();
        //            }
        //        }

        //        TempData["Msg"] = "Saved successfully!";
        //        return RedirectToAction("Index");
        //    }

        //    LoadDropdowns();
        //    return View("AddDoctordepartment", model);
        //}
        private bool DepartmentExists(int departmentId)
        {
            string connStr = _configuration.GetConnectionString("DefaultConnection");

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Department WHERE DepartmentID = @id", conn))
                {
                    cmd.Parameters.AddWithValue("@id", departmentId);
                    return (int)cmd.ExecuteScalar() > 0;
                }
            }
        }

        [HttpPost]
        //public IActionResult Save(DoctorDepartment model)
        //{
        //    if (ModelState.IsValid)
        //    {
        //        string connStr = _configuration.GetConnectionString("DefaultConnection");

        //        // ✅ Check if the selected Department exists
        //        if (!DepartmentExists(model.DepartmentID))
        //        {
        //            ModelState.AddModelError("DepartmentID", "Selected department does not exist.");
        //            LoadDropdowns();
        //            return View("AddDoctordepartment", model);
        //        }

        //        try
        //        {
        //            using (SqlConnection conn = new SqlConnection(connStr))
        //            {
        //                conn.Open();
        //                using (SqlCommand cmd = conn.CreateCommand())
        //                {
        //                    cmd.CommandType = System.Data.CommandType.StoredProcedure;

        //                    if (model.DoctorDepartmentID == 0)
        //                    {
        //                        cmd.CommandText = "SP_DoctorDepartment_Insert";
        //                    }
        //                    else
        //                    {
        //                        cmd.CommandText = "SP_DoctorDepartment_UpdateByPK";
        //                        cmd.Parameters.AddWithValue("@DoctorDepartmentID", model.DoctorDepartmentID);
        //                    }

        //                    cmd.Parameters.AddWithValue("@DoctorID", model.DoctorID);
        //                    cmd.Parameters.AddWithValue("@DepartmentID", model.DepartmentID);
        //                    cmd.Parameters.AddWithValue("@Modified", DateTime.Now);
        //                    cmd.Parameters.AddWithValue("@UserID", 1); // Replace with real user ID

        //                    cmd.ExecuteNonQuery();
        //                }
        //            }

        //            TempData["Msg"] = "Saved successfully!";
        //            return RedirectToAction("Index");
        //        }
        //        catch (Exception ex)
        //        {
        //            TempData["Msg"] = "Error: " + ex.Message;
        //        }
        //    }

        //    // In case of invalid model or exception
        //    LoadDropdowns();
        //    return View("AddDoctordepartment", model);
        //}

        [HttpPost]
        public IActionResult Save(int DoctorID, List<int> DepartmentIDs)
        {
            if (DepartmentIDs == null || DepartmentIDs.Count == 0)
            {
                ModelState.AddModelError("", "Please select at least one department.");
                LoadDropdowns();
                return View("AddDoctordepartment", new DoctorDepartment { DoctorID = DoctorID });
            }

            string connStr = _configuration.GetConnectionString("DefaultConnection");

            try
            {
                foreach (var deptId in DepartmentIDs)
                {
                    if (!DepartmentExists(deptId))
                    {
                        ModelState.AddModelError("", $"Department with ID {deptId} does not exist.");
                        LoadDropdowns();
                        return View("AddDoctordepartment", new DoctorDepartment { DoctorID = DoctorID });
                    }

                    using (SqlConnection conn = new SqlConnection(connStr))
                    {
                        conn.Open();
                        using (SqlCommand cmd = new SqlCommand("SP_DoctorDepartment_Insert", conn))
                        {
                            cmd.CommandType = System.Data.CommandType.StoredProcedure;
                            cmd.Parameters.AddWithValue("@DoctorID", DoctorID);
                            cmd.Parameters.AddWithValue("@DepartmentID", deptId);
                            cmd.Parameters.AddWithValue("@Modified", DateTime.Now);
                            cmd.Parameters.AddWithValue("@UserID", 1); // Replace with real user ID

                            cmd.ExecuteNonQuery();
                        }
                    }
                }

                TempData["Msg"] = "Doctor assigned to selected departments successfully.";
                return RedirectToAction("Index");
            }
            catch (Exception ex)
            {
                TempData["Msg"] = "Error: " + ex.Message;
                LoadDropdowns();
                return View("AddDoctordepartment", new DoctorDepartment { DoctorID = DoctorID });
            }
        }

        // ✅ Delete
        public IActionResult Delete(int id)
        {
            string connStr = _configuration.GetConnectionString("DefaultConnection");

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("SP_DoctorDepartment_DeleteByPK", conn))
                {
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@DoctorDepartmentID", id);
                    cmd.ExecuteNonQuery();
                }
            }

            TempData["Msg"] = "Deleted successfully!";
            return RedirectToAction("Index");
        }

        // ✅ Helper: Load dropdown data
        private void LoadDropdowns()
        {
            string connStr = _configuration.GetConnectionString("DefaultConnection");
            List<SelectListItem> doctors = new List<SelectListItem>();
            List<SelectListItem> departments = new List<SelectListItem>();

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

                using (SqlCommand cmd = new SqlCommand("SP_Department_SelectAll", conn))
                {
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            departments.Add(new SelectListItem
                            {
                                Value = reader["DepartmentID"].ToString(),
                                Text = reader["DepartmentName"].ToString()
                            });
                        }
                    }
                }
            }

            ViewBag.Doctors = doctors;
            ViewBag.Departments = departments;
        }
    }
}


