using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace RentalCar2025
{
    public partial class Vehicles : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["CarRentalDB1"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCars();
                HideForm();
                lblMessage.Text = "";
            }
        }

        private void LoadCars()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT * FROM Cars ORDER BY car_id DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                rptCars.DataSource = dt;
                rptCars.DataBind();
            }
        }

        protected void btnAddCar_Click(object sender, EventArgs e)
        {
            ShowFormForNew();
        }

        protected void btnCancelCar_Click(object sender, EventArgs e)
        {
            HideForm();
            lblMessage.Text = "";
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            var btn = (System.Web.UI.WebControls.Button)sender;
            int carId = Convert.ToInt32(btn.CommandArgument);
            ShowFormForEdit(carId);
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            var btn = (System.Web.UI.WebControls.Button)sender;
            int carId = Convert.ToInt32(btn.CommandArgument);
            DeleteCar(carId);
            LoadCars();
        }

        private void ShowFormForNew()
        {
            hfCarId.Value = "";
            carFormTitle.InnerText = "Add New Car";
            txtBrand.Text = "";
            txtModel.Text = "";
            txtYear.Text = "";
            txtDescription.Text = "";
            txtPrice.Text = "";
            txtImagePath.Text = "";
            carFormPanel.Visible = true;
            lblMessage.Text = "";
        }

        private void ShowFormForEdit(int carId)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string sql = "SELECT * FROM Cars WHERE car_id = @carId";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@carId", carId);

                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    hfCarId.Value = carId.ToString();
                    carFormTitle.InnerText = "Edit Car";
                    txtBrand.Text = reader["brand"]?.ToString() ?? "";
                    txtModel.Text = reader["model"]?.ToString() ?? "";
                    txtYear.Text = reader["year"] != DBNull.Value ? reader["year"].ToString() : "";
                    txtDescription.Text = reader["description"]?.ToString() ?? "";
                    txtPrice.Text = reader["price_per_day"] != DBNull.Value ? Convert.ToDecimal(reader["price_per_day"]).ToString("F2") : "";
                    txtImagePath.Text = reader["image_path"]?.ToString() ?? "";
                    carFormPanel.Visible = true;
                    lblMessage.Text = "";
                }
                else
                {
                    lblMessage.Text = "Car not found.";
                    HideForm();
                }
                reader.Close();
            }
        }

        protected void btnSaveCar_Click(object sender, EventArgs e)
        {
            string brand = txtBrand.Text.Trim();
            string model = txtModel.Text.Trim();
            string yearText = txtYear.Text.Trim();
            string description = txtDescription.Text.Trim();
            string priceText = txtPrice.Text.Trim();
            string imagePath = txtImagePath.Text.Trim();

            int year = 0;
            decimal price = 0m;

            if (string.IsNullOrEmpty(brand) || string.IsNullOrEmpty(model))
            {
                lblMessage.Text = "Brand and Model are required.";
                return;
            }

            if (!string.IsNullOrEmpty(yearText) && !int.TryParse(yearText, out year))
            {
                lblMessage.Text = "Year must be a valid number.";
                return;
            }

            if (!string.IsNullOrEmpty(priceText) && !decimal.TryParse(priceText, out price))
            {
                lblMessage.Text = "Price must be a valid number.";
                return;
            }

            // Optional: Validate imagePath extension here if you want

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                if (string.IsNullOrEmpty(hfCarId.Value))
                {
                    // Insert new
                    string insertSql = "INSERT INTO Cars (brand, model, year, description, price_per_day, image_path) " +
                                       "VALUES (@brand, @model, @year, @description, @price, @image_path)";
                    SqlCommand cmd = new SqlCommand(insertSql, conn);
                    cmd.Parameters.AddWithValue("@brand", brand);
                    cmd.Parameters.AddWithValue("@model", model);
                    cmd.Parameters.AddWithValue("@year", year > 0 ? (object)year : DBNull.Value);
                    cmd.Parameters.AddWithValue("@description", description);
                    cmd.Parameters.AddWithValue("@price", price);
                    cmd.Parameters.AddWithValue("@image_path", string.IsNullOrEmpty(imagePath) ? DBNull.Value : (object)imagePath);
                    cmd.ExecuteNonQuery();
                    lblMessage.Text = "New car added successfully.";
                }
                else
                {
                    // Update existing
                    string updateSql = "UPDATE Cars SET brand=@brand, model=@model, year=@year, description=@description, price_per_day=@price, image_path=@image_path WHERE car_id=@carId";
                    SqlCommand cmd = new SqlCommand(updateSql, conn);
                    cmd.Parameters.AddWithValue("@brand", brand);
                    cmd.Parameters.AddWithValue("@model", model);
                    cmd.Parameters.AddWithValue("@year", year > 0 ? (object)year : DBNull.Value);
                    cmd.Parameters.AddWithValue("@description", description);
                    cmd.Parameters.AddWithValue("@price", price);
                    cmd.Parameters.AddWithValue("@image_path", string.IsNullOrEmpty(imagePath) ? DBNull.Value : (object)imagePath);
                    cmd.Parameters.AddWithValue("@carId", int.Parse(hfCarId.Value));
                    cmd.ExecuteNonQuery();
                    lblMessage.Text = "Car updated successfully.";
                }
            }

            LoadCars();
            HideForm();
        }


        private void DeleteCar(int carId)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string sql = "DELETE FROM Cars WHERE car_id = @carId";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@carId", carId);
                int rows = cmd.ExecuteNonQuery();
                if (rows > 0)
                    lblMessage.Text = "Car deleted successfully.";
                else
                    lblMessage.Text = "Car not found.";
            }
        }

        private void HideForm()
        {
            carFormPanel.Visible = false;
            hfCarId.Value = "";
            lblMessage.Text = "";
        }
    }
}

