<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <% String base=request.getContextPath(); %>
        <% java.util.List<java.util.List<Object>> rows =
            (java.util.List<java.util.List<Object>>) request.getAttribute("rows"); %>
                <!DOCTYPE html>
                <html lang="id">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>Statistik Produk - Product Management</title>
                    <link rel="stylesheet" href="<%= base %>/css/style.css">
                    <style>
                        .stats-container {
                            max-width: 800px;
                            margin: 0 auto;
                        }

                        .page-header {
                            display: flex;
                            align-items: center;
                            gap: 1rem;
                            margin-bottom: 2rem;
                        }

                        .page-header h2 {
                            margin: 0;
                            border: none;
                            padding: 0;
                        }

                        .stats-grid {
                            display: grid;
                            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                            gap: 1.5rem;
                            margin-bottom: 2rem;
                        }

                        .stat-card {
                            background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
                            border: 1px solid var(--border);
                            border-radius: 1.25rem;
                            padding: 2rem;
                            text-align: center;
                            transition: all 0.3s ease;
                            position: relative;
                            overflow: hidden;
                        }

                        .stat-card::before {
                            content: '';
                            position: absolute;
                            top: -50%;
                            left: -50%;
                            width: 200%;
                            height: 200%;
                            background: linear-gradient(135deg, rgba(102, 126, 234, 0.2) 0%, rgba(118, 75, 162, 0.2) 100%);
                            transform: rotate(45deg);
                            opacity: 0;
                            transition: opacity 0.3s ease;
                        }

                        .stat-card:hover {
                            transform: translateY(-5px);
                            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.3);
                        }

                        .stat-card:hover::before {
                            opacity: 1;
                        }

                        .stat-icon {
                            font-size: 3rem;
                            margin-bottom: 1rem;
                            position: relative;
                            z-index: 1;
                        }

                        .stat-label {
                            color: var(--text-muted);
                            font-size: 0.875rem;
                            text-transform: uppercase;
                            letter-spacing: 0.05em;
                            margin-bottom: 0.5rem;
                            position: relative;
                            z-index: 1;
                        }

                        .stat-value {
                            font-size: 2.5rem;
                            font-weight: 800;
                            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                            -webkit-background-clip: text;
                            -webkit-text-fill-color: transparent;
                            background-clip: text;
                            position: relative;
                            z-index: 1;
                        }
                    </style>
                </head>

                <body>
                    <div class="container stats-container">
                        <div class="page-header">
                            <h2>Statistik Produk</h2>
                        </div>

                        <div class="toolbar" style="margin-bottom: 2rem;">
                            <a class="button secondary" href="<%= base %>/product?menu=list">Daftar Produk</a>
                            <a class="button secondary" href="<%= base %>/product?menu=add">Tambah Produk</a>
                            <a class="button secondary" href="<%= base %>/home">Home</a>
                        </div>

                        <div class="stats-grid">
                            <% if (rows !=null && !rows.isEmpty()) { java.util.List<Object> r = rows.get(0);
                                Object cnt = r.get(0);
                                Object avg = r.get(1);

                                // Format average price
                                String avgFormatted = "0";
                                if (avg != null) {
                                try {
                                double avgVal = avg instanceof Double ? (Double) avg :
                                Double.parseDouble(avg.toString());
                                avgFormatted = String.format("%,.0f", avgVal);
                                } catch (Exception e) {
                                avgFormatted = avg.toString();
                                }
                                }
                                %>

                                <div class="stat-card">
                                    <div class="stat-icon">&#9632;</div>
                                    <div class="stat-label">Total Produk</div>
                                    <div class="stat-value">
                                        <%= cnt %>
                                    </div>
                                </div>

                                <div class="stat-card">
                                    <div class="stat-icon">Rp</div>
                                    <div class="stat-label">Rata-rata Harga</div>
                                    <div class="stat-value">Rp <%= avgFormatted %>
                                    </div>
                                </div>

                                <% } else { %>

                                    <div class="stat-card">
                                        <div class="stat-icon">&#9632;</div>
                                        <div class="stat-label">Total Produk</div>
                                        <div class="stat-value">0</div>
                                    </div>

                                    <div class="stat-card">
                                        <div class="stat-icon">Rp</div>
                                        <div class="stat-label">Rata-rata Harga</div>
                                        <div class="stat-value">Rp 0</div>
                                    </div>

                                    <% } %>
                        </div>

                    </div>
                </body>

                </html>