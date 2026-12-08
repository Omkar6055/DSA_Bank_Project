<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="/WEB-INF/views/header.jsp" />
<h2>Admin: all applications</h2>
<div class="table-wrap">
<table>
	<tr><th>#</th><th>Agent ID</th><th>Applicant</th><th>Loan</th><th>Amount</th><th>EMI</th><th>Status</th><th>Commission</th><th>Action</th></tr>
	<c:forEach var="a" items="${applications}">
	<tr>
		<td>${a.id}</td>
		<td>${a.agentId}</td>
		<td>${a.applicantName}<br><small>${a.applicantPhone}</small></td>
		<td>${a.loanProductName}</td>
		<td>&#8377; <fmt:formatNumber value="${a.amount}" type="number" groupingUsed="true" maxFractionDigits="0"/></td>
		<td>&#8377; <fmt:formatNumber value="${a.emi}" type="number" groupingUsed="true" maxFractionDigits="0"/></td>
		<td><span class="badge ${a.status}">${a.status}</span></td>
		<td>&#8377; <fmt:formatNumber value="${a.commission}" type="number" groupingUsed="true" maxFractionDigits="0"/></td>
		<td>
			<form action="/admin/status" method="post" class="inline">
				<input type="hidden" name="id" value="${a.id}">
				<button class="btn-small ok" name="status" value="APPROVED">Approve</button>
				<button class="btn-small no" name="status" value="REJECTED">Reject</button>
			</form>
		</td>
	</tr>
	</c:forEach>
</table>
</div>
<jsp:include page="/WEB-INF/views/footer.jsp" />
