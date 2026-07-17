<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RegistrationForm.aspx.cs" Inherits="ThreeTierArchitecture3.RegistrationForm" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 958px;
            border-style: solid;
            border-width: 2px;
            background-color: #008080;
        }
        .auto-style3 {
            width: 169px;
        }
        .auto-style4 {
            width: 1097px;
        }
        .auto-style5 {
            width: 169px;
            height: 23px;
        }
        .auto-style6 {
            width: 1097px;
            height: 23px;
        }
        .auto-style7 {
            width: 169px;
            height: 34px;
        }
        .auto-style8 {
            width: 1097px;
            height: 34px;
        }
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #e0f7fa, #b2ebf2);
            margin: 0;
            padding: 0;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>

        
        <table class="auto-style1" align="center">
            <tr>
                <td class="auto-style3">
                    <asp:Label ID="lblfirstname" runat="server" Text="FirstName"></asp:Label>
                </td>
                <td class="auto-style4">
                    <asp:TextBox ID="txtfirstname" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtfirstname" ErrorMessage="Please enter firstname" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style3">
                    <asp:Label ID="lbllastname" runat="server" Text="LastName"></asp:Label>
                </td>
                <td class="auto-style4">
                    <asp:TextBox ID="txtlastname" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtlastname" ErrorMessage="Please enter lastname" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style3">
                    <asp:Label ID="lblemail" runat="server" Text="Email"></asp:Label>
                </td>
                <td class="auto-style4">
                    <asp:TextBox ID="txtemail" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtemail" ErrorMessage="Please enter email" ForeColor="Red"></asp:RequiredFieldValidator>
                &nbsp;
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ErrorMessage="Please enter valid email" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ControlToValidate="txtemail"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style3">
                    <asp:Label ID="lblpassword" runat="server" Text="Password"></asp:Label>
                </td>
                <td class="auto-style4">
                    <asp:TextBox ID="txtpassword" runat="server" style="margin-left: 0px" TextMode="Password"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtpassword" ErrorMessage="Please enter password" ForeColor="Red"></asp:RequiredFieldValidator>
                &nbsp;&nbsp;
                    
                </td>
            </tr>
            <tr>
                <td class="auto-style5">
                    <asp:Label ID="lblcpassword" runat="server" Text="ConfirmPassword"></asp:Label>
                </td>
                <td class="auto-style6">
                    <asp:TextBox ID="txtcpassword" runat="server" TextMode="Password"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtcpassword" ErrorMessage="Please enter confirm password" ForeColor="Red"></asp:RequiredFieldValidator>
                
                    <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="txtpassword" ControlToValidate="txtcpassword" ErrorMessage="ConfirmPassword and Password should match" ForeColor="Red"></asp:CompareValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style3">
                    <asp:Label ID="lblmobile" runat="server" Text="Mobile"></asp:Label>
                </td>
                <td class="auto-style4">
                    <asp:TextBox ID="txtmobile" runat="server" TextMode="Number"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Please enter mobile number" ForeColor="Red" ControlToValidate="txtmobile"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style7"></td>
                <td class="auto-style8">
                    <asp:Button ID="btnSubmit" runat="server" OnClick="btnSubmit_Click" Text="Submit" />
                </td>
            </tr>
        </table>
        </div>
        <div>
        <table style="height: 213px" align="center">
           <tr>
                 <td>
                    <asp:GridView ID="GridView1" runat="server">
                    </asp:GridView>
                </td>
           </tr>
        </table>
        </div>
    </form>
</body>
</html>
