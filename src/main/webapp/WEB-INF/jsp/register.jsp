<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="jakarta.tags.core" %>
		<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

			<c:set var="ctx" value="${pageContext.request.contextPath}" />

			<!DOCTYPE html>
			<html lang="en">

			<head>

				<meta charset="UTF-8">

				<meta name="viewport" content="width=device-width, initial-scale=1">

				<title>Create Account | Nexora Bank</title>

				<link rel="stylesheet" href="${ctx}/css/style.css">

			</head>

			<body>

				<%@ include file="parts/nav.jspf" %>

					<main class="container">

						<%@ include file="parts/messages.jspf" %>

							<section class="auth-layout register-layout">

								<!-- LEFT SIDE -->

								<div class="auth-story">

									<span class="eyebrow light">
										BECOME A NEXORA CUSTOMER
									</span>

									<h2>
										Your financial<br>
										journey starts here.
									</h2>

									<p>
										Create your account to explore loan products,
										calculate repayment estimates and submit applications.
									</p>

									<div class="auth-points">

										<div class="auth-point">
											<span>&#10003;</span>
											Simple registration process
										</div>

										<div class="auth-point">
											<span>&#10003;</span>
											Multiple loan options
										</div>

										<div class="auth-point">
											<span>&#10003;</span>
											Personal customer dashboard
										</div>

										<div class="auth-point">
											<span>&#10003;</span>
											Convenient application tracking
										</div>

									</div>

								</div>

								<!-- REGISTRATION FORM -->

								<div class="auth-content">

									<span class="eyebrow">
										NEW CUSTOMER REGISTRATION
									</span>

									<h1>Create your account</h1>

									<p class="muted">
										Enter fictional customer details for this demonstration.
									</p>

									<form class="form" id="registerForm" action="${ctx}/register" method="post">

										<input type="hidden" name="_csrf" value="${sessionScope.csrfToken}">

										<div class="form-grid">

											<!-- FULL NAME -->

											<label>

												Full name

												<input type="text" name="name" placeholder="Enter full name"
													value="<c:out value='${registerForm.name}'/>" maxlength="80"
													autocomplete="name" required>

											</label>

											<!-- EMAIL -->

											<label>

												Email address

												<input type="email" name="email" placeholder="Enter email address"
													value="<c:out value='${registerForm.email}'/>" maxlength="120"
													autocomplete="email" required>

											</label>

											<!-- MOBILE -->

											<label>

												Mobile number

												<input type="tel" name="mobile" placeholder="10-digit mobile number"
													value="<c:out value='${registerForm.mobile}'/>" pattern="[0-9]{10}"
													maxlength="10" autocomplete="tel" required>

											</label>

											<!-- USERNAME -->

											<label>

												Username

												<input type="text" name="username" placeholder="Choose a username"
													value="<c:out value='${registerForm.username}'/>"
													pattern="[A-Za-z0-9_]{3,40}" maxlength="40" autocomplete="username"
													required>

											</label>

											<!-- PASSWORD -->

											<label>

												Password

												<span class="password-wrap">

													<input type="password" id="password" name="password"
														placeholder="Minimum 8 characters" minlength="8" maxlength="72"
														autocomplete="new-password" required>

													<button type="button" class="password-toggle"
														aria-label="Show password" aria-pressed="false"
														onclick="togglePassword('password', this)">
														Show
													</button>

												</span>

											</label>

											<!-- CONFIRM PASSWORD -->

											<label>

												Confirm password

												<span class="password-wrap">

													<input type="password" id="confirmPassword" name="confirmPassword"
														placeholder="Re-enter password" minlength="8" maxlength="72"
														autocomplete="new-password" required>

													<button type="button" class="password-toggle"
														aria-label="Show password" aria-pressed="false"
														onclick="togglePassword('confirmPassword', this)">
														Show
													</button>

												</span>

											</label>

										</div>

										<p class="muted hint">

											Username must contain 3–40 letters,
											numbers or underscores. Password must
											contain at least 8 characters.

										</p>

										<button type="submit" class="button full">

											Create account &rarr;

										</button>

									</form>

									<p class="auth-footer">

										Already have an account?

										<a href="${ctx}/login">Sign in</a>

									</p>

								</div>

							</section>

					</main>

					<footer>

						<strong>NEXORA DIGITAL BANKING</strong>

						<p>Educational banking application.</p>

					</footer>

					<script>

						function togglePassword(id, button) {

							const input = document.getElementById(id);

							const show = input.type === "password";

							input.type = show ? "text" : "password";

							button.textContent = show ? "Hide" : "Show";

							button.setAttribute(
								"aria-pressed", String(show)
							);

							button.setAttribute(
								"aria-label", show ? "Hide password" : "Show password"
							);

						}

						const password =
							document.getElementById("password");

						const confirmPassword =
							document.getElementById("confirmPassword");

						function validatePassword() {

							if (password.value !== confirmPassword.value) {

								confirmPassword.setCustomValidity(
									"Passwords do not match."
								);

							} else {

								confirmPassword.setCustomValidity("");

							}

						}

						password.addEventListener("input", validatePassword);

						confirmPassword.addEventListener("input", validatePassword);

					</script>

			</body>

			</html>