<%@ Page Title="Available Quizzes - Quiz Portal" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Quizzes.aspx.cs" Inherits="QuizPortal.Quizzes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div style="padding: 40px 100px;">
        <div style="margin-bottom: 30px;">
            <h1 style="font-size: 32px; font-weight: 700; color: #111827; margin-bottom: 8px;">Explore Quizzes</h1>
            <p style="font-size: 16px; color: #6b7280;">Test your skills across various technical categories and compete.</p>
        </div>

        <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 24px;">
            <asp:Repeater ID="rptQuizzes" runat="server">
                <ItemTemplate>
                    <div style="background-color: #f3f4f6; border-radius: 8px; padding: 24px; display: flex; flex-direction: column; justify-content: space-between;">
                        <div>
                            <div style="width: 50px; height: 50px; background-color: #ffffff; border-radius: 8px; display: flex; align-items: center; justify-content: center; color: #635bff; font-weight: bold; font-size: 20px; margin-bottom: 16px;">
                                <%# Eval("QuizTitle").ToString().Substring(0, 1) %>
                            </div>
                            <h3 style="font-size: 20px; font-weight: 700; color: #111827; margin-bottom: 6px;"><%# Eval("QuizTitle") %></h3>
                            <p style="font-size: 14px; color: #6b7280; margin-bottom: 16px;"><%# Eval("CategoryName") %></p>
                            <div style="font-size: 14px; font-weight: 600; color: #374151; margin-bottom: 20px;">
                                Total Questions: <%# Eval("LoadedQuestions") %>
                            </div>
                        </div>
                        <a href='TakeQuiz.aspx?quizId=<%# Eval("QuizId") %>' class="btn-block-purple" style="display:inline-flex; align-items:center; justify-content:center; text-decoration:none; height:42px; font-size:15px;">Start Quiz</a>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
