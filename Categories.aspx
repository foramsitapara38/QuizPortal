<%@ Page Title="Categories - Quiz Portal" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Categories.aspx.cs" Inherits="QuizPortal.Categories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div style="padding: 40px 100px;">
        <div style="margin-bottom: 30px;">
            <h1 style="font-size: 32px; font-weight: 700; color: #111827; margin-bottom: 8px;">Quiz Categories</h1>
            <p style="font-size: 16px; color: #6b7280;">Browse quizzes grouped by technical subjects.</p>
        </div>

        <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 24px;">
            <asp:Repeater ID="rptCategories" runat="server">
                <ItemTemplate>
                    <div style="background-color: #f3f4f6; border-radius: 8px; padding: 24px;">
                        <div style="width: 48px; height: 48px; background-color: #ffffff; border-radius: 8px; display: flex; align-items: center; justify-content: center; color: #635bff; margin-bottom: 16px;">
                            <svg width="24" height="24" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 7v10a2 2 0 002 2h14a2 2 0 002-2V9a2 2 0 00-2-2h-6l-2-2H5a2 2 0 00-2 2z"/>
                            </svg>
                        </div>
                        <h3 style="font-size: 20px; font-weight: 700; color: #111827; margin-bottom: 8px;"><%# Eval("CategoryName") %></h3>
                        <p style="font-size: 14px; color: #4b5563; line-height:1.4;"><%# Eval("Description") %></p>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
