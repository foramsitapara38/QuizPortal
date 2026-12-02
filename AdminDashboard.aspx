<%@ Page Title="Admin Dashboard - Quiz Portal" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="QuizPortal.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div style="margin-bottom: 24px;">
        <h1 style="font-size: 26px; font-weight: 700; color: #111827; margin-bottom: 4px;">Dashboard Overview</h1>
        <p style="font-size: 15px; color: #6b7280;">Summary statistics of Quiz Portal system.</p>
    </div>

    <!-- Stat Cards Grid -->
    <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(220px, 1fr)); gap: 20px; margin-bottom: 30px;">
        <div style="background:#f3f4f6; padding:20px; border-radius:8px;">
            <div style="font-size:14px; color:#6b7280; margin-bottom:6px;">Total Registered Users</div>
            <div style="font-size:32px; font-weight:700; color:#635bff;">5</div>
        </div>
        <div style="background:#f3f4f6; padding:20px; border-radius:8px;">
            <div style="font-size:14px; color:#6b7280; margin-bottom:6px;">Total Categories</div>
            <div style="font-size:32px; font-weight:700; color:#10b981;">4</div>
        </div>
        <div style="background:#f3f4f6; padding:20px; border-radius:8px;">
            <div style="font-size:14px; color:#6b7280; margin-bottom:6px;">Active Quizzes</div>
            <div style="font-size:32px; font-weight:700; color:#f59e0b;">4</div>
        </div>
        <div style="background:#f3f4f6; padding:20px; border-radius:8px;">
            <div style="font-size:14px; color:#6b7280; margin-bottom:6px;">Quiz Submissions</div>
            <div style="font-size:32px; font-weight:700; color:#8b5cf6;">8</div>
        </div>
    </div>

    <!-- Quick Links -->
    <div class="data-table-card">
        <h3 style="font-size:18px; font-weight:700; margin-bottom:16px;">Quick Management Links</h3>
        <div style="display:flex; gap:16px; flex-wrap:wrap;">
            <a href="AdminCategories.aspx" class="btn-primary-lg" style="font-size:15px; padding:10px 20px;">Manage Categories</a>
            <a href="AdminQuizzes.aspx" class="btn-primary-lg" style="font-size:15px; padding:10px 20px;">Manage Quizzes</a>
            <a href="AdminQuestions.aspx" class="btn-primary-lg" style="font-size:15px; padding:10px 20px;">Manage Questions</a>
            <a href="AdminResults.aspx" class="btn-primary-lg" style="font-size:15px; padding:10px 20px;">View Results</a>
        </div>
    </div>
</asp:Content>
