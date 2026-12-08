<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="/WEB-INF/views/header.jsp" />
<section class="hero">
	<h1>Sell bank loans. Track every application. Earn on approval.</h1>
	<p>Register as a Direct Selling Agent, submit loan applications for your
		customers and watch your commission grow.</p>
	<div class="actions">
		<a class="btn" href="/register">Become an agent</a>
		<a class="btn btn-light" href="/login">Agent log in</a>
	</div>
</section>
<section class="grid three">
	<div class="card"><h3>Five loan products</h3><p>Home, personal, car, business
			and education loans with clear rates and limits.</p></div>
	<div class="card"><h3>Instant EMI</h3><p>Every application shows the monthly
			EMI before you submit it.</p></div>
	<div class="card"><h3>Commission tracking</h3><p>Commission is added to your
			dashboard as soon as the bank approves a loan.</p></div>
</section>
<jsp:include page="/WEB-INF/views/footer.jsp" />
