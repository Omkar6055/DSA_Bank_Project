<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="/WEB-INF/views/header.jsp" />
<div class="form-box">
	<h2>Become an agent</h2>
	<form action="/register" method="post">
		<label>Full name</label>
		<input type="text" name="name" required>
		<label>Email</label>
		<input type="email" name="email" required>
		<label>Phone</label>
		<input type="text" name="phone" pattern="[0-9]{10}" title="Enter a 10 digit number" required>
		<label>Username</label>
		<input type="text" name="username" required>
		<label>Password</label>
		<input type="password" name="password" minlength="4" required>
		<button class="btn" type="submit">Create account</button>
	</form>
	<p class="muted">Already registered? <a href="/login">Log in</a></p>
</div>
<jsp:include page="/WEB-INF/views/footer.jsp" />
