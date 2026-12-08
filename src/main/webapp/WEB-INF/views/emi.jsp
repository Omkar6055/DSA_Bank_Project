<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="/WEB-INF/views/header.jsp" />
<div class="form-box">
	<h2>EMI calculator</h2>
	<form action="/emi" method="get">
		<label>Loan amount (&#8377;)</label>
		<input type="number" name="amount" min="1" value="${amount}" required>
		<label>Interest rate (% per year)</label>
		<input type="number" name="rate" min="0" step="0.01" value="${rate}" required>
		<label>Tenure (months)</label>
		<input type="number" name="months" min="1" max="360" value="${months}" required>
		<button class="btn" type="submit">Calculate EMI</button>
	</form>
	<c:if test="${not empty emi}">
	<div class="result">
		<p>Monthly EMI <b>&#8377; <fmt:formatNumber value="${emi}" type="number" groupingUsed="true" minFractionDigits="2" maxFractionDigits="2"/></b></p>
		<p>Total interest <b>&#8377; <fmt:formatNumber value="${totalInterest}" type="number" groupingUsed="true" maxFractionDigits="0"/></b></p>
		<p>Total payment <b>&#8377; <fmt:formatNumber value="${totalPayment}" type="number" groupingUsed="true" maxFractionDigits="0"/></b></p>
	</div>
	</c:if>
</div>
<jsp:include page="/WEB-INF/views/footer.jsp" />
