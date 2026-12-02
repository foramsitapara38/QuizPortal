<%@ Page Title="Register - Quiz Portal" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="QuizPortal.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="form-center-container">
        <div class="auth-card" style="max-width: 480px;">
            <h2 class="auth-card-title">Create an account</h2>
            <p class="auth-card-subtitle">Sign up to track your progress and compete.</p>

            <asp:Panel ID="pnlRegMsg" runat="server" Visible="false">
                <div style="background-color:#dcfce7; color:#166534; padding:10px 14px; border-radius:4px; margin-bottom:16px; font-size:14px;">
                    <asp:Literal ID="lblSuccess" runat="server"></asp:Literal>
                </div>
            </asp:Panel>

            <div class="form-group">
                <label class="form-label">Full Name</label>
                <div class="input-icon-wrapper">
                    <svg class="input-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
                    </svg>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control form-control-gray" Text="Priyanshi" placeholder="Full Name"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" 
                    ErrorMessage="Full Name is required." CssClass="validator-error" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Email Address</label>
                <div class="input-icon-wrapper">
                    <svg class="input-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"/>
                    </svg>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control form-control-gray" Text="p@gmail.com" placeholder="Email Address"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" 
                    ErrorMessage="Email Address is required." CssClass="validator-error" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                    ValidationExpression="^([\w\.\-]+)@([\w\-]+)((\.(\w){2,3})+)$" 
                    ErrorMessage="Please enter a valid email address." CssClass="validator-error" Display="Dynamic" EnableClientScript="false"></asp:RegularExpressionValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Password</label>
                <div class="input-icon-wrapper">
                    <svg class="input-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z"/>
                    </svg>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control form-control-gray" Text="user123" placeholder="Password"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" 
                    ErrorMessage="Password is required." CssClass="validator-error" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Confirm Password</label>
                <div class="input-icon-wrapper">
                    <svg class="input-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z"/>
                    </svg>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control form-control-gray" Text="user123" placeholder="Confirm Password"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword" 
                    ErrorMessage="Confirm Password is required." CssClass="validator-error" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
                <asp:CompareValidator ID="cvPassword" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtPassword"
                    ErrorMessage="Passwords do not match." CssClass="validator-error" Display="Dynamic" EnableClientScript="false"></asp:CompareValidator>
            </div>

            <asp:Button ID="btnRegister" runat="server" Text="Create Account" OnClick="btnRegister_Click" CssClass="btn-block-purple" Style="margin-top:10px;" />

            <div class="auth-footer-text">
                Already have an account? <a href="Login.aspx">Log in</a>
            </div>
        </div>
    </div>
</asp:Content>
