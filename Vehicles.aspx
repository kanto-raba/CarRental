<%@ Page Title="Manage Cars" Language="C#" MasterPageFile="~/AdminDashboard.Master"
    AutoEventWireup="true" CodeBehind="Vehicles.aspx.cs" Inherits="RentalCar2025.Vehicles" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
  /* Container & typography */
  .section {
    max-width: 1000px;
    margin: 40px auto;
    font-family: Arial, sans-serif;
  }
  .section h2 {
    color: #007bff;
    border-bottom: 3px solid #007bff;
    padding-bottom: 8px;
    margin-bottom: 20px;
  }

  /* Add New Car button */
  #btnAddCar {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 14px 36px;
    font-size: 20px;
    border-radius: 20px;
    cursor: pointer;
    margin-bottom: 30px;
    font-weight: 600;
  }
  #btnAddCar:hover {
    background-color: #0056b3;
  }

  /* Car Grid */
  .car-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
    gap: 22px;
  }

  /* Car Card */
  .car-card {
    background: #fff;
    border-radius: 12px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.12);
    overflow: hidden;
    position: relative;
    transition: box-shadow 0.3s ease;
  }
  .car-card:hover {
    box-shadow: 0 7px 25px rgba(0,0,0,0.25);
  }

  .car-card img {
    width: 100%;
    height: 160px;
    object-fit: cover;
    display: block;
  }

  .car-body {
    padding: 15px 18px;
  }

  .car-title {
    font-weight: 700;
    font-size: 18px;
    margin-bottom: 8px;
    color: #222;
  }

  .car-description {
    font-size: 14px;
    color: #555;
    min-height: 48px;
    margin-bottom: 10px;
  }

  .car-price {
    font-size: 16px;
    color: #007bff;
    font-weight: 700;
  }

  /* Hover buttons container */
  .car-card-buttons {
    position: absolute;
    top: 12px;
    right: 12px;
    display: flex;
    gap: 10px;
    opacity: 0;
    pointer-events: none;
    transition: opacity 0.25s ease;
  }
  .car-card:hover .car-card-buttons {
    opacity: 1;
    pointer-events: auto;
  }

  /* Edit/Delete buttons */
  .btn-card {
    background: #007bff;
    border: none;
    color: white;
    font-size: 13px;
    padding: 6px 14px;
    border-radius: 6px;
    cursor: pointer;
  }
  .btn-card.delete {
    background: #dc3545;
  }
  .btn-card:hover {
    filter: brightness(0.85);
  }

  /* Form Panel */
  #carFormPanel {
    background: #fff;
    border-radius: 12px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.15);
    padding: 25px 35px;
    margin-top: 45px;
    max-width: 600px;
  }

  .form-group {
    margin-bottom: 18px;
  }
  .form-group label {
    display: block;
    font-weight: 600;
    margin-bottom: 7px;
  }
  .form-control {
    width: 100%;
    padding: 9px 12px;
    font-size: 14px;
    border-radius: 6px;
    border: 1px solid #ccc;
    box-sizing: border-box;
  }
  .form-control:focus {
    border-color: #007bff;
    outline: none;
  }

  /* Buttons inside form */
  #btnSaveCar, #btnCancelCar {
    background-color: #007bff;
    color: white;
    border: none;
    font-weight: 700;
    font-size: 16px;
    padding: 12px 28px;
    border-radius: 8px;
    cursor: pointer;
    margin-top: 8px;
  }
  #btnSaveCar:hover {
    background-color: #0056b3;
  }
  #btnCancelCar {
    background-color: #6c757d;
    margin-left: 12px;
  }
  #btnCancelCar:hover {
    background-color: #565e64;
  }

  /* Message Label */
  .message-label {
    margin-bottom: 25px;
    font-weight: 600;
    display: block;
    color: #333;
  }
</style>

<section class="section">

  <asp:Label ID="lblMessage" runat="server" CssClass="message-label" />

  <asp:Button ID="btnAddCar" runat="server" Text="+ Add New Car" OnClick="btnAddCar_Click" />

  <div class="car-grid">
    <asp:Repeater ID="rptCars" runat="server">
      <ItemTemplate>
        <div class="car-card">
          <img src='<%# Eval("image_path") != DBNull.Value && Eval("image_path") != null ? Eval("image_path") : "/images/car_placeholder.png" %>' alt='<%# Eval("model") %>' />
          <div class="car-body">
            <div class="car-title"><%# Eval("brand") %> <%# Eval("model") %></div>
            <div class="car-description"><%# Eval("description") %></div>
            <div class="car-price">Rs <%# String.Format("{0:N2}", Eval("price_per_day")) %> / day</div>
          </div>
          <div class="car-card-buttons">
            <asp:Button ID="btnEdit" runat="server" Text="Edit" CssClass="btn-card" CommandName="EditCar" CommandArgument='<%# Eval("car_id") %>' OnClick="btnEdit_Click" />
            <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="btn-card delete" CommandName="DeleteCar" CommandArgument='<%# Eval("car_id") %>' OnClick="btnDelete_Click" OnClientClick="return confirm('Are you sure you want to delete this car?');" />
          </div>
        </div>
      </ItemTemplate>
    </asp:Repeater>
  </div>

  <!-- Car Form Panel -->
  <div id="carFormPanel" runat="server" visible="false">
    <h3 id="carFormTitle" runat="server" />
    
    <asp:HiddenField ID="hfCarId" runat="server" />
    
    <div>
      <div class="form-group">
        <label for="txtBrand">Brand</label>
        <asp:TextBox ID="txtBrand" runat="server" CssClass="form-control" />
      </div>
      <div class="form-group">
        <label for="txtModel">Model</label>
        <asp:TextBox ID="txtModel" runat="server" CssClass="form-control" />
      </div>
      <div class="form-group">
        <label for="txtYear">Year</label>
        <asp:TextBox ID="txtYear" runat="server" CssClass="form-control" MaxLength="4" />
      </div>
      <div class="form-group">
        <label for="txtDescription">Description</label>
        <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" />
      </div>
      <div class="form-group">
        <label for="txtPrice">Price Per Day (Rs.)</label>
        <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" />
      </div>
      <div class="form-group">
        <label for="txtImagePath">Image Path</label>
        <asp:TextBox ID="txtImagePath" runat="server" CssClass="form-control" Placeholder="e.g., images/car3.jpeg" />
      </div>
      
      <asp:Button ID="btnSaveCar" runat="server" Text="Save" OnClick="btnSaveCar_Click" />
      <asp:Button ID="btnCancelCar" runat="server" Text="Cancel" OnClick="btnCancelCar_Click" />
    </div>
  </div>

</section>

</asp:Content>
