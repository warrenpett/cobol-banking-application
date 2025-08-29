package com.company.app_unassigned.intcalc.service;

import com.company.app_unassigned.intcalc.business.context.IntcalcContext;
import com.netfective.bluage.gapwalk.rt.call.ExecutionController;

/**
 * Interface IntcalcProcess.
 * 
 * Defines application services for IntcalcProcess
 */
public interface IntcalcProcess {

	/**
	 * Process operation mainProgram.
	 * 
	 * PROGRAM-ID.INTCALC.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void mainProgram(final IntcalcContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation initialization.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void initialization(final IntcalcContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation openFiles.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void openFiles(final IntcalcContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation processInterest.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void processInterest(final IntcalcContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation readAllAccounts.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void readAllAccounts(final IntcalcContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation processAccountInterest.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void processAccountInterest(final IntcalcContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation validateAccountForInterest.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void validateAccountForInterest(final IntcalcContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation validateAccountStatus.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void validateAccountStatus(final IntcalcContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation validateBalanceEligibility.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void validateBalanceEligibility(final IntcalcContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation validateAccountType.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void validateAccountType(final IntcalcContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation calculateInterest.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void calculateInterest(final IntcalcContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation displaySummary.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void displaySummary(final IntcalcContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation cleanup.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void cleanup(final IntcalcContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation closeFiles.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void closeFiles(final IntcalcContext ctx, final ExecutionController ctrl);

}
