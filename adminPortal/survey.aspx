<%@ Page Title="Survey" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="survey.aspx.cs" Inherits="rahaf14124App.adminPortal.survey" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .survey-container {
            padding: 30px 40px;
            width: 100%;
            max-width: 900px;
            margin: 0; 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            direction: ltr;
            text-align: left;
        }

        .survey-title {
            color: var(--navy-dark);
            font-size: 35px;
            font-weight: 800;
            margin-bottom: 25px;
        }

        .question-block {
            margin-bottom: 25px;
        }

        .question-label {
            color: #1a4c7e; 
            font-size: 17px;
            font-weight: 600;
            display: block;
            margin-bottom: 8px;
        }

        .output-answer {
            color: #053264; 
            font-weight: 700;
            font-size: 15px;
            margin-bottom: 5px;
            display: block;
        }

        
        .custom-textbox {
            width: 100%;
            max-width: 600px;
            border: 1px solid #b0c4de;
            border-radius: 12px;
            padding: 10px 14px;
            font-size: 14px;
            outline: none;
            transition: border-color 0.2s ease;
        }

        .custom-textbox:focus {
            border-color: #053264;
            box-shadow: 0 0 5px rgba(5, 50, 100, 0.2);
        }

        .btn-submit-tamyuz {
            background-color: #053264; 
            color: #ffffff;
            border: none;
            padding: 10px 32px;
            font-size: 16px;
            font-weight: 600;
            border-radius: 12px;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.1s ease;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .btn-submit-tamyuz:hover {
            background-color: #032143;
        }

        
        .survey-choice-list label {
            color: #333333;
            font-size: 15px;
            margin-left: 8px;
            cursor: pointer;
        }

        .survey-choice-list td {
            padding: 4px 0;
        }
    </style>

    <div class="survey-container">
        <h2 class="survey-title">Website Satisfaction Survey</h2>

        <asp:Label ID="lblOutput" runat="server" Font-Bold="true" style="display:block; margin-bottom: 15px;"></asp:Label>

        <!-- السؤال الأول -->
        <div class="question-block">
            <asp:Label ID="lblOutputQ1" runat="server" CssClass="output-answer"></asp:Label>
            <asp:Label ID="lblQ1" runat="server" CssClass="question-label"></asp:Label>
            <asp:RadioButtonList ID="rblEaseOfUse" runat="server" CssClass="survey-choice-list" RepeatDirection="Vertical">
            </asp:RadioButtonList>
        </div>

        <!-- السؤال الثاني -->
        <div class="question-block">
            <asp:Label ID="lblOutputQ2" runat="server" CssClass="output-answer"></asp:Label>
            <asp:Label ID="lblQ2" runat="server" CssClass="question-label"></asp:Label>
            <asp:CheckBoxList ID="cblPages" runat="server" CssClass="survey-choice-list" RepeatDirection="Vertical">
            </asp:CheckBoxList>
        </div>

        <!-- السؤال الثالث -->
        <div class="question-block">
            <asp:Label ID="lblOutputQ3" runat="server" CssClass="output-answer"></asp:Label>
            <asp:Label ID="lblQ3" runat="server" CssClass="question-label"></asp:Label>
            <asp:RadioButtonList ID="rblExperience" runat="server" CssClass="survey-choice-list" RepeatDirection="Vertical">
            </asp:RadioButtonList>
        </div>

        <!-- السؤال الرابع -->
        <div class="question-block">
            <asp:Label ID="lblOutputQ4" runat="server" CssClass="output-answer"></asp:Label>
            <asp:Label ID="lblQ4" runat="server" CssClass="question-label"></asp:Label>
            <asp:TextBox ID="txtFeedback" runat="server" TextMode="MultiLine" Rows="4" CssClass="custom-textbox" placeholder="Type your feedback here..."></asp:TextBox>
        </div>

        <!-- زر الإرسال -->
        <div style="margin-top: 20px;">
            <asp:Button ID="btnSubmit" runat="server" OnClick="btnSubmit_Click" Text="Submit" CssClass="btn-submit-tamyuz" />
        </div>
    </div>
</asp:Content>