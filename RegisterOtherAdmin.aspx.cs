using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Security.Cryptography;
using System.Text;

namespace RentalCar2025
{
    public partial class RegisterOtherAdmin : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["CarRentalDB1"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Only allow logged-in admins
            if (Session["UserID"] == null || Session["Role"] == null || Convert.ToInt32(Session["Role"]) != 1)
            {
                Response.Redirect("Login.aspx");
                return;
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            lblMessage.CssClass = "";
            lblMessage.Text = "";

            string username = txtUsername.Text.Trim();
            string fullName = txtFullName.Text.Trim();
            string password = txtPassword.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();

            if (!Page.IsValid)
            {
                return; // Validation failed on client side or server side
            }

            try
            {
                // Check if username already exists
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    string checkUserQuery = "SELECT COUNT(*) FROM Users WHERE Username = @username";
                    using (SqlCommand cmd = new SqlCommand(checkUserQuery, conn))
                    {
                        cmd.Parameters.AddWithValue("@username", username);
                        int count = (int)cmd.ExecuteScalar();

                        if (count > 0)
                        {
                            lblMessage.CssClass = "message error";
                            lblMessage.Text = "Username already exists. Please choose another.";
                            return;
                        }
                    }

                    // Hash the password using SHA256
                    string hashedPassword = HashPassword(password);

                    // Insert new admin user (Role=1)
                    string insertQuery = @"
                        INSERT INTO Users (Username, FullName, Password, Role, email, phone, status)
                        VALUES (@username, @fullname, @password, 1, @email, @phone, 'Active')";

                    using (SqlCommand cmdInsert = new SqlCommand(insertQuery, conn))
                    {
                        cmdInsert.Parameters.AddWithValue("@username", username);
                        cmdInsert.Parameters.AddWithValue("@fullname", fullName);
                        cmdInsert.Parameters.AddWithValue("@password", hashedPassword);
                        cmdInsert.Parameters.AddWithValue("@email", string.IsNullOrEmpty(email) ? (object)DBNull.Value : email);
                        cmdInsert.Parameters.AddWithValue("@phone", string.IsNullOrEmpty(phone) ? (object)DBNull.Value : phone);

                        int rows = cmdInsert.ExecuteNonQuery();

                        if (rows > 0)
                        {
                            lblMessage.CssClass = "message success";
                            lblMessage.Text = "New admin registered successfully!";
                            ClearForm();
                        }
                        else
                        {
                            lblMessage.CssClass = "message error";
                            lblMessage.Text = "Registration failed. Please try again.";
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "message error";
                lblMessage.Text = "Error: " + ex.Message;
            }
        }

        private void ClearForm()
        {
            txtUsername.Text = "";
            txtFullName.Text = "";
            txtPassword.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
        }

        private string HashPassword(string password)
        {
            using (SHA256 sha = SHA256.Create())
            {
                byte[] bytes = Encoding.UTF8.GetBytes(password);
                byte[] hash = sha.ComputeHash(bytes);

                StringBuilder sb = new StringBuilder();
                foreach (byte b in hash)
                {
                    sb.Append(b.ToString("x2")); // hex format
                }
                return sb.ToString();
            }
        }
    }
}
