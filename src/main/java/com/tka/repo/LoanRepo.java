
package com.tka.repo;

import com.tka.model.LoanApplication;
import com.tka.model.LoanStatus;
import com.tka.model.LoanType;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface LoanRepo extends JpaRepository<LoanApplication, Long> {

	// 1. Get all loans of a particular customer

	@EntityGraph(attributePaths = "customer")
	List<LoanApplication> findByCustomerIdOrderByAppliedAtDesc(Long customerId);

	// 2. Get all loan applications

	@EntityGraph(attributePaths = "customer")
	List<LoanApplication> findAllByOrderByAppliedAtDesc();

	// 3. Get loans by status

	@EntityGraph(attributePaths = "customer")
	List<LoanApplication> findByStatusOrderByAppliedAtDesc(LoanStatus status);

	// 4. Find loan by customer ID and loan ID

	@EntityGraph(attributePaths = "customer")
	Optional<LoanApplication> findByIdAndCustomerId(Long id, Long customerId);

	// 5. Find loan by ID

	@EntityGraph(attributePaths = "customer")
	Optional<LoanApplication> findOneById(Long id);

	// 6. Count loans by status

	long countByStatus(LoanStatus status);

	// 7. Count customer loans by status

	long countByCustomerIdAndStatus(Long customerId, LoanStatus status);

	// 8. Search and filter loan applications

	@EntityGraph(attributePaths = "customer")

	@Query("""
			SELECT l FROM LoanApplication l
			WHERE
			(
			    :customerName = ''
			    OR LOCATE(
			        LOWER(:customerName),
			        LOWER(l.customer.name)
			    ) > 0
			)
			AND
			(
			    :loanType IS NULL
			    OR l.loanType = :loanType
			)
			AND
			(
			    :status IS NULL
			    OR l.status = :status
			)
			ORDER BY l.appliedAt DESC, l.id DESC
			""")

	List<LoanApplication> searchLoans(

			@Param("customerName") String customerName,

			@Param("loanType") LoanType loanType,

			@Param("status") LoanStatus status

	);

	// 9. Get customer names for search suggestions

	@Query("""
			SELECT DISTINCT l.customer.name
			FROM LoanApplication l
			ORDER BY l.customer.name
			""")

	List<String> findAllCustomerNames();

}
