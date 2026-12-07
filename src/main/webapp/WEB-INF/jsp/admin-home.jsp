<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="jakarta.tags.core" %>
		<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

			<c:set var="ctx" value="${pageContext.request.contextPath}" />

			<!DOCTYPE html>
			<html lang="en">

			<head>

				<meta charset="UTF-8">

				<meta name="viewport" content="width=device-width, initial-scale=1">

				<title>Admin Dashboard | Nexora Bank</title>

				<link rel="stylesheet" href="${ctx}/css/style.css">

				<style>
					/* SEARCH BAR DESIGN */

					.search-toolbar {
						display: flex;
						align-items: center;
						gap: 12px;
						flex-wrap: wrap;
						margin: 25px 0;
						padding: 18px;
						background: #f8fafc;
						border: 1px solid #e2e8f0;
						border-radius: 14px;
					}

					.search-box {
						position: relative;
						flex: 1;
						min-width: 240px;
					}

					.search-icon {
						position: absolute;
						left: 15px;
						top: 50%;
						transform: translateY(-50%);
						color: #64748b;
						display: flex;
						align-items: center;
						pointer-events: none;
					}

					.search-box input {
						width: 100%;
						height: 48px;
						padding: 12px 15px 12px 45px;
						border: 1px solid #dce3eb;
						border-radius: 10px;
						background: #ffffff;
						font-size: 14px;
						color: #142538;
						outline: none;
						transition: 0.2s;
					}

					.search-box input:focus {
						border-color: #00866a;
						box-shadow: 0 0 0 4px rgba(0, 134, 106, 0.1);
					}

					.search-toolbar select {
						height: 48px;
						min-width: 160px;
						padding: 10px 14px;
						border: 1px solid #dce3eb;
						border-radius: 10px;
						background: white;
						color: #142538;
						font-size: 14px;
						cursor: pointer;
						outline: none;
					}

					.search-toolbar select:focus {
						border-color: #00866a;
					}

					.search-btn {
						height: 48px;
						display: flex;
						align-items: center;
						justify-content: center;
						gap: 8px;
						padding: 0 22px;
						border: none;
						border-radius: 10px;
						background: #00866a;
						color: white;
						font-weight: 600;
						cursor: pointer;
						transition: 0.2s;
					}

					.search-btn:hover {
						background: #006b54;
					}

					.reset-btn {
						height: 48px;
						display: flex;
						align-items: center;
						justify-content: center;
						padding: 0 18px;
						border: 1px solid #dce3eb;
						border-radius: 10px;
						background: white;
						color: #64748b;
						font-size: 14px;
					}

					.reset-btn:hover {
						background: #e2e8f0;
						color: #142538;
					}

					.result-info {
						display: flex;
						align-items: center;
						justify-content: space-between;
						margin-bottom: 20px;
						color: #64748b;
						font-size: 13px;
					}

					.result-count {
						font-weight: 700;
						color: #00866a;
					}

					@media (max-width: 768px) {

						.search-box,
						.search-toolbar select {
							width: 100%;
							flex: 1 1 100%;
						}

						.search-btn,
						.reset-btn {
							flex: 1;
						}

					}
				</style>

			</head>

			<body>

				<%@ include file="parts/nav.jspf" %>

					<main class="container">

						<%@ include file="parts/messages.jspf" %>


							<!-- DASHBOARD HEADING -->

							<section class="section-head">

								<div>

									<span class="eyebrow">
										NEXORA ADMINISTRATION
									</span>

									<h1>Loan Management Dashboard</h1>

									<p class="muted">
										Monitor and manage customer loan applications.
									</p>

								</div>

								<a class="button outline" href="${ctx}/admin/home">

									Refresh Dashboard

								</a>

							</section>


							<!-- ADMIN OVERVIEW -->

							<section class="hero" style="min-height: 200px; padding: 35px;">

								<div>

									<span class="eyebrow light">
										ADMIN OVERVIEW
									</span>

									<h2>Welcome, Administrator</h2>

									<p>
										Review customer applications, approve loans
										and monitor application status.
									</p>

								</div>

								<aside class="hero-panel">

									<span class="eyebrow light">
										TOTAL LOAN APPLICATIONS
									</span>

									<h1 style="color: #6ee7b7; margin: 0;">
										${total}
									</h1>

								</aside>

							</section>


							<!-- DASHBOARD STATISTICS -->

							<div class="stats">

								<div class="card stat">

									<span>Pending Applications</span>

									<strong style="color: #d97706;">
										${pending}
									</strong>

									<a href="${ctx}/admin/home?status=PENDING">
										View pending &rarr;
									</a>

								</div>


								<div class="card stat">

									<span>Approved Applications</span>

									<strong style="color: #059669;">
										${approved}
									</strong>

									<a href="${ctx}/admin/home?status=APPROVED">
										View approved &rarr;
									</a>

								</div>


								<div class="card stat">

									<span>Rejected Applications</span>

									<strong style="color: #dc2626;">
										${rejected}
									</strong>

									<a href="${ctx}/admin/home?status=REJECTED">
										View rejected &rarr;
									</a>

								</div>


								<div class="card stat">

									<span>Cancelled Applications</span>

									<strong style="color: #64748b;">
										${cancelled}
									</strong>

									<a href="${ctx}/admin/home?status=CANCELLED">
										View cancelled &rarr;
									</a>

								</div>

							</div>


							<!-- LOAN APPLICATIONS SECTION -->

							<section class="section card">

								<div class="section-head">

									<div>

										<span class="eyebrow">
											APPLICATION MANAGEMENT
										</span>

										<h2>Loan Applications</h2>

										<p class="muted">
											Search and filter customer applications.
										</p>

									</div>

								</div>


								<!-- SEARCH BAR AND FILTERS -->

								<form class="search-toolbar" action="${ctx}/admin/home" method="get">


									<!-- CUSTOMER NAME SEARCH BAR -->

									<div class="search-box">

										<span class="search-icon">

											<svg width="20" height="20" viewBox="0 0 24 24" fill="none"
												stroke="currentColor" stroke-width="2">

												<circle cx="11" cy="11" r="8" />

												<path d="M21 21L16.65 16.65" />

											</svg>

										</span>

										<input type="search" name="customerName" id="customerName"
											placeholder="Search customer name..." aria-label="Search customer name"
											maxlength="80" autocomplete="off" list="customerSuggestions"
											value="<c:out value='${customerName}'/>">


										<!-- CUSTOMER NAME SUGGESTIONS -->

										<datalist id="customerSuggestions">

											<c:forEach var="name" items="${customerNames}">

												<option value="<c:out value='${name}'/>">
												</option>

											</c:forEach>

										</datalist>

									</div>


									<!-- LOAN TYPE DROPDOWN -->

									<select name="loanType" id="loanType" aria-label="Filter by loan type">

										<option value="">
											All Loan Types
										</option>

										<c:forEach var="type" items="${loanTypes}">

											<option value="${type}" ${selectedLoanType==type ? 'selected' : '' }>

												<c:out value="${type.label}" />

											</option>

										</c:forEach>

									</select>


									<!-- LOAN STATUS DROPDOWN -->

									<select name="status" id="status" aria-label="Filter by loan status">

										<option value="">
											All Statuses
										</option>

										<c:forEach var="status" items="${statuses}">

											<option value="${status}" ${selectedStatus==status ? 'selected' : '' }>

												${status}

											</option>

										</c:forEach>

									</select>


									<!-- SEARCH BUTTON -->

									<button type="submit" class="search-btn">

										<svg width="18" height="18" viewBox="0 0 24 24" fill="none"
											stroke="currentColor" stroke-width="2">

											<circle cx="11" cy="11" r="8" />

											<path d="M21 21L16.65 16.65" />

										</svg>

										Search

									</button>


									<!-- RESET BUTTON -->

									<a href="${ctx}/admin/home" class="reset-btn">

										Reset

									</a>

								</form>


								<!-- NUMBER OF SEARCH RESULTS -->

								<div class="result-info">

									<span>

										Showing

										<span class="result-count">
											${resultCount}
										</span>

										of ${total} applications

									</span>

								</div>


								<!-- ACTIVE FILTERS -->

								<c:if test="${not empty customerName
                    or not empty selectedLoanType
                    or not empty selectedStatus}">

									<div class="alert success">

										<strong>Active filters:</strong>

										<c:if test="${not empty customerName}">

											Customer:
											<c:out value="${customerName}" />

											&nbsp; | &nbsp;

										</c:if>

										<c:if test="${not empty selectedLoanType}">

											Loan:
											<c:out value="${selectedLoanType.label}" />

											&nbsp; | &nbsp;

										</c:if>

										<c:if test="${not empty selectedStatus}">

											Status: ${selectedStatus}

										</c:if>

									</div>

								</c:if>


								<!-- DISPLAY APPLICATIONS -->

								<c:choose>

									<c:when test="${empty loans}">

										<div class="empty">

											<h3>No applications found</h3>

											<p>
												Try another customer name or
												change your selected filters.
											</p>

											<a href="${ctx}/admin/home" class="button outline">

												Show All Applications

											</a>

										</div>

									</c:when>

									<c:otherwise>

										<%@ include file="parts/loan-table.jspf" %>

									</c:otherwise>

								</c:choose>

							</section>

					</main>


					<footer>

						<strong>NEXORA DIGITAL BANKING</strong>

						<p>
							Administration Portal |
							Educational Banking Application
						</p>

					</footer>

			</body>

			</html>