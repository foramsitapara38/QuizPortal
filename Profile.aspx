<%@ Page Title="Profile - Quiz Portal" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="QuizPortal.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div style="margin-bottom: 24px;">
        <h1 style="font-size: 26px; font-weight: 700; color: #111827; margin-bottom: 4px;">
            <asp:Literal ID="lblPageHeaderTitle" runat="server" Text="Profile"></asp:Literal>
        </h1>
        <div class="breadcrumb">
            <asp:Literal ID="lblBreadcrumb" runat="server"></asp:Literal>
        </div>
    </div>

    <div class="profile-card">
        <div class="profile-avatar-wrapper">
            <div class="profile-avatar-circle" style="position:relative; overflow:hidden;">
                <asp:Image ID="imgAvatar" runat="server" Visible="false" Style="width:100%; height:100%; object-fit:cover; border-radius:50%;" />
                <asp:Panel ID="pnlDefaultSvgAvatar" runat="server" Style="width:100%; height:100%; display:flex; align-items:center; justify-content:center;">
                    <svg width="60" height="60" fill="currentColor" viewBox="0 0 24 24">
                        <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                    </svg>
                </asp:Panel>
                <div class="camera-badge">
                    <a href="EditProfile.aspx" title="Change profile photo" style="color:inherit; display:flex; align-items:center; justify-content:center;">
                        <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 9a2 2 0 012-2h.93a2 2 0 001.664-.89l.812-1.22A2 2 0 0110.07 4h3.86a2 2 0 011.664.89l.812 1.22A2 2 0 0018.07 7H19a2 2 0 012 2v9a2 2 0 01-2 2H5a2 2 0 01-2-2V9z"/>
                            <circle cx="12" cy="13" r="3"/>
                        </svg>
                    </a>
                </div>
            </div>
            <h2 class="profile-name"><asp:Literal ID="lblAvatarName" runat="server" Text="User"></asp:Literal></h2>
            <p class="profile-role"><asp:Literal ID="lblAvatarRole" runat="server" Text="User"></asp:Literal></p>
        </div>

        <div class="profile-details-list">
            <div class="profile-header-row">
                <h3 class="profile-details-title">Profile information</h3>
                <a href="EditProfile.aspx" class="btn-edit-profile">Edit Profile</a>
            </div>

            <div class="detail-row">
                <div class="detail-label">Full Name</div>
                <div class="detail-value"><asp:Literal ID="lblFullName" runat="server" Text="User"></asp:Literal></div>
            </div>

            <div class="detail-row">
                <div class="detail-label">Email</div>
                <div class="detail-value"><asp:Literal ID="lblEmail" runat="server" Text="user@gmail.com"></asp:Literal></div>
            </div>

            <div class="detail-row">
                <div class="detail-label">Role</div>
                <div class="detail-value"><asp:Literal ID="lblRole" runat="server" Text="User"></asp:Literal></div>
            </div>

            <div class="detail-row">
                <div class="detail-label">Phone</div>
                <div class="detail-value"><asp:Literal ID="lblPhone" runat="server" Text="+91 1234567890"></asp:Literal></div>
            </div>
        </div>
    </div>
</asp:Content>
