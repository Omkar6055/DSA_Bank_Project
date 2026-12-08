<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>DSA Loan Portal</title>
<link rel="stylesheet" href="/style.css">
</head>
<body>
<nav class="navbar">
	<a class="brand" href="/">DSA Loan Portal</a>
	<div class="links">
		<c:choose>
			<c:when test="${not empty sessionScope.agent}">
				<a href="/dashboard">Dashboard</a>
				<a href="/products">Loan products</a>
				<a href="/apply">New application</a>
				<a href="/applications">My applications</a>
				<a href="/emi">EMI calculator</a>
				<c:if test="${sessionScope.agent.role == 'ADMIN'}"><a href="/admin">Admin</a></c:if>
				<a href="/logout">Log out (${sessionScope.agent.name})</a>
			</c:when>
			<c:otherwise>
				<a href="/products">Loan products</a>
				<a href="/emi">EMI calculator</a>
				<a href="/login">Log in</a>
				<a class="btn-small" href="/register">Become an agent</a>
			</c:otherwise>
		</c:choose>
	</div>
</nav>
<main class="container">
<c:if test="${not empty error}"><div class="alert error">${error}</div></c:if>
<c:if test="${not empty success}"><div class="alert success">${success}</div></c:if>
