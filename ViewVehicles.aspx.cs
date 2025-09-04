using System;
using System.Configuration;
using System.Data.SqlClient;

namespace RentalCar2025
{
    public partial class ViewVehicles : System.Web.UI.Page
    {
        private readonly string _connStr = ConfigurationManager.ConnectionStrings["CarRentalDB1"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadVehicles();
        }

        private void LoadVehicles()
        {
            using (SqlConnection conn = new SqlConnection(_connStr))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT car_id, brand, model, year, description, price_per_day, image_path FROM cars", conn))
            {
                conn.Open();
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    rptVehicles.DataSource = dr;
                    rptVehicles.DataBind();
                }
            }
        }

        protected void rptVehicles_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            int car_id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "AddToCart")
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("Login.aspx?returnUrl=" + Server.UrlEncode("ViewVehicles.aspx"));
                    return;
                }

                int UserID = Convert.ToInt32(Session["UserID"]);
                using (SqlConnection conn = new SqlConnection(_connStr))
                using (SqlCommand cmd = new SqlCommand("INSERT INTO cart (UserID, car_id) VALUES (@uid, @car)", conn))
                {
                    cmd.Parameters.AddWithValue("@uid", UserID);
                    cmd.Parameters.AddWithValue("@car", car_id);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                ClientScript.RegisterStartupScript(GetType(), "added",
                    "alert('Car added to cart!');", true);
            }
            else if (e.CommandName == "BookNow")
            {
                Response.Redirect("Booking.aspx?car_id=" + car_id);
            }
        }
    }
}
