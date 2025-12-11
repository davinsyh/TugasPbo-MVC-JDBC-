<%@ page import="java.util.List" %>
    <%@ page import="models.Product" %>
        <% String base=request.getContextPath(); %>
            <% List<Product> products = (List<Product>) request.getAttribute("products");
                    String message = (String) request.getAttribute("message");
                    String keyword = (String) request.getAttribute("keyword");
                    %>
                    <%@page contentType="text/html" pageEncoding="UTF-8" %>
                        <!DOCTYPE html>
                        <html lang="id">

                        <head>
                            <meta charset="UTF-8">
                            <meta name="viewport" content="width=device-width, initial-scale=1.0">
                            <title>Daftar Produk - Product Management</title>
                            <link rel="stylesheet" href="<%= base %>/css/style.css">
                            <style>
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

                                .badge {
                                    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                                    color: white;
                                    padding: 0.5rem 1rem;
                                    border-radius: 2rem;
                                    font-size: 0.875rem;
                                    font-weight: 600;
                                }

                                .product-count {
                                    color: var(--text-muted);
                                    font-size: 0.875rem;
                                    margin-left: auto;
                                }

                                tbody tr {
                                    cursor: pointer;
                                }

                                td:first-child {
                                    font-weight: 600;
                                    color: var(--primary-solid);
                                }

                                .price-cell {
                                    font-weight: 600;
                                    color: #4facfe;
                                }

                                .stock-cell {
                                    font-weight: 600;
                                }

                                .stock-high {
                                    color: #00f2fe;
                                }

                                .stock-medium {
                                    color: #f5576c;
                                }

                                .stock-low {
                                    color: #fa709a;
                                }

                                .empty-state {
                                    text-align: center;
                                    padding: 4rem 2rem !important;
                                }

                                .empty-icon {
                                    font-size: 4rem;
                                    margin-bottom: 1rem;
                                    opacity: 0.5;
                                }

                                .empty-text {
                                    color: var(--text-muted);
                                    font-size: 1.125rem;
                                }
                            </style>
                        </head>

                        <body>
                            <div class="container">
                                <div class="page-header">
                                    <h2>Daftar Produk</h2>
                                    <% if (products !=null) { %>
                                        <span class="badge">
                                            <%= products.size() %> Produk
                                        </span>
                                        <% } %>
                                </div>

                                <% if (message !=null) { %>
                                    <div class="message">
                                        <%= message %>
                                    </div>
                                    <% } %>

                                        <div class="toolbar">
                                            <form method="get" action="<%= base %>/product">
                                                <input type="hidden" name="menu" value="search" />
                                                <input type="text" name="keyword"
                                                    value="<%= keyword != null ? keyword : "" %>"
                                                    placeholder="Cari nama/kategori..." />
                                                <button type="submit">Cari</button>
                                            </form>
                                            <a class="button" href="<%= base %>/product?menu=add">Tambah Produk</a>
                                            <a class="button secondary"
                                                href="<%= base %>/product?menu=custom">Statistik</a>
                                            <a class="button secondary" href="<%= base %>/home">Home</a>
                                        </div>

                                        <div class="table-container">
                                            <table>
                                                <thead>
                                                    <tr>
                                                        <th>ID</th>
                                                        <th>Nama Produk</th>
                                                        <th>Kategori</th>
                                                        <th>Harga</th>
                                                        <th>Stok</th>
                                                        <th>Deskripsi</th>
                                                        <th style="text-align: center;">Aksi</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <% if (products !=null && !products.isEmpty()) { for (Product pr :
                                                        products) { String stockClass=pr.getStock()> 50 ? "stock-high" :
                                                        pr.getStock() > 20 ? "stock-medium" : "stock-low";
                                                        %>
                                                        <tr>
                                                            <td>
                                                                <%= pr.getId() %>
                                                            </td>
                                                            <td><strong>
                                                                    <%= pr.getName() %>
                                                                </strong></td>
                                                            <td>
                                                                <%= pr.getCategory() %>
                                                            </td>
                                                            <td class="price-cell">Rp <%= String.format("%,.0f",
                                                                    pr.getPrice()) %>
                                                            </td>
                                                            <td class="stock-cell <%= stockClass %>">
                                                                <%= pr.getStock() %> unit
                                                            </td>
                                                            <td>
                                                                <%= pr.getDescription() !=null &&
                                                                    !pr.getDescription().isEmpty() ? pr.getDescription()
                                                                    : "-" %>
                                                            </td>
                                                            <td class="actions" style="justify-content: center;">
                                                                <a class="button secondary"
                                                                    href="<%= base %>/product?menu=edit&id=<%= pr.getId() %>">Edit</a>
                                                                <form method="post" action="<%= base %>/product"
                                                                    onsubmit="return confirm('Yakin ingin menghapus produk <%= pr.getName() %>?')"
                                                                    style="display:inline;">
                                                                    <input type="hidden" name="menu" value="delete" />
                                                                    <input type="hidden" name="id"
                                                                        value="<%= pr.getId() %>" />
                                                                    <button class="danger" type="submit">Hapus</button>
                                                                </form>
                                                            </td>
                                                        </tr>
                                                        <% } } else { %>
                                                            <tr>
                                                                <td colspan="7" class="empty-state">
                                                                    <div class="empty-icon">-</div>
                                                                    <div class="empty-text">
                                                                        <% if (keyword !=null && !keyword.isEmpty()) {
                                                                            %>
                                                                            Tidak ada produk yang cocok dengan pencarian
                                                                            "<strong>
                                                                                <%= keyword %>
                                                                            </strong>"
                                                                            <% } else { %>
                                                                                Belum ada data produk. Tambahkan produk
                                                                                pertama Anda!
                                                                                <% } %>
                                                                    </div>
                                                                </td>
                                                            </tr>
                                                            <% } %>
                                                </tbody>
                                            </table>
                                        </div>
                            </div>
                        </body>

                        </html>