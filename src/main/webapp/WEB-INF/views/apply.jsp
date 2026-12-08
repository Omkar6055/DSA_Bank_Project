<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="/WEB-INF/views/header.jsp" />
<div class="form-box wide">
	<h2>New loan application</h2>
	<form action="/apply" method="post">
		<div class="two-col">
			<div><label>Applicant name</label><input type="text" name="applicantName" required></div>
			<div><label>Applicant phone</label><input type="text" name="applicantPhone" pattern="[0-9]{10}" title="Enter a 10 digit number" required></div>
			<div><label>Applicant email</label><input type="email" name="applicantEmail" required></div>
			<div><label>Monthly income (&#8377;)</label><input type="number" name="monthlyIncome" min="1" required></div>
			<div>
				<label>Loan type</label>
				<select name="loanProductId" required>
					<c:forEach var="p" items="${products}">
						<option value="${p.id}" ${p.id == selectedId ? 'selected' : ''}>${p.name} (${p.interestRate}%)</option>
					</c:forEach>
				</select>
			</div>
			<div><label>Loan amount (&#8377;)</label><input type="number" name="amount" min="1000" required></div>
			<div><label>Tenure (months)</label><input type="number" name="tenureMonths" min="1" max="360" required></div>
		</div>
		<button class="btn" type="submit">Submit application</button>
	</form>
</div>
<jsp:include page="/WEB-INF/views/footer.jsp" />
