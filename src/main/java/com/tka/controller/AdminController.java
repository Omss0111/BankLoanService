
package com.tka.controller;

import com.tka.model.*;
import com.tka.services.*;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.orm.ObjectOptimisticLockingFailureException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/admin")
public class AdminController {

	@Autowired
	private CustomerService customerService;

	@Autowired
	private LoanService loanService;

	// 1. Admin login page

	@GetMapping("/login")
	public String loginPage(Model model) {

		model.addAttribute("adminLogin", true);

		return "login";
	}

	// 2. Verify admin login

	@PostMapping("/login")
	public String verifyLogin(@RequestParam String username, @RequestParam String password, HttpServletRequest request,
			Model model) {

		var admin = customerService.verifyLogin(username, password, Role.ADMIN);

		if (admin.isEmpty()) {

			model.addAttribute("error", "Invalid admin credentials.");

			model.addAttribute("adminLogin", true);

			return "login";
		}

		CustomerController.startSession(request, admin.get());

		return "redirect:/admin/home";
	}

	// 3. Admin dashboard with search and filters

	@GetMapping("/home")
	public String home(

			@RequestParam(name = "customerName", defaultValue = "") String customerName,

			@RequestParam(name = "loanType", required = false) LoanType loanType,

			@RequestParam(name = "status", required = false) LoanStatus status,

			Model model) {

		// Search loan applications

		List<LoanApplication> loans = loanService.searchLoans(customerName, loanType, status);

		// Send applications to JSP

		model.addAttribute("loans", loans);

		model.addAttribute("resultCount", loans.size());

		// Send selected filter values

		model.addAttribute("customerName", customerName);

		model.addAttribute("selectedLoanType", loanType);

		model.addAttribute("selectedStatus", status);

		// Populate customer name suggestions

		model.addAttribute("customerNames", loanService.getAllCustomerNames());

		// Populate dropdown options

		model.addAttribute("loanTypes", LoanType.values());

		model.addAttribute("statuses", LoanStatus.values());

		// Dashboard statistics

		long pending = loanService.count(LoanStatus.PENDING);

		long approved = loanService.count(LoanStatus.APPROVED);

		long rejected = loanService.count(LoanStatus.REJECTED);

		long cancelled = loanService.count(LoanStatus.CANCELLED);

		model.addAttribute("pending", pending);

		model.addAttribute("approved", approved);

		model.addAttribute("rejected", rejected);

		model.addAttribute("cancelled", cancelled);

		model.addAttribute("total", pending + approved + rejected + cancelled);

		return "admin-home";
	}

	// 4. View loan details

	@GetMapping("/loans/{id}")
	public String details(@PathVariable Long id, Model model) {

		LoanApplication loan = loanService.getLoan(id)
				.orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND));

		model.addAttribute("loan", loan);

		model.addAttribute("adminView", true);

		return "loan-detail";
	}

	// 5. Approve or reject loan

	@PostMapping("/loans/{id}/review")
	public String review(

			@PathVariable Long id,

			@RequestParam LoanStatus decision,

			@RequestParam(required = false) String remarks,

			RedirectAttributes redirect) {

		try {

			loanService.review(id, decision, remarks);

			redirect.addFlashAttribute("success", "Decision saved successfully.");

		} catch (IllegalArgumentException ex) {

			redirect.addFlashAttribute("error", ex.getMessage());

		} catch (ObjectOptimisticLockingFailureException ex) {

			redirect.addFlashAttribute("error", "Another review changed this loan. " + "Refresh and try again.");
		}

		return "redirect:/admin/loans/" + id;
	}

}
