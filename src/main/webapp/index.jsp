<%@page import="model.News"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sown News</title>

<style>
    /* === Reset & Chung === */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Segoe UI', Tahoma, sans-serif;
        line-height: 1.7;
        background-color: #f7f9fc;
        color: #333;
    }

    a {
        color: #007bff;
        text-decoration: none;
        transition: all 0.3s ease;
    }

    a:hover {
        color: #0056b3;
        text-decoration: underline;
    }

    ul {
        list-style: none;
    }

    /* === Header & Logo === */
    .logo {
        font-size: 22px;
        font-weight: 700;
        color: #fff;
        display: flex;
        align-items: center;
    }

    .logo a {
        color: #fff;
        text-decoration: none;
    }

    .logo span {
        color: #ffeb3b;
    }

    /* === Thanh điều hướng === */
    nav {
        background: linear-gradient(90deg, #005bea, #00c6fb);
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }

    .nav-container {
        max-width: 1200px;
        margin: 0 auto;
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 10px 20px;
        flex-wrap: wrap;
    }

    nav ul {
        display: flex;
        justify-content: center;
        align-items: center;
        flex-wrap: wrap;
        gap: 10px;
    }

    nav ul li a {
        color: #fff;
        padding: 10px 18px;
        display: block;
        text-transform: uppercase;
        font-weight: 600;
        font-size: 14px;
        transition: background 0.3s;
        border-radius: 4px;
    }

    nav ul li a:hover {
        background-color: rgba(255, 255, 255, 0.2);
    }

    /* === Bố cục chính === */
    .container {
        max-width: 1200px;
        margin: 30px auto;
        padding: 0 20px;
        display: flex;
        flex-wrap: wrap;
        gap: 25px;
    }

    /* === Nội dung chính === */
    article {
        flex: 3;
        background: #fff;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    }

    .art-container {
        display: flex;
        flex-direction: column;
        gap: 20px;
    }

    /* === Sidebar === */
    .sidebar {
        flex: 1;
        background: #fff;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    }

    .sidebar h3 {
        font-size: 18px;
        margin-bottom: 15px;
        padding-bottom: 8px;
        border-bottom: 2px solid #eaeaea;
        color: #222;
    }

    /* === Footer === */
    .footer {
        background-color: #2c3e50;
        color: #ccc;
        padding-top: 40px;
        margin-top: 40px;
    }

    .footer-container {
        max-width: 1200px;
        margin: 0 auto;
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        padding: 0 20px;
        gap: 20px;
    }

    .footer-section {
        flex: 1;
        min-width: 220px;
    }

    .footer-section h3 {
        color: #fff;
        margin-bottom: 15px;
        border-bottom: 2px solid #555;
        padding-bottom: 8px;
        font-size: 17px;
    }

    .footer-section ul li {
        margin-bottom: 10px;
    }

    .footer-section ul li a {
        color: #ccc;
        font-size: 14px;
    }

    .footer-section ul li a:hover {
        color: #fff;
        text-decoration: none;
    }

    .footer-bottom {
        text-align: center;
        padding: 20px;
        margin-top: 30px;
        background-color: #1a252f;
        font-size: 14px;
        letter-spacing: 0.3px;
    }

    /* Responsive */
    @media (max-width: 768px) {
        .nav-container {
            flex-direction: column;
            align-items: flex-start;
        }
        nav ul {
            justify-content: flex-start;
        }
        .container {
            flex-direction: column;
        }
    }

</style>
</head>
<body>
	<header></header>
	<nav>
    <div class="nav-container">
        <div class="logo">
            <a href="formindex">Sown <span>News</span></a>
        </div>
        <ul>
            <li><a href="formindex">Trang Chủ</a></li>
            <li><a href="formpl">Pháp luật</a></li>
            <li><a href="formvh">Văn hóa</a></li>
            <li><a href="formds">Đời sống</a></li>
            <li><a href="formdn">Đăng nhập</a></li>
        </ul>
    </div>
</nav>
	<div class="container">
		<article>
			<div class="art-container">
				<%
					List<News> newList = (List<News>) request.getAttribute("list");
				%>
			</div>
		</article>
		<aside class="sidebar">
			<h3>Bản tin xem nhiều nhất</h3>
			<h3>Bản tin mới nhất</h3>
			<h3>Tin đã xem</h3>
			<h3>Đăng kí nhận bản tin</h3>
		</aside>
	</div>
	<div>
		<footer class="footer">
			<div class="footer-container">
				<div class="footer-section">
								<h3>Thông tin</h3>
					<ul>
						<li><a href="#">Facebook</a></li>
						<li><a href="#">Instagram</a></li>
						<li><a href="#">Threads</a></li>
					</ul>
				</div>
				<div class="footer-section">
					<h3>Thông tin</h3>
					<ul>
						<li><a href="#">Giới thiệu</a></li>
						<li><a href="#">Liên hệ</a></li>
						<li><a href="#">Điều khoản sử dụng</a></li>
					</ul>
				</div>
				<div class="footer-section">
					<h3>Địa chỉ</h3>
					<ul>
						<li>Địa chỉ: 165/20 Phan Văn Hớn, Đông Hưng Thuận, Quận 12</li>
						<li>SĐT: 078-957-8318</li>
					</ul>
				</div>
			</div>
			<div class="footer-bottom">@XuanSown. Công ty trách nhiệm hữu hạn 1 thành viên</div>
		</footer>
	</div>
</body>
</html>