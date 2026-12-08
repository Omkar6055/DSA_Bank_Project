<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="/WEB-INF/views/header.jsp" />
<h2>My applications</h2>
<c:choose>
<c:when test="${empty applications}">
	<p class="muted">Nothing here yet. <a href="/apply">Start a new application.</a></p>
</c:when>
<c:otherwise>
<div class="table-wrap">
<table>
	<tr><th>#</th><th>Applicant</th><th>Phone</th><th>Loan</th><th>Amount</th><th>Months</th><th>EMI</th><th>Status</th><th>Commission</th><th>Date</th></tr>
	<c:forEach var="a" items="${applications}">
	<tr>
		<td>${a.id}</td>
		<td>${a.applicantName}</td>
		<td>${a.applicantPhone}</td>
		<td>${a.loanProductName}</td>
		<td>&#8377; <fmt:formatNumber value="${a.amount}" type="number" groupingUsed="true" maxFractionDigits="0"/></td>
		<td>${a.tenureMonths}</td>
		<td>&#8377; <fmt:formatNumber value="${a.emi}" type="number" groupingUsed="true" maxFractionDigits="0"/></td>
		<td><span class="badge ${a.status}">${a.status}</span></td>
		<td>&#8377; <fmt:formatNumber value="${a.commission}" type="number" groupingUsed="true" maxFractionDigits="0"/></td>
		<td>${a.applyDate}</td>
	</tr>
	</c:forEach>
</table>
</div>
</c:otherwise>
</c:choose>
<jsp:include page="/WEB-INF/views/footer.jsp" />
