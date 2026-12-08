<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="/WEB-INF/views/header.jsp" />
<div class="form-box">
	<h2>Agent log in</h2>
	<form action="/login" method="post">
		<label>Username</label>
		<input type="text" name="username" required>
		<label>Password</label>
		<input type="password" name="password" required>
		<button class="btn" type="submit">Log in</button>
	</form>
	<p class="muted">New here? <a href="/register">Create an agent account</a></p>
	<p class="muted">Demo logins: agent1 / agent123 &nbsp;|&nbsp; admin / admin123</p>
</div>
<jsp:include page="/WEB-INF/views/footer.jsp" />
