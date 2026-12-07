<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="jakarta.tags.core" %>
		<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

			<c:set var="ctx" value="${pageContext.request.contextPath}" />

			<!DOCTYPE html>
			<html lang="en">

			<head>

				<meta charset="UTF-8">

				<meta name="viewport" content="width=device-width, initial-scale=1">

				<title>Nexora Bank | Digital Loan Services</title>

				<link rel="stylesheet" href="${ctx}/css/style.css">

			</head>

			<body>

				<%@ include file="parts/nav.jspf" %>

					<main class="container">

						<%@ include file="parts/messages.jspf" %>

							<!-- HERO SECTION -->

							<section class="hero">

								<div>

									<span class="eyebrow light">
										THE SMARTER WAY TO BORROW
									</span>

									<h1>
										Your ambitions.<br>
										<span>Our financial solutions.</span>
									</h1>

									<p>
										Take the next step towards your financial goals.
										Explore flexible loan options, calculate your EMI
										and manage your applications in one place.
									</p>

									<div class="actions">

										<c:choose>

											<c:when test="${sessionScope.role == 'CUSTOMER'}">

												<a class="button" href="${ctx}/customer/home">
													Open dashboard
												</a>

												<a class="button ghost" href="${ctx}/customer/loans/apply">
													Apply for loan
												</a>

											</c:when>

											<c:when test="${sessionScope.role == 'ADMIN'}">

												<a class="button" href="${ctx}/admin/home">
													Open admin dashboard
												</a>

											</c:when>

											<c:otherwise>

												<a class="button" href="${ctx}/register">
													Get started &rarr;
												</a>

												<a class="button ghost" href="#loan-products">
													Explore loans
												</a>

											</c:otherwise>

										</c:choose>

									</div>

								</div>

								<aside class="hero-panel">

									<span class="eyebrow light">
										THREE SIMPLE STEPS
									</span>

									<div>

										<b>01</b>

										<section>
											<strong>Choose your loan</strong>
											<small>Explore available financing options</small>
										</section>

									</div>

									<div>

										<b>02</b>

										<section>
											<strong>Apply digitally</strong>
											<small>Complete your application online</small>
										</section>

									</div>

									<div>

										<b>03</b>

										<section>
											<strong>Track your application</strong>
											<small>View updates from your dashboard</small>
										</section>

									</div>

								</aside>

							</section>

							<!-- FEATURES -->

							<section class="feature-strip">

								<article class="card feature">

									<div class="feature-icon">&#10003;</div>

									<div>
										<h3>Digital applications</h3>
										<p>Apply online through your account.</p>
									</div>

								</article>

								<article class="card feature">

									<div class="feature-icon">&#8377;</div>

									<div>
										<h3>Transparent estimates</h3>
										<p>Calculate EMI before applying.</p>
									</div>

								</article>

								<article class="card feature">

									<div class="feature-icon">&#8635;</div>

									<div>
										<h3>Application tracking</h3>
										<p>View your latest application status.</p>
									</div>

								</article>

							</section>

							<!-- LOAN PRODUCTS -->

							<section class="section" id="loan-products">

								<div class="section-head">

									<div>

										<span class="eyebrow">
											FINANCIAL SOLUTIONS
										</span>

										<h2>Find the right loan for you</h2>

										<p class="muted">
											Financing options for different financial needs.
										</p>

									</div>

									<span class="muted">
										Illustrative annual interest rates
									</span>

								</div>

								<%@ include file="parts/loan-cards.jspf" %>

							</section>

							<!-- CALL TO ACTION -->

							<c:if test="${empty sessionScope.userId}">

								<section class="section card">

									<div class="section-head">

										<div>

											<span class="eyebrow">
												START YOUR JOURNEY
											</span>

											<h2>Ready to achieve your financial goals?</h2>

											<p class="muted">
												Create an account and explore our loan services.
											</p>

										</div>

										<a class="button" href="${ctx}/register">
											Create account &rarr;
										</a>

									</div>

								</section>

							</c:if>

					</main>

					<footer>

						<strong>NEXORA DIGITAL BANKING</strong>

						<p>
							Educational banking application |
							Interest rates are illustrative.
						</p>

					</footer>

			</body>

			</html>