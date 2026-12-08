<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="/WEB-INF/views/header.jsp" />
<h2>Welcome, ${sessionScope.agent.name}</h2>
<div class="grid four">
	<div class="stat"><span>${total}</span>Total applications</div>
	<div class="stat"><span>${pending}</span>Pending</div>
	<div class="stat"><span>${approved}</span>Approved</div>
	<div class="stat accent"><span>&#8377; <fmt:formatNumber value="${commission}" type="number" groupingUsed="true" maxFractionDigits="0"/></span>Commission earned</div>
</div>

<h3>Recent applications</h3>
<c:choose>
<c:when test="${empty recent}">
	<p class="muted">No applications yet. <a href="/apply">Submit your first one.</a></p>
</c:when>
<c:otherwise>
<div class="table-wrap">
<table>
	<tr><th>Applicant</th><th>Loan</th><th>Amount</th><th>EMI</th><th>Status</th><th>Date</th></tr>
	<c:forEach var="a" items="${recent}">
	<tr>
		<td>${a.applicantName}</td>
		<td>${a.loanProductName}</td>
		<td>&#8377; <fmt:formatNumber value="${a.amount}" type="number" groupingUsed="true" maxFractionDigits="0"/></td>
		<td>&#8377; <fmt:formatNumber value="${a.emi}" type="number" groupingUsed="true" maxFractionDigits="0"/></td>
		<td><span class="badge ${a.status}">${a.status}</span></td>
		<td>${a.applyDate}</td>
	</tr>
	</c:forEach>
</table>
</div>
</c:otherwise>
</c:choose>
<jsp:include page="/WEB-INF/views/footer.jsp" />
