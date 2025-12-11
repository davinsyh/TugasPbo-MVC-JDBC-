<%@ page import="models.Product" %>
    <jsp:useBean id="product" class="models.Product" scope="request" />
    <% String base=request.getContextPath(); %>
        <% boolean editing=(product !=null && product.getId()> 0);
            String error = (String) request.getAttribute("error");
            %>
            <%@page contentType="text/html" pageEncoding="UTF-8" %>
                <!DOCTYPE html>
                <html lang="id">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>
                        <%= editing ? "Edit" : "Tambah" %> Produk - Product Management
                    </title>
                    <link rel="stylesheet" href="<%= base %>/css/style.css">
                    <style>
                        .form-container {
                            max-width: 700px;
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
                            display: flex;
                            align-items: center;
                            gap: 0.5rem;
                        }

                        .form-grid {
                            display: grid;
                            gap: 1.5rem;
                        }

                        .form-row {
                            display: grid;
                            gap: 1.5rem;
                            grid-template-columns: 1fr 1fr;
                        }

                        .form-group {
                            position: relative;
                        }

                        .form-group.full-width {
                            grid-column: 1 / -1;
                        }

                        .form-actions {
                            display: flex;
                            gap: 1rem;
                            margin-top: 2rem;
                            padding-top: 2rem;
                            border-top: 1px solid var(--border);
                        }

                        .form-actions button {
                            flex: 1;
                        }

                        @media (max-width: 768px) {
                            .form-row {
                                grid-template-columns: 1fr;
                            }
                        }
                    </style>
                </head>

                <body>
                    <div class="container form-container">
                        <div class="page-header">
                            <h2>
                                <%= editing ? "Edit" : "Tambah" %> Produk
                            </h2>
                        </div>

                        <% if (error !=null) { %>
                            <div class="error">
                                <%= error %>
                            </div>
                            <% } %>

                                <form method="post" action="<%= base %>/product" class="form-grid">
                                    <input type="hidden" name="menu" value="<%= editing ? " edit" : "add" %>"/>
                                    <% if (editing) { %>
                                        <input type="hidden" name="id" value="<%= product.getId() %>" />
                                        <% } %>

                                            <div class="form-group full-width">
                                                <label for="name">Nama Produk *</label>
                                                <input type="text" id="name" name="name"
                                                    value="<%= editing && product.getName() != null ? product.getName() : "" %>"
                                                    placeholder="Masukkan nama produk" required />
                                            </div>

                                            <div class="form-row">
                                                <div class="form-group">
                                                    <label for="category">Kategori *</label>
                                                    <input type="text" id="category" name="category"
                                                        value="<%= editing && product.getCategory() != null ? product.getCategory() : "" %>"
                                                        placeholder="Contoh: Elektronik" required />
                                                </div>

                                                <div class="form-group">
                                                    <label for="price">Harga (Rp) *</label>
                                                    <input type="number" id="price" step="0.01" name="price"
                                                        value="<%= editing ? product.getPrice() : "" %>" placeholder="0"
                                                        min="0" required />
                                                </div>
                                            </div>

                                            <div class="form-group">
                                                <label for="stock">Stok (Unit) *</label>
                                                <input type="number" id="stock" name="stock"
                                                    value="<%= editing ? product.getStock() : "" %>" placeholder="0"
                                                    min="0" required />
                                            </div>

                                            <div class="form-group full-width">
                                                <label for="description">Deskripsi</label>
                                                <textarea id="description" name="description"
                                                    placeholder="Masukkan deskripsi produk (opsional)"><%= editing && product.getDescription() != null ? product.getDescription() : "" %></textarea>
                                            </div>

                                            <div class="form-actions">
                                                <button type="submit">
                                                    <%= editing ? "Simpan Perubahan" : "Tambah Produk" %>
                                                </button>
                                                <a class="button secondary" href="<%= base %>/product?menu=list">
                                                    Batal
                                                </a>
                                            </div>
                                </form>

                                <div class="nav-links">
                                    <a href="<%= base %>/product?menu=list">Kembali ke Daftar Produk</a>
                                    &nbsp;|&nbsp;
                                    <a href="<%= base %>/home">Home</a>
                                </div>
                    </div>
                </body>

                </html>