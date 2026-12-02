<%@ Page Title="Manage Questions - Quiz Portal" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminQuestions.aspx.cs" Inherits="QuizPortal.AdminQuestions" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="section-header">
        <h2 class="page-main-title">Question Bank</h2>
        <asp:Button ID="btnToggleAdd" runat="server" Text="+ Add Question" OnClick="btnToggleAdd_Click" CssClass="btn-block-purple" Style="width:auto; height:40px; padding:0 20px; font-size:15px;" CausesValidation="false" />
    </div>

    <!-- Add / Edit Question Panel -->
    <asp:Panel ID="pnlQuestionForm" runat="server" Visible="false" CssClass="data-table-card" Style="margin-bottom:24px;">
        <h3 style="font-size:18px; font-weight:700; margin-bottom:16px;">
            <asp:Literal ID="lblFormTitle" runat="server" Text="Add New Question"></asp:Literal>
        </h3>
        <asp:HiddenField ID="hfQuestionId" runat="server" Value="0" />

        <div style="margin-bottom:16px;">
            <label class="form-label">Question Text</label>
            <asp:TextBox ID="txtQuestionText" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" Style="background:#fff; height:auto;" placeholder="e.g. Which Keyword is used to inherit a class in java?"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvQuestionText" runat="server" ControlToValidate="txtQuestionText"
                ErrorMessage="Question text is required." CssClass="validator-error" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
        </div>

        <div style="display:grid; grid-template-columns: 1fr 1fr; gap:16px; margin-bottom:16px;">
            <div>
                <label class="form-label">Option A</label>
                <asp:TextBox ID="txtOptionA" runat="server" CssClass="form-control" Style="background:#fff;" placeholder="Option A"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvOptionA" runat="server" ControlToValidate="txtOptionA"
                    ErrorMessage="Option A is required." CssClass="validator-error" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
            </div>
            <div>
                <label class="form-label">Option B</label>
                <asp:TextBox ID="txtOptionB" runat="server" CssClass="form-control" Style="background:#fff;" placeholder="Option B"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvOptionB" runat="server" ControlToValidate="txtOptionB"
                    ErrorMessage="Option B is required." CssClass="validator-error" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
            </div>
            <div>
                <label class="form-label">Option C</label>
                <asp:TextBox ID="txtOptionC" runat="server" CssClass="form-control" Style="background:#fff;" placeholder="Option C"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvOptionC" runat="server" ControlToValidate="txtOptionC"
                    ErrorMessage="Option C is required." CssClass="validator-error" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
            </div>
            <div>
                <label class="form-label">Option D</label>
                <asp:TextBox ID="txtOptionD" runat="server" CssClass="form-control" Style="background:#fff;" placeholder="Option D"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvOptionD" runat="server" ControlToValidate="txtOptionD"
                    ErrorMessage="Option D is required." CssClass="validator-error" Display="Dynamic" EnableClientScript="false"></asp:RequiredFieldValidator>
            </div>
        </div>

        <div style="display:flex; gap:20px; flex-wrap:wrap; margin-bottom:16px;">
            <div style="flex:1;">
                <label class="form-label">Correct Option</label>
                <asp:DropDownList ID="ddlCorrectOption" runat="server" CssClass="form-control" Style="background:#fff; height:48px;">
                    <asp:ListItem Value="A">Option A</asp:ListItem>
                    <asp:ListItem Value="B" Selected="True">Option B</asp:ListItem>
                    <asp:ListItem Value="C">Option C</asp:ListItem>
                    <asp:ListItem Value="D">Option D</asp:ListItem>
                </asp:DropDownList>
            </div>
            <div style="flex:1;">
                <label class="form-label">Quiz</label>
                <asp:DropDownList ID="ddlQuiz" runat="server" CssClass="form-control" Style="background:#fff; height:48px;">
                    <asp:ListItem Value="Java Quiz">Java Quiz</asp:ListItem>
                    <asp:ListItem Value="C++ Quiz">C++ Quiz</asp:ListItem>
                    <asp:ListItem Value="Python Quiz">Python Quiz</asp:ListItem>
                    <asp:ListItem Value=".NET Quiz">.NET Quiz</asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>

        <div style="display:flex; gap:12px; justify-content:flex-end;">
            <asp:Button ID="btnCancelQuestion" runat="server" Text="Cancel" OnClick="btnCancelQuestion_Click" CssClass="btn-cancel" CausesValidation="false" Style="padding:8px 20px; font-size:15px;" />
            <asp:Button ID="btnSaveQuestion" runat="server" Text="Save Question" OnClick="btnSaveQuestion_Click" CssClass="btn-update" Style="padding:8px 24px; font-size:15px;" />
        </div>
    </asp:Panel>

    <!-- Questions Data Table -->
    <div class="data-table-card">
        <asp:GridView ID="gvQuestions" runat="server" AutoGenerateColumns="False" CssClass="custom-table" GridLines="None" OnRowCommand="gvQuestions_RowCommand">
            <Columns>
                <asp:BoundField DataField="QuestionNumber" HeaderText="#" ItemStyle-Width="40px" />
                <asp:BoundField DataField="QuestionText" HeaderText="Question" />
                <asp:BoundField DataField="CategoryName" HeaderText="Category" ItemStyle-Width="180px" />
                <asp:BoundField DataField="QuizTitle" HeaderText="Quiz" ItemStyle-Width="120px" />
                
                <asp:TemplateField HeaderText="Type" ItemStyle-Width="90px">
                    <ItemTemplate>
                        <span class="badge-mcq">MCQ</span>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Action" ItemStyle-Width="120px">
                    <ItemTemplate>
                        <div class="action-buttons">
                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditQ" CommandArgument='<%# Eval("QuestionId") %>' CssClass="btn-icon-action edit" CausesValidation="false">
                                <svg width="18" height="18" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15.232 5.232l3.536 3.536m-2.036-5.036a2.5 2.5 0 113.536 3.536L6.5 21.036H3v-3.572L16.732 3.732z"/></svg>
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteQ" CommandArgument='<%# Eval("QuestionId") %>' CssClass="btn-icon-action delete" CausesValidation="false" OnClientClick="return confirm('Are you sure you want to delete this question?');">
                                <svg width="18" height="18" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/></svg>
                            </asp:LinkButton>
                        </div>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
