import matplotlib.pyplot as plt
import matplotlib.patches as patches
from PIL import Image

def create_architecture_diagram():
    # Set figure size and DPI
    fig = plt.figure(figsize=(19, 11), dpi=200)
    fig.patch.set_facecolor('#0f172a')  # Dark slate background (modern dark theme)
    
    ax = fig.add_subplot(111)
    ax.set_facecolor('#0f172a')
    ax.set_xlim(0, 190)
    ax.set_ylim(0, 110)
    ax.axis('off')

    # Title & Subtitle
    ax.text(95, 105, "CUSTOMER INTELLIGENCE & REVENUE OPTIMIZATION PLATFORM", 
            ha='center', va='center', color='#f8fafc', fontsize=20, fontweight='bold', family='sans-serif')
    ax.text(95, 101.5, "End-to-End Enterprise Analytics Architecture & Data Pipeline Workflow", 
            ha='center', va='center', color='#94a3b8', fontsize=12, style='italic', family='sans-serif')

    # Column / Stage Coordinates
    # 5 Stages:
    # 1. Data Sources & Ingestion: x=5 to 37
    # 2. SQL Data Warehouse (Star Schema): x=42 to 74
    # 3. SQL Analytics & Churn Engine: x=79 to 111
    # 4. Automation & BI Dashboards: x=116 to 148
    # 5. Strategic Interventions & Impact: x=153 to 185

    stages = [
        {"title": "1. DATA INGESTION & SOURCES", "subtitle": "Relational & Event Telemetry", "x": 6, "w": 33, "color": "#38bdf8", "bg": "#082f49", "border": "#0284c7"},
        {"title": "2. STAR SCHEMA WAREHOUSE", "subtitle": "Optimized Facts & Dimensions", "x": 42, "w": 33, "color": "#818cf8", "bg": "#1e1b4b", "border": "#4f46e5"},
        {"title": "3. ANALYTICS & CHURN ENGINE", "subtitle": "Predictive Models & SQL Views", "x": 78, "w": 34, "color": "#a855f7", "bg": "#2e1065", "border": "#9333ea"},
        {"title": "4. AUTOMATION & DASHBOARDS", "subtitle": "Stored Procs & Interactive Excel", "x": 115, "w": 34, "color": "#10b981", "bg": "#064e3b", "border": "#059669"},
        {"title": "5. STRATEGIC BUSINESS IMPACT", "subtitle": "Actionable Revenue Interventions", "x": 152, "w": 32, "color": "#f59e0b", "bg": "#451a03", "border": "#d97706"}
    ]

    # Draw Stage Containers
    for stage in stages:
        # Container background box
        box = patches.FancyBboxPatch((stage["x"], 10), stage["w"], 88,
                                     boxstyle="round,pad=0.8,rounding_size=1.5",
                                     facecolor=stage["bg"], edgecolor=stage["border"],
                                     linewidth=1.5, alpha=0.85)
        ax.add_patch(box)
        
        # Header banner
        header = patches.FancyBboxPatch((stage["x"] + 0.8, 91.5), stage["w"] - 1.6, 5.5,
                                        boxstyle="round,pad=0.3,rounding_size=1.0",
                                        facecolor=stage["border"], edgecolor="none", alpha=0.9)
        ax.add_patch(header)
        ax.text(stage["x"] + stage["w"]/2, 94.7, stage["title"],
                ha='center', va='center', color='#ffffff', fontsize=10.5, fontweight='bold')
        ax.text(stage["x"] + stage["w"]/2, 92.6, stage["subtitle"],
                ha='center', va='center', color='#e2e8f0', fontsize=8.5)

    # Helper function to create component cards
    def add_card(x, y, w, h, title, items, tag, color, border):
        card = patches.FancyBboxPatch((x, y), w, h,
                                      boxstyle="round,pad=0.5,rounding_size=1.0",
                                      facecolor='#1e293b', edgecolor=border,
                                      linewidth=1.2, alpha=0.95)
        ax.add_patch(card)
        # Card tag/badge
        ax.text(x + 1.5, y + h - 1.5, tag.upper(), color=color, fontsize=7.5, fontweight='bold')
        ax.text(x + 1.5, y + h - 3.4, title, color='#f8fafc', fontsize=9.5, fontweight='bold')
        
        # Card bullets
        for idx, item in enumerate(items):
            ax.text(x + 2, y + h - 5.5 - (idx * 2.0), f"• {item}", color='#cbd5e1', fontsize=8.0)

    # --- STAGE 1: DATA INGESTION & SOURCES ---
    add_card(8, 69, 29, 20, "Transactional & Master", 
             ["dim_customer (Profile, City, Age)", "dim_channel (Acquisition Source, CPA)", "dim_product (SKU, Price, Margin)", "dim_date (Calendar, Cohort Keys)"],
             "Master Tables", "#38bdf8", "#0369a1")

    add_card(8, 44, 29, 22, "Behavioral & Operational Telemetry", 
             ["customer_activity stream", "• Last login & session counts", "• Pageviews & cart abandonment", "• Session dwell time (min)"],
             "Real-Time Activity", "#38bdf8", "#0369a1")

    add_card(8, 14, 29, 27, "Customer Experience & Support", 
             ["support_tickets tracking", "• Category (Billing, Tech, Delivery)", "• Priority & SLA Resolution Days", "• CSAT Scores (1 to 5)", "• Critical Escalation Flags"],
             "CX & Support Data", "#38bdf8", "#0369a1")

    # --- STAGE 2: STAR SCHEMA WAREHOUSE ---
    add_card(44, 61, 29, 28, "Central Fact Table (fact_sales)", 
             ["Grain: Line-item order transactions", "sale_id, order_id, date_id", "customer_id, product_id, channel_id", "quantity, unit_price, discount_pct", "revenue, cost, net_profit", "Relational Integrity & Foreign Keys"],
             "Core Fact Grain", "#818cf8", "#4338ca")

    add_card(44, 37, 29, 21, "Dimension Hierarchy", 
             ["1:N Customer-to-Sales mapping", "1:N Channel-to-Acquisition link", "1:N Product Catalog hierarchy", "Temporal date-spine dimension"],
             "Star Schema Modeling", "#818cf8", "#4338ca")

    add_card(44, 14, 29, 20, "Index & Performance Tier", 
             ["idx_sales_cust_date (composite)", "idx_activity_customer / date", "idx_ticket_customer / date", "idx_customer_tier / channel"],
             "High-Speed Indexing", "#818cf8", "#4338ca")

    # --- STAGE 3: ANALYTICS & CHURN ENGINE ---
    add_card(80, 71, 30, 18, "Customer Lifetime Value (CLV)", 
             ["AOV × Purchase Frequency × Lifespan", "Predictive & Historical CLV Models", "Tiering: Platinum, Gold, Silver, Bronze"],
             "Value Segmentation", "#c084fc", "#7e22ce")

    add_card(80, 50, 30, 18, "RFM Segmentation & Pareto", 
             ["Recency, Frequency, Monetary (NTILE)", "Champions, Loyal, At Risk, Lost", "Pareto 80/20 Cumulative Revenue Split"],
             "Behavioral Clusters", "#c084fc", "#7e22ce")

    add_card(80, 29, 30, 18, "Predictive Churn Risk Model", 
             ["7-Factor Scoring Algorithm (0-14 pts)", "Risk Levels: Critical, High, Med, Low", "Financial Metric: revenue_at_risk ($)", "Primary Root-Cause Reason Attribution"],
             "Early Warning System", "#c084fc", "#7e22ce")

    add_card(80, 14, 30, 12, "Cohort Retention & Channel ROI", 
             ["Month 0-12+ Retention Curves", "CAC, ROAS & Channel Quality"],
             "Growth Analytics", "#c084fc", "#7e22ce")

    # --- STAGE 4: AUTOMATION & BI DASHBOARDS ---
    add_card(117, 72, 30, 17, "Pipeline Automation & Procs", 
             ["generate_monthly_report() (Exec rollup)", "update_customer_tiers() (Auto-sync)", "Dynamic views: vw_recommendations", "vw_churn_risk & vw_rfm_segmentation"],
             "Automated Pipelines", "#34d399", "#047857")

    add_card(117, 44, 30, 25, "Executive & Segment Dashboards", 
             ["Executive_dashboard.xlsx", "• C-suite KPI metrics & MoM trends", "segmentation_dashboard.xlsx", "• RFM cluster shares & tier shifts", "channel_dashboard.xlsx", "• CAC vs LTV & Channel efficiency"],
             "Interactive Excel BI", "#34d399", "#047857")

    add_card(117, 14, 30, 27, "Risk & Simulator Dashboards", 
             ["churn_dashboard.xlsx", "• At-risk customer roster & exposure", "revenue_simulator_dashboard.xlsx", "• What-if simulation engine", "• Churn reduction vs revenue impact", "• Retention improvement sensitivity"],
             "Decision Simulator", "#34d399", "#047857")

    # --- STAGE 5: STRATEGIC BUSINESS IMPACT ---
    add_card(154, 73, 28, 16, "VIP & Retention Programs", 
             ["Champions: VIP exclusive perks", "Loyalists: Tier rewards & referral", "Prevent downgrading of high-CLV"],
             "Loyalty Retention", "#fbbf24", "#b45309")

    add_card(154, 53, 28, 17, "Urgent Churn Interventions", 
             ["Critical/High Risk: Automated SMS/Call", "Win-back discounts for 'At Risk'", "Revenue-at-risk containment"],
             "Risk Mitigation", "#fbbf24", "#b45309")

    add_card(154, 33, 28, 17, "CX & Operational Fixing", 
             ["Identify low-CSAT drivers (Delivery, Refund)", "Priority resolution for VIP accounts", "Cart abandonment recovery flows"],
             "CX Optimization", "#fbbf24", "#b45309")

    add_card(154, 14, 28, 16, "Growth & Revenue Expansion", 
             ["Budget shift to high-ROAS channels", "Simulate revenue with +5% retention", "Sustainable top-line revenue growth"],
             "Revenue Growth", "#fbbf24", "#b45309")

    # Flow Arrows connecting stages
    arrow_props = dict(facecolor='#38bdf8', edgecolor='#38bdf8', width=2, headwidth=8, headlength=8, alpha=0.85)
    
    # Arrows between Stage 1 and Stage 2
    ax.annotate('', xy=(42, 75), xytext=(39, 75), arrowprops=dict(facecolor='#38bdf8', edgecolor='#38bdf8', width=2, headwidth=7, headlength=7))
    ax.annotate('', xy=(42, 52), xytext=(39, 52), arrowprops=dict(facecolor='#38bdf8', edgecolor='#38bdf8', width=2, headwidth=7, headlength=7))
    ax.annotate('', xy=(42, 26), xytext=(39, 26), arrowprops=dict(facecolor='#38bdf8', edgecolor='#38bdf8', width=2, headwidth=7, headlength=7))

    # Arrows between Stage 2 and Stage 3
    ax.annotate('', xy=(78, 77), xytext=(75, 77), arrowprops=dict(facecolor='#818cf8', edgecolor='#818cf8', width=2, headwidth=7, headlength=7))
    ax.annotate('', xy=(78, 55), xytext=(75, 55), arrowprops=dict(facecolor='#818cf8', edgecolor='#818cf8', width=2, headwidth=7, headlength=7))
    ax.annotate('', xy=(78, 35), xytext=(75, 35), arrowprops=dict(facecolor='#818cf8', edgecolor='#818cf8', width=2, headwidth=7, headlength=7))

    # Arrows between Stage 3 and Stage 4
    ax.annotate('', xy=(115, 78), xytext=(112, 78), arrowprops=dict(facecolor='#a855f7', edgecolor='#a855f7', width=2, headwidth=7, headlength=7))
    ax.annotate('', xy=(115, 54), xytext=(112, 54), arrowprops=dict(facecolor='#a855f7', edgecolor='#a855f7', width=2, headwidth=7, headlength=7))
    ax.annotate('', xy=(115, 27), xytext=(112, 27), arrowprops=dict(facecolor='#a855f7', edgecolor='#a855f7', width=2, headwidth=7, headlength=7))

    # Arrows between Stage 4 and Stage 5
    ax.annotate('', xy=(152, 79), xytext=(149, 79), arrowprops=dict(facecolor='#34d399', edgecolor='#34d399', width=2, headwidth=7, headlength=7))
    ax.annotate('', xy=(152, 58), xytext=(149, 58), arrowprops=dict(facecolor='#34d399', edgecolor='#34d399', width=2, headwidth=7, headlength=7))
    ax.annotate('', xy=(152, 38), xytext=(149, 38), arrowprops=dict(facecolor='#34d399', edgecolor='#34d399', width=2, headwidth=7, headlength=7))
    ax.annotate('', xy=(152, 20), xytext=(149, 20), arrowprops=dict(facecolor='#34d399', edgecolor='#34d399', width=2, headwidth=7, headlength=7))

    # Footer attribution
    ax.text(95, 3.5, "Customer Intelligence & Revenue Optimization Platform  •  SQL + Star Schema + Excel Dashboards  •  Architect: Suraj Sharma", 
            ha='center', va='center', color='#64748b', fontsize=10, family='sans-serif')

    plt.tight_layout()
    outputs = [
        "Screenshots/workflow_architecture.png",
        "Screenshots/workflow_architecture.svg",
        "Documentation/workflow_architecture.png",
        "Documentation/workflow_architecture.svg"
    ]
    for out in outputs:
        if out.endswith(".svg"):
            plt.savefig(out, bbox_inches='tight', facecolor=fig.get_facecolor(), edgecolor='none')
        else:
            plt.savefig(out, dpi=200, bbox_inches='tight', facecolor=fig.get_facecolor(), edgecolor='none')
        print(f"Successfully generated {out}")

if __name__ == "__main__":
    create_architecture_diagram()
