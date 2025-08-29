
package com.company.app_unassigned.acctmgr.statemachine;

import com.company.app_unassigned.acctmgr.business.context.AcctmgrContext;
import com.company.app_unassigned.acctmgr.service.AcctmgrProcess;
import com.company.app_unassigned.acctmgr.statemachine.AcctmgrProcedureDivisionStateMachineController.Events;
import com.netfective.bluage.gapwalk.datasimplifier.utils.DataUtils;
import com.netfective.bluage.gapwalk.datasimplifier.utils.NumberUtils;
import com.netfective.bluage.gapwalk.rt.call.ExecutionController;
import com.netfective.bluage.gapwalk.rt.statemachine.StateMachineControllerWithContinuation;
import com.netfective.bluage.gapwalk.runtime.statements.InputDeviceHelper;
import com.netfective.bluage.gapwalk.runtime.tool.DisplayUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.context.annotation.Lazy;
import org.springframework.stereotype.Service;

/**
 * Service class containing states process used to drive state machine "AcctmgrProcedureDivisionStateMachine".
 */
@Service("com.company.app_unassigned.acctmgr.statemachine.AcctmgrProcedureDivisionStateMachineService")
@Lazy
public class AcctmgrProcedureDivisionStateMachineService {
	
	/**
	 * The logger.
	 */
	private static final Logger LOGGER = LoggerFactory.getLogger(AcctmgrProcedureDivisionStateMachineService.class);

	/**
	 * The associated state machine controller.
	 */
	@Autowired
	@Qualifier("com.company.app_unassigned.acctmgr.statemachine.AcctmgrProcedureDivisionStateMachineController")	
	private StateMachineControllerWithContinuation<Events> instanceStateMachineController;
	
	
	/**
	 * Service used by the state machine.
	 */
	@Autowired
	@Qualifier("com.company.app_unassigned.acctmgr.service.AcctmgrProcess")
	private AcctmgrProcess instanceAcctmgrProcess;
	
	
	

	/**
	 * State process operation mainLogic.
	 * 
	 *  ACCOUNT MANAGEMENT PROGRAM
	 *  This program handles customer account creation, updates, and del
	 *  It demonstrates various COBOL constructs and business logic patt
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void mainLogic(AcctmgrContext ctx, ExecutionController ctrl) {
		instanceAcctmgrProcess.initialization(ctx, ctrl);
		instanceStateMachineController.addContinuationEvent(Events.TO_MAIN_LOGIC_POST_MAINMENU, "END_OF_MAIN_MENU_POSTLOOP");
		instanceStateMachineController.sendEvent(Events.TO_MAIN_MENU_LOOP);

	}
	/**
	 * State process operation createAccount.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void createAccount(AcctmgrContext ctx, ExecutionController ctrl) {
				boolean res = false; 
		DisplayUtils.display(ctx, ctrl, LOGGER, "ENTER CUSTOMER ID: ");
		InputDeviceHelper.writeInto(ctrl.getExecutionContext(), ctx, ctx.getWsInputFields().getInCustomerIdReference());
		instanceAcctmgrProcess.validateCustomer(ctx, ctrl);
		if (DataUtils.compare(ctx.getWsTempStorage().getWsCustomerFoundReference(), "N") == 0) {
			DisplayUtils.display(ctx, ctrl, LOGGER, "CUSTOMER NOT FOUND");
			if (ctx.isExitParagraphThroughPerform()) {
				ctx.setExitParagraphThroughPerform(false);
				return;
			} else {
				instanceStateMachineController.sendEvent(Events.TO_UPDATE_ACCOUNT);
				return;
			}
		} else {
			DisplayUtils.display(ctx, ctrl, LOGGER, "ENTER ACCOUNT NUMBER: ");
			InputDeviceHelper.writeInto(ctrl.getExecutionContext(), ctx, ctx.getWsInputFields().getInAccountNumberReference());
			DisplayUtils.display(ctx, ctrl, LOGGER, "ENTER ACCOUNT NAME: ");
			InputDeviceHelper.writeInto(ctrl.getExecutionContext(), ctx, ctx.getWsInputFields().getInAccountNameReference());
			DisplayUtils.display(ctx, ctrl, LOGGER, "ENTER ACCOUNT TYPE (CH=CHECKING, SV=SAVINGS): ");
			InputDeviceHelper.writeInto(ctrl.getExecutionContext(), ctx, ctx.getWsInputFields().getInAccountTypeReference());
			DisplayUtils.display(ctx, ctrl, LOGGER, "ENTER INITIAL BALANCE: ");
			InputDeviceHelper.writeInto(ctrl.getExecutionContext(), ctx, ctx.getWsInputFields().getInAccountBalanceReference());
			DisplayUtils.display(ctx, ctrl, LOGGER, "ACCOUNT CREATED SUCCESSFULLY");
			ctx.getWsVariables().setWsTotalAccounts(ctx.getWsVariables().getWsTotalAccounts() + 1);
			res = instanceStateMachineController.sendContinuationEventIfActive("END_OF_CREATE_ACCOUNT");
			if (res) {
				return;
			} 
		}

	}
	/**
	 * State process operation updateAccount.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void updateAccount(AcctmgrContext ctx, ExecutionController ctrl) {
				boolean res = false; 
		DisplayUtils.display(ctx, ctrl, LOGGER, "ENTER ACCOUNT NUMBER TO UPDATE: ");
		InputDeviceHelper.writeInto(ctrl.getExecutionContext(), ctx, ctx.getWsInputFields().getInAccountNumberReference());
		instanceAcctmgrProcess.validateAccount(ctx, ctrl);
		if (DataUtils.compare(ctx.getWsTempStorage().getWsAccountFoundReference(), "N") == 0) {
			DisplayUtils.display(ctx, ctrl, LOGGER, "ACCOUNT NOT FOUND");
			if (ctx.isExitParagraphThroughPerform()) {
				ctx.setExitParagraphThroughPerform(false);
				return;
			} else {
				instanceStateMachineController.sendEvent(Events.TO_DELETE_ACCOUNT);
				return;
			}
		} else {
			DisplayUtils.display(ctx, ctrl, LOGGER, "ENTER NEW ACCOUNT NAME: ");
			InputDeviceHelper.writeInto(ctrl.getExecutionContext(), ctx, ctx.getWsInputFields().getInAccountNameReference());
			instanceAcctmgrProcess.actualUpdate(ctx, ctrl);
			if (NumberUtils.eq(ctx.getWsVariables().getWsReturnCodeReference(), 0)) {
				DisplayUtils.display(ctx, ctrl, LOGGER, "ACCOUNT UPDATED SUCCESSFULLY");
			} else {
				DisplayUtils.display(ctx, ctrl, LOGGER, "ERROR UPDATING ACCOUNT");
			}
			res = instanceStateMachineController.sendContinuationEventIfActive("END_OF_UPDATE_ACCOUNT");
			if (res) {
				return;
			} else {
				instanceStateMachineController.sendEvent(Events.TO_DELETE_ACCOUNT);
			}
		}

	}
	/**
	 * State process operation deleteAccount.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void deleteAccount(AcctmgrContext ctx, ExecutionController ctrl) {
				boolean res = false; 
		DisplayUtils.display(ctx, ctrl, LOGGER, "ENTER ACCOUNT NUMBER TO DELETE: ");
		InputDeviceHelper.writeInto(ctrl.getExecutionContext(), ctx, ctx.getWsInputFields().getInAccountNumberReference());
		instanceAcctmgrProcess.validateAccount(ctx, ctrl);
		if (DataUtils.compare(ctx.getWsTempStorage().getWsAccountFoundReference(), "N") == 0) {
			DisplayUtils.display(ctx, ctrl, LOGGER, "ACCOUNT NOT FOUND");
			if (ctx.isExitParagraphThroughPerform()) {
				ctx.setExitParagraphThroughPerform(false);
				return;
			} else {
				instanceStateMachineController.sendEvent(Events.TO_QUERY_ACCOUNT);
				return;
			}
		} else {
			DisplayUtils.display(ctx, ctrl, LOGGER, "ARE YOU SURE? (Y/N): ");
			InputDeviceHelper.writeInto(ctrl.getExecutionContext(), ctx, ctx.getWsInputFields().getInActionReference());
			if (DataUtils.compare(ctx.getWsInputFields().getInActionReference(), "Y") == 0 || DataUtils.compare(ctx.getWsInputFields().getInActionReference(), "y") == 0) {
				DisplayUtils.display(ctx, ctrl, LOGGER, "ACCOUNT DELETED SUCCESSFULLY");
				ctx.getWsVariables().setWsTotalAccounts(ctx.getWsVariables().getWsTotalAccounts() - 1);
			} else {
				DisplayUtils.display(ctx, ctrl, LOGGER, "ACCOUNT DELETION CANCELLED");
			}
			res = instanceStateMachineController.sendContinuationEventIfActive("END_OF_DELETE_ACCOUNT");
			if (res) {
				return;
			} else {
				instanceStateMachineController.sendEvent(Events.TO_QUERY_ACCOUNT);
			}
		}

	}
	/**
	 * State process operation queryAccount.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void queryAccount(AcctmgrContext ctx, ExecutionController ctrl) {
				boolean res = false; 
		DisplayUtils.display(ctx, ctrl, LOGGER, "ENTER ACCOUNT NUMBER TO QUERY: ");
		InputDeviceHelper.writeInto(ctrl.getExecutionContext(), ctx, ctx.getWsInputFields().getInAccountNumberReference());
		instanceAcctmgrProcess.validateAccount(ctx, ctrl);
		if (DataUtils.compare(ctx.getWsTempStorage().getWsAccountFoundReference(), "N") == 0) {
			DisplayUtils.display(ctx, ctrl, LOGGER, "ACCOUNT NOT FOUND");
			if (ctx.isExitParagraphThroughPerform()) {
				ctx.setExitParagraphThroughPerform(false);
				return;
			} else {
				instanceAcctmgrProcess.validateCustomer(ctx, ctrl);
				instanceAcctmgrProcess.validateAccount(ctx, ctrl);
				instanceAcctmgrProcess.actualUpdate(ctx, ctrl);
			}
		} 
		DisplayUtils.display(ctx, ctrl, LOGGER, "ACCOUNT INFORMATION:");
		DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "  ACCOUNT NUMBER: " , ctx.getWsInputFields().getInAccountNumber());
		DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "  CUSTOMER ID: " , ctx.getWsInputFields().getInCustomerId());
		DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "  ACCOUNT NAME: " , ctx.getWsInputFields().getInAccountName());
		DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "  ACCOUNT TYPE: " , ctx.getWsInputFields().getInAccountType());
		DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "  BALANCE: " , ctx.getWsInputFields().getInAccountBalanceReference().getDisplayValue(String.class));
		res = instanceStateMachineController.sendContinuationEventIfActive("END_OF_QUERY_ACCOUNT");
		if (res) {
			return;
		} else {
			instanceAcctmgrProcess.validateCustomer(ctx, ctrl);
			instanceAcctmgrProcess.validateAccount(ctx, ctrl);
			instanceAcctmgrProcess.actualUpdate(ctx, ctrl);
		}

	}
	/**
	 * State process operation mainMenuPostloop.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void mainMenuPostloop(AcctmgrContext ctx, ExecutionController ctrl) {
				boolean res = false; 
		res = instanceStateMachineController.sendContinuationEventIfActive("END_OF_MAIN_MENU_POSTLOOP");
		if (res) {
			return;
		} 

	}
	/**
	 * State process operation mainMenuLoop.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void mainMenuLoop(AcctmgrContext ctx, ExecutionController ctrl) {
		while (true) {
			if (DataUtils.compare(ctx.getWsInputFields().getInActionReference(), "X") == 0) {
				instanceStateMachineController.sendEvent(Events.TO_MAIN_MENU_POSTLOOP);
				return;
			} else {
				DisplayUtils.display(ctx, ctrl, LOGGER, "SELECT ACTION:");
				DisplayUtils.display(ctx, ctrl, LOGGER, "C=CREATE, U=UPDATE, D=DELETE, Q=QUERY, X=EXIT");
				InputDeviceHelper.writeInto(ctrl.getExecutionContext(), ctx, ctx.getWsInputFields().getInActionReference());
				if (DataUtils.compare(ctx.getWsInputFields().getInActionReference(), "C") == 0) {
					instanceStateMachineController.sendEvent(Events.TO_MAIN_MENU_CASEBRANCH);
					return;
				} else if (DataUtils.compare(ctx.getWsInputFields().getInActionReference(), "U") == 0) {
					instanceStateMachineController.sendEvent(Events.TO_MAIN_MENU_CASEBRANCH_1);
					return;
				} else if (DataUtils.compare(ctx.getWsInputFields().getInActionReference(), "D") == 0) {
					instanceStateMachineController.sendEvent(Events.TO_MAIN_MENU_CASEBRANCH_2);
					return;
				} else if (DataUtils.compare(ctx.getWsInputFields().getInActionReference(), "Q") == 0) {
					instanceStateMachineController.sendEvent(Events.TO_MAIN_MENU_CASEBRANCH_3);
					return;
				} else if (DataUtils.compare(ctx.getWsInputFields().getInActionReference(), "X") == 0) {
					
					/* 
					Do nothing */
				} else {
					DisplayUtils.display(ctx, ctrl, LOGGER, "INVALID ACTION, PLEASE TRY AGAIN");
				}
			}
		}

	}
	/**
	 * State process operation mainMenuCasebranch.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void mainMenuCasebranch(AcctmgrContext ctx, ExecutionController ctrl) {
		ctx.setExitParagraphThroughPerform(true);
		instanceStateMachineController.addContinuationEvent(Events.TO_MAIN_MENU_LOOP, "END_OF_CREATE_ACCOUNT");
		instanceStateMachineController.sendEvent(Events.TO_CREATE_ACCOUNT);

	}
	/**
	 * State process operation mainMenuCasebranch1.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void mainMenuCasebranch1(AcctmgrContext ctx, ExecutionController ctrl) {
		ctx.setExitParagraphThroughPerform(true);
		instanceStateMachineController.addContinuationEvent(Events.TO_MAIN_MENU_LOOP, "END_OF_UPDATE_ACCOUNT");
		instanceStateMachineController.sendEvent(Events.TO_UPDATE_ACCOUNT);

	}
	/**
	 * State process operation mainMenuCasebranch2.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void mainMenuCasebranch2(AcctmgrContext ctx, ExecutionController ctrl) {
		ctx.setExitParagraphThroughPerform(true);
		instanceStateMachineController.addContinuationEvent(Events.TO_MAIN_MENU_LOOP, "END_OF_DELETE_ACCOUNT");
		instanceStateMachineController.sendEvent(Events.TO_DELETE_ACCOUNT);

	}
	/**
	 * State process operation mainMenuCasebranch3.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void mainMenuCasebranch3(AcctmgrContext ctx, ExecutionController ctrl) {
		ctx.setExitParagraphThroughPerform(true);
		instanceStateMachineController.addContinuationEvent(Events.TO_MAIN_MENU_LOOP, "END_OF_QUERY_ACCOUNT");
		instanceStateMachineController.sendEvent(Events.TO_QUERY_ACCOUNT);

	}
	/**
	 * State process operation mainLogicPostMainmenu.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	void mainLogicPostMainmenu(AcctmgrContext ctx, ExecutionController ctrl) {
		instanceAcctmgrProcess.cleanup(ctx, ctrl);
		ctrl.stopRunUnit();

	}
}
