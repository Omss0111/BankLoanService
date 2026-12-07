<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="jakarta.tags.core" %>
		<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

			<c:set var="ctx" value="${pageContext.request.contextPath}" />

			<!DOCTYPE html>
			<html lang="en">

			<head>

				<meta charset="UTF-8">

				<meta name="viewport" content="width=device-width, initial-scale=1">

				<title>Login | Nexora Bank</title>

				<link rel="stylesheet" href="${ctx}/css/style.css">

			</head>

			<body>

				<%@ include file="parts/nav.jspf" %>

					<main class="container">

						<%@ include file="parts/messages.jspf" %>

							<section class="auth-layout">

								<!-- LEFT PANEL -->

								<div class="auth-story">

									<span class="eyebrow light">
										NEXORA DIGITAL BANKING
									</span>

									<h2>
										Banking made<br>
										simpler.
									</h2>

									<p>
										Manage your financial goals, loan applications
										and account details through one convenient platform.
									</p>

									<div class="auth-points">

										<div class="auth-point">
											<span>&#10003;</span>
											Easy online loan applications
										</div>

										<div class="auth-point">
											<span>&#10003;</span>
											Real-time EMI estimates
										</div>

										<div class="auth-point">
											<span>&#10003;</span>
											Application status tracking
										</div>

									</div>

								</div>

								<!-- RIGHT PANEL -->

								<div class="auth-content">

									<div class="portal-switch">

										<a href="${ctx}/login" class="${adminLogin ? '' : 'active'}">
											Customer
										</a>

										<a href="${ctx}/admin/login" class="${adminLogin ? 'active' : ''}">
											Administrator
										</a>

									</div>

									<span class="eyebrow">
										${adminLogin ? 'ADMINISTRATOR PORTAL' : 'CUSTOMER PORTAL'}
									</span>

									<h1>
										${adminLogin ? 'Admin login' : 'Welcome back'}
									</h1>

									<p class="muted">

										<c:choose>

											<c:when test="${adminLogin}">
												Sign in to review and manage loan applications.
											</c:when>

											<c:otherwise>
												Sign in to access your banking account.
											</c:otherwise>

										</c:choose>

									</p>

									<form class="form" method="post"
										action="${ctx}${adminLogin ? '/admin/login' : '/login'}">

										<input type="hidden" name="_csrf" value="${sessionScope.csrfToken}">

										<label>

											Username

											<input type="text" name="username" placeholder="Enter your username"
												maxlength="40" autocomplete="username" required>

										</label>

										<label>

											Password

											<span class="password-wrap">

												<input type="password" id="password" name="password"
													placeholder="Enter your password" maxlength="72"
													autocomplete="current-password" required>

												<button type="button" class="password-toggle" id="togglePassword"
													aria-label="Show password" aria-pressed="false"
													onclick="togglePasswordVisibility()">
													Show
												</button>

											</span>

										</label>

										<button type="submit" class="button full">
											Sign in &rarr;
										</button>

									</form>

									<div class="auth-footer">

										<c:choose>

											<c:when test="${adminLogin}">

												Customer?

												<a href="${ctx}/login">
													Customer login
												</a>

											</c:when>

											<c:otherwise>

												Don't have an account?

												<a href="${ctx}/register">
													Create account
												</a>

											</c:otherwise>

										</c:choose>

									</div>

								</div>

							</section>

					</main>

					<footer>

						<strong>NEXORA DIGITAL BANKING</strong>

						<p>Educational banking application.</p>

					</footer>

					<script>

						function togglePasswordVisibility() {

							const password =
								document.getElementById("password");

							const button =
								document.getElementById("togglePassword");

							const show = password.type === "password";

							password.type = show ? "text" : "password";

							button.textContent = show ? "Hide" : "Show";

							button.setAttribute(
								"aria-pressed", String(show)
							);

							button.setAttribute(
								"aria-label", show ? "Hide password" : "Show password"
							);

						}

					</script>

			</body>

			</html>