<%@ Page Title="Manage Quizzes - Quiz Portal" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminQuizzes.aspx.cs" Inherits="QuizPortal.AdminQuizzes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="section-header">
        <h2 class="page-main-title">Manage Quizzes</h2>
        <asp:Button ID="btnToggleAdd" runat="server" Text="+ Add Quiz" OnClick="btnToggleAdd_Click" CssClass="btn-block-purple" Style="width:auto; height:40px; padding:0 20px; font-size:15px;" CausesValidation="false" />
    </div>

    <!-- Add/Edit Quiz Form -->
    <asp:Panel ID="pnlQuizForm" runat="server" Visible="false" CssClass="data-table-card" Style="margin-bottom:24px;">
        <h3 style="font-size:18px; font-weight:700; margin-bottom:16px;">
            <asp:Literal ID="lblFormTitle" runat="server" Text="Add New Quiz"></asp:Literal>
        </h3>
        <asp:HiddenField ID="hfQuizId" runat="server" Value="0" />

        <div style="display:flex; gap:20px; flex-wrap:wrap; margin-bottom:16px;">
            <div style="flex:1; min-width:200px;">
                <label class="form-label">Quiz Title</label>
                <asp:TextBox ID="txtQuizTitle" runat="server" CssClass="form-control" Style="background:#fff;" placeholder="e.g. Java"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvQuizTitle" runat="server" ControlToValidate="txtQuizTitle"
                    ErrorMessage="Quiz Title is required." CssClass="validator-error" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
            </div>

            <div style="flex:1; min-width:200px;">
                <label class="form-label">Category</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control" Style="background:#fff; height:48px;">
                    <asp:ListItem Value="Computer Science">Computer Science</asp:ListItem>
                    <asp:ListItem Value="Web Development">Web Development</asp:ListItem>
                    <asp:ListItem Value="Database">Database</asp:ListItem>
                    <asp:ListItem Value="Histroy">Histroy</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div style="flex:1; min-width:160px;">
                <label class="form-label">Total Questions</label>
                <asp:TextBox ID="txtTotalQuestions" runat="server" TextMode="Number" CssClass="form-control" Style="background:#fff;" Text="20"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvTotalQuestions" runat="server" ControlToValidate="txtTotalQuestions"
                    ErrorMessage="Total Questions is required." CssClass="validator-error" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
            </div>
        </div>

        <div style="display:flex; gap:12px; justify-content:flex-end;">
            <asp:Button ID="btnCancelQuiz" runat="server" Text="Cancel" OnClick="btnCancelQuiz_Click" CssClass="btn-cancel" CausesValidation="false" Style="padding:8px 20px; font-size:15px;" />
            <asp:Button ID="btnSaveQuiz" runat="server" Text="Save Quiz" OnClick="btnSaveQuiz_Click" CssClass="btn-update" Style="padding:8px 24px; font-size:15px;" />
        </div>
    </asp:Panel>

    <!-- Quizzes Table -->
    <div class="data-table-card">
        <asp:GridView ID="gvQuizzes" runat="server" AutoGenerateColumns="False" CssClass="custom-table" GridLines="None" OnRowCommand="gvQuizzes_RowCommand">
            <Columns>
                <asp:BoundField DataField="QuizId" HeaderText="ID" ItemStyle-Width="60px" />
                <asp:BoundField DataField="QuizTitle" HeaderText="Quiz Title" />
                <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                <asp:BoundField DataField="LoadedQuestions" HeaderText="Total Question" />

                <asp:TemplateField HeaderText="Action" ItemStyle-Width="120px">
                    <ItemTemplate>
                        <div class="action-buttons">
                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditQuiz" CommandArgument='<%# Eval("QuizId") %>' CssClass="btn-icon-action edit" CausesValidation="false">
                                <svg width="18" height="18" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15.232 5.232l3.536 3.536m-2.036-5.036a2.5 2.5 0 113.536 3.536L6.5 21.036H3v-3.572L16.732 3.732z"/></svg>
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteQuiz" CommandArgument='<%# Eval("QuizId") %>' CssClass="btn-icon-action delete" CausesValidation="false" OnClientClick="return confirm('Are you sure you want to delete this quiz?');">
                                <svg width="18" height="18" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/></svg>
                            </asp:LinkButton>
                        </div>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
