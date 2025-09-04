<%@ Page Title="Register Other Admin" Language="C#" MasterPageFile="~/AdminDashboard.Master" AutoEventWireup="true" CodeBehind="RegisterOtherAdmin.aspx.cs" Inherits="RentalCar2025.RegisterOtherAdmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Head" runat="server">
    <style>
        /* Container */
        .form-container {
            max-width: 420px;
            margin: 40px auto;
            padding: 30px 25px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        /* Title */
        .form-container h2 {
            text-align: center;
            color: #0056b3;
            font-weight: 700;
            letter-spacing: 0.05em;
            margin-bottom: 30px;
            text-transform: uppercase;
        }
        /* Labels */
        label {
            font-weight: 600;
            display: block;
            margin-bottom: 6px;
            color: #333;
        }
        /* Inputs */
        input[type="text"], input[type="email"], input[type="password"], input[type="tel"] {
            width: 100%;
            padding: 10px 12px;
            border: 1.5px solid #ccc;
            border-radius: 6px;
            font-size: 1rem;
            transition: border-color 0.3s ease;
            box-sizing: border-box;
            outline: none;
        }
        input[type="text"]:focus, input[type="email"]:focus, input[type="password"]:focus, input[type="tel"]:focus {
            border-color: #007bff;
            box-shadow: 0 0 6px rgba(0, 123, 255, 0.3);
        }
        /* Validation summary */
        .validation-summary-errors {
            color: #dc3545;
            margin-bottom: 15px;
            font-weight: 600;
        }
        /* Validation messages */
        .error {
            color: #dc3545;
            font-size: 0.9rem;
            margin-top: 3px;
            display: block;
        }
        /* Submit button */
        input[type="submit"] {
            margin-top: 25px;
            width: 100%;
            padding: 14px 0;
            background-color: #007bff;
            border: none;
            color: white;
            font-weight: 700;
            font-size: 1.1rem;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s ease;
            box-shadow: 0 3px 6px rgba(0, 123, 255, 0.5);
        }
        input[type="submit"]:hover {
            background-color: #0056b3;
            box-shadow: 0 5px 12px rgba(0, 86, 179, 0.7);
        }
        /* Message label */
        .message {
            margin-top: 20px;
            font-weight: 700;
            font-size: 1rem;
            text-align: center;
        }
        .message.success {
            color: #28a745;
        }
        .message.error {
            color: #dc3545;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="form-container">
        <h2>Register New Admin</h2>

        <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>

        <asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="validation-summary-errors" HeaderText="Please fix the following errors:" />

        <label for="txtUsername">Username:</label>
        <asp:TextBox ID="txtUsername" runat="server" MaxLength="50" CssClass="input-text" />
        <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" ErrorMessage="Username is required" CssClass="error" Display="Dynamic" />

        <label for="txtFullName">Full Name:</label>
        <asp:TextBox ID="txtFullName" runat="server" MaxLength="100" CssClass="input-text" />
        <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" ErrorMessage="Full Name is required" CssClass="error" Display="Dynamic" />

        <label for="txtPassword">Password:</label>
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" MaxLength="100" CssClass="input-text" />
        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required" CssClass="error" Display="Dynamic" />

        <label for="txtEmail">Email:</label>
        <asp:TextBox ID="txtEmail" runat="server" MaxLength="100" CssClass="input-text" />
        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" CssClass="error" Display="Dynamic"
            ErrorMessage="Invalid email format" ValidationExpression="^\S+@\S+\.\S+$" />

        <label for="txtPhone">Phone:</label>
        <asp:TextBox ID="txtPhone" runat="server" MaxLength="20" CssClass="input-text" />
        <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="txtPhone" CssClass="error" Display="Dynamic"
            ErrorMessage="Invalid phone format" ValidationExpression="^\+?[0-9\s\-]+$" />

        <asp:Button ID="btnRegister" runat="server" Text="Register Admin" OnClick="btnRegister_Click" CssClass="btn-submit" />
    </div>
</asp:Content>
