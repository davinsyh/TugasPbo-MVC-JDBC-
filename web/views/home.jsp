<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <% String base=request.getContextPath(); %>
        <!DOCTYPE html>
        <html lang="id">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Home - Product Management System</title>
            <link rel="stylesheet" href="<%= base %>/css/style.css">
            <style>
                .hero {
                    text-align: center;
                    padding: 3rem 0;
                }

                .hero h1 {
                    font-size: 3.5rem;
                    font-weight: 800;
                    background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                    background-clip: text;
                    margin-bottom: 1rem;
                    animation: fadeIn 0.8s ease-out;
                }

                .hero p {
                    font-size: 1.25rem;
                    color: var(--text-muted);
                    margin-bottom: 3rem;
                    animation: fadeIn 1s ease-out 0.2s both;
                }

                @keyframes fadeIn {
                    from {
                        opacity: 0;
                        transform: translateY(20px);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                .card-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
                    gap: 1.5rem;
                    margin-bottom: 3rem;
                }

                .feature-card {
                    background: var(--surface-light);
                    border: 1px solid var(--border);
                    border-radius: 1.25rem;
                    padding: 2rem;
                    text-align: center;
                    transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
                    cursor: pointer;
                    position: relative;
                    overflow: hidden;
                }

                .feature-card::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    bottom: 0;
                    background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
                    opacity: 0;
                    transition: opacity 0.4s ease;
                }

                .feature-card:hover {
                    transform: translateY(-10px);
                    box-shadow: 0 20px 40px rgba(102, 126, 234, 0.3);
                    border-color: var(--primary-solid);
                }

                .feature-card:hover::before {
                    opacity: 1;
                }

                .feature-icon {
                    position: relative;
                    font-size: 3rem;
                    margin-bottom: 1rem;
                    z-index: 1;
                }

                .feature-card h3 {
                    position: relative;
                    font-size: 1.25rem;
                    margin-bottom: 0.75rem;
                    z-index: 1;
                }

                .feature-card p {
                    position: relative;
                    color: var(--text-muted);
                    font-size: 0.875rem;
                    margin-bottom: 1.5rem;
                    z-index: 1;
                }

                .feature-card .button {
                    position: relative;
                    width: 100%;
                    z-index: 1;
                }

                .search-section {
                    background: var(--surface-light);
                    border: 1px solid var(--border);
                    border-radius: 1.25rem;
                    padding: 2rem;
                    animation: fadeIn 1.2s ease-out 0.4s both;
                }

                .search-section h3 {
                    margin-bottom: 1.5rem;
                    font-size: 1.5rem;
                }

                .search-form {
                    display: flex;
                    gap: 1rem;
                    max-width: 100%;
                }

                .search-form input {
                    flex: 1;
                }

                .stats-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                    gap: 1rem;
                    margin-top: 2rem;
                }

                .stat-box {
                    background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
                    border: 1px solid var(--border);
                    border-radius: 1rem;
                    padding: 1.5rem;
                    text-align: center;
                }

                .stat-number {
                    font-size: 2rem;
                    font-weight: 700;
                    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                    background-clip: text;
                }

                .stat-label {
                    color: var(--text-muted);
                    font-size: 0.875rem;
                    margin-top: 0.5rem;
                }
            </style>
        </head>

        <body>
            <div class="container" style="max-width: 1000px;">
                <div class="hero">
                    <h1>Product Management</h1>
                    <p>Kelola produk Anda dengan mudah dan efisien</p>
                </div>

                <div class="card-grid">
                    <div class="feature-card" onclick="location.href='<%= base %>/product?menu=list'">
                        <div class="feature-icon">&#9632;</div>
                        <h3>Daftar Produk</h3>
                        <p>Lihat semua produk yang tersedia dalam sistem</p>
                        <a class="button" href="<%= base %>/product?menu=list">Lihat Produk</a>
                    </div>

                    <div class="feature-card" onclick="location.href='<%= base %>/product?menu=add'">
                        <div class="feature-icon">+</div>
                        <h3>Tambah Produk</h3>
                        <p>Tambahkan produk baru ke dalam database</p>
                        <a class="button secondary" href="<%= base %>/product?menu=add">Tambah Baru</a>
                    </div>

                    <div class="feature-card" onclick="location.href='<%= base %>/product?menu=custom'">
                        <div class="feature-icon">&#9776;</div>
                        <h3>Statistik</h3>
                        <p>Lihat ringkasan dan analisis produk</p>
                        <a class="button secondary" href="<%= base %>/product?menu=custom">Lihat Stats</a>
                    </div>
                </div>

                <div class="search-section">
                    <h3>Cari Produk</h3>
                    <form class="search-form" method="get" action="<%= base %>/product">
                        <input type="hidden" name="menu" value="search" />
                        <input type="text" name="keyword" placeholder="Cari berdasarkan nama atau kategori..." />
                        <button type="submit">Cari Sekarang</button>
                    </form>
                </div>
            </div>
        </body>

        </html>