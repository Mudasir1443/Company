<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="Companyproject.index" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
 <link rel="stylesheet" href="<%=ResolveUrl("~/css/index.css") %>"/>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="dashboard">
        <!-- Welcome Section -->
        <div class="welcome-section">
            <div class="welcome-content">
                <h1>Welcome back, Mudhasar Shah</h1>
                <p>Here's your business overview for today</p>
            </div>
        </div>

        <!-- Key Metrics - Only 3 cards as requested -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon orders">
                        <i class="fas fa-shopping-cart"></i>
                    </div>
                    <div class="stat-info">
                        <div class="stat-title">Total Orders</div>
                        <div class="stat-value">1,248</div>
                        <div class="stat-trend">
                            <i class="fas fa-arrow-up" style="margin-right: 4px;"></i>
                            12.5% from last month
                        </div>
                    </div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon companies">
                        <i class="fas fa-building"></i>
                    </div>
                    <div class="stat-info">
                        <div class="stat-title">Companies</div>
                        <div class="stat-value">86</div>
                        <div class="stat-trend">
                            <i class="fas fa-arrow-up" style="margin-right: 4px;"></i>
                            3 new this week
                        </div>
                    </div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon tokens">
                        <i class="fas fa-key"></i>
                    </div>
                    <div class="stat-info">
                        <div class="stat-title">Active Tokens</div>
                        <div class="stat-value">542</div>
                        <div class="stat-trend">
                            <i class="fas fa-arrow-up" style="margin-right: 4px;"></i>
                            8.2% from last week
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Main Content Grid -->
    
        <!-- Quick Actions -->
        
    </div>

      <script  src="<%=ResolveUrl("~/js/index.js") %>"></script>
</asp:Content>