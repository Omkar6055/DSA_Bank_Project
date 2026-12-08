<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="/WEB-INF/views/header.jsp" />
<h2>Loan products</h2>
<div class="grid three">
<c:forEach var="p" items="${products}">
	<div class="card">
		<h3>${p.name}</h3>
		<p>${p.description}</p>
		<ul class="facts">
			<li>Interest from <b>${p.interestRate}%</b> a year</li>
			<li>Up to <b>&#8377; <fmt:formatNumber value="${p.maxAmount}" type="number" groupingUsed="true" maxFractionDigits="0"/></b></li>
			<li>Your commission <b>${p.commissionPercent}%</b></li>
		</ul>
		<a class="btn" href="/apply?productId=${p.id}">Apply for a customer</a>
	</div>
</c:forEach>
</div>
<jsp:include page="/WEB-INF/views/footer.jsp" />
