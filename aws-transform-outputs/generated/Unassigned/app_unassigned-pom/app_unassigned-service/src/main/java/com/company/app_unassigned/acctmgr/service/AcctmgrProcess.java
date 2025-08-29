package com.company.app_unassigned.acctmgr.service;

import com.company.app_unassigned.acctmgr.business.context.AcctmgrContext;
import com.netfective.bluage.gapwalk.rt.call.ExecutionController;

/**
 * Interface AcctmgrProcess.
 * 
 * Defines application services for AcctmgrProcess
 */
public interface AcctmgrProcess {

	/**
	 * Process operation acctmgr.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void acctmgr(final AcctmgrContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation initialization.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void initialization(final AcctmgrContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation validateCustomer.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void validateCustomer(final AcctmgrContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation validateAccount.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void validateAccount(final AcctmgrContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation actualUpdate.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void actualUpdate(final AcctmgrContext ctx, final ExecutionController ctrl);

	/**
	 * Process operation cleanup.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void cleanup(final AcctmgrContext ctx, final ExecutionController ctrl);

}
