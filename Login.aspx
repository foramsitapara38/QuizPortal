<%@ Page Title="Login - Quiz Portal" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="QuizPortal.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="form-center-container">
        <div class="form-header-text">
            <h1 class="form-header-title">QuizMaster</h1>
            <p class="form-header-subtitle">Welcome back.Please log in to your account</p>
        </div>

        <div class="auth-card">
            <asp:Panel ID="pnlLoginMsg" runat="server" Visible="false">
                <div style="background-color:#fee2e2; color:#b91c1c; padding:10px 14px; border-radius:4px; margin-bottom:16px; font-size:14px;">
                    <asp:Literal ID="lblError" runat="server"></asp:Literal>
                </div>
            </asp:Panel>

            <div class="form-group">
                <div class="form-label-wrapper">
                    <label class="form-label">Email Address</label>
                </div>
                <div class="input-icon-wrapper">
                    <svg class="input-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"/>
                    </svg>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Text="p@gmail.com" placeholder="Email Address"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" 
                    ErrorMessage="Email Address is required." CssClass="validator-error" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                    ValidationExpression="^([\w\.\-]+)@([\w\-]+)((\.(\w){2,3})+)$" 
                    ErrorMessage="Please enter a valid email address." CssClass="validator-error" Display="Dynamic" EnableClientScript="false"></asp:RegularExpressionValidator>
            </div>

            <div class="form-group">
                <div class="form-label-wrapper">
                    <label class="form-label">Password</label>
                    <a href="ForgotPassword.aspx" class="forgot-link">Forgot password?</a>
                </div>
                <div class="input-icon-wrapper">
                    <svg class="input-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z"/>
                    </svg>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" Text="user123" placeholder="Password"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" 
                    ErrorMessage="Password is required." CssClass="validator-error" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
            </div>

            <div class="checkbox-group">
                <asp:CheckBox ID="chkRemember" runat="server" Text="Remeber me" />
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" CssClass="btn-block-purple" />

            <div class="auth-footer-text">
                Don't have an account? <a href="Register.aspx">Register now</a>
            </div>
        </div>
    </div>
</asp:Content>
