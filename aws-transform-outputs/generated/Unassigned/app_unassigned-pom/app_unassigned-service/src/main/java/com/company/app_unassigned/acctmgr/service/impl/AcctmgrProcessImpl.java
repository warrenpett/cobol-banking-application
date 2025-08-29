
package com.company.app_unassigned.acctmgr.service.impl;

import com.company.app_unassigned.acctmgr.business.context.AcctmgrContext;
import com.company.app_unassigned.acctmgr.service.AcctmgrProcess;
import com.company.app_unassigned.acctmgr.statemachine.AcctmgrProcedureDivisionStateMachineController;
import com.netfective.bluage.gapwalk.datasimplifier.data.Record;
import com.netfective.bluage.gapwalk.datasimplifier.utils.DataUtils;
import com.netfective.bluage.gapwalk.rt.call.ExecutionController;
import com.netfective.bluage.gapwalk.rt.io.OpenMode;
import com.netfective.bluage.gapwalk.rt.io.SequentialFile;
import com.netfective.bluage.gapwalk.runtime.statements.CallBuilder;
import com.netfective.bluage.gapwalk.runtime.statements.DateHelper;
import com.netfective.bluage.gapwalk.runtime.statements.StringConcatenationBuilder;
import com.netfective.bluage.gapwalk.runtime.tool.DisplayUtils;
import java.math.BigDecimal;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Import;
import org.springframework.context.annotation.Lazy;
import org.springframework.stereotype.Service;

/**
 * Class AcctmgrProcessImpl
 * 
 * Defines application services for AcctmgrProcess
 * @see AcctmgrProcess
 */
@Service("com.company.app_unassigned.acctmgr.service.AcctmgrProcess")
@Import({
com.company.app_unassigned.acctmgr.statemachine.AcctmgrProcedureDivisionStateMachineController.class 
}) 	
@Lazy

public class AcctmgrProcessImpl implements AcctmgrProcess {

	/**
	 * The logger.
	 */
	private static final Logger LOGGER = LoggerFactory.getLogger(AcctmgrProcessImpl.class);

	@Autowired
	private AcctmgrProcedureDivisionStateMachineController acctmgrProcedureDivisionStateMachineRunner;


	/**
	 * Process operation acctmgr.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void acctmgr(final AcctmgrContext ctx, final ExecutionController ctrl) {
		acctmgrProcedureDivisionStateMachineRunner.run(ctx,ctrl);
	}

	/**
	 * Process operation initialization.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void initialization(final AcctmgrContext ctx, final ExecutionController ctrl) {
		SequentialFile accountFile = ctx.getAccountFileHandler(ctrl.getExecutionContext()); 
		SequentialFile customerFile = ctx.getCustomerFileHandler(ctrl.getExecutionContext()); 
		customerFile.open(OpenMode.INPUT);
		accountFile.open(OpenMode.INPUT);
		if (DataUtils.compare(ctx.getWsFileStatus().getCustomerStatusReference(), "00") != 0) {
			DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "ERROR OPENING CUSTOMER FILE: " , ctx.getWsFileStatus().getCustomerStatus());
			ctx.getWsVariables().setWsReturnCode(16);
			ctrl.stopRunUnit();
		} 
		if (DataUtils.compare(ctx.getWsFileStatus().getAccountStatusReference(), "00") != 0) {
			DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "ERROR OPENING ACCOUNT FILE: " , ctx.getWsFileStatus().getAccountStatus());
			ctx.getWsVariables().setWsReturnCode(16);
			ctrl.stopRunUnit();
		} 
		ctx.getWsVariables().setWsCurrentDate(DateHelper.getFormattedDate("yyyyMMddHHmmssSSZZZ"));
	}

	/**
	 * Process operation validateCustomer.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void validateCustomer(final AcctmgrContext ctx, final ExecutionController ctrl) {
		SequentialFile customerFile = ctx.getCustomerFileHandler(ctrl.getExecutionContext()); 
		boolean eof = false; 
		ctx.getWsTempStorage().setWsCustomerFound("N");
		ctx.getCustomerFile().getCustomerRecordReference().setBytes(Record.LOW_VALUES);
		customerFile.close();
		customerFile.open(OpenMode.INPUT);
		while (DataUtils.compare(ctx.getWsFileStatus().getCustomerStatusReference(), "00") == 0) {
			customerFile.read();
			eof = customerFile.isAtEnd();
			if (eof) {
				break;
			} else {
				if (DataUtils.compare(ctx.getCustomerFile().getCustIdReference(), ctx.getWsInputFields().getInCustomerIdReference()) == 0) {
					ctx.getWsTempStorage().setWsCustomerFound("Y");
					break;
				} 
			}
		}
	}

	/**
	 * Process operation validateAccount.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void validateAccount(final AcctmgrContext ctx, final ExecutionController ctrl) {
		SequentialFile accountFile = ctx.getAccountFileHandler(ctrl.getExecutionContext()); 
		boolean eof = false; 
		ctx.getWsTempStorage().setWsAccountFound("N");
		ctx.getAccountFile().getAccountRecordReference().setBytes(Record.LOW_VALUES);
		accountFile.close();
		accountFile.open(OpenMode.INPUT);
		while (DataUtils.compare(ctx.getWsFileStatus().getAccountStatusReference(), "00") == 0) {
			accountFile.read();
			eof = accountFile.isAtEnd();
			if (eof) {
				break;
			} else {
				if (DataUtils.compare(ctx.getAccountFile().getAcctNumberReference(), ctx.getWsInputFields().getInAccountNumberReference()) == 0) {
					ctx.getWsTempStorage().setWsAccountFound("Y");
					ctx.getWsInputFields().getInCustomerIdReference().setValue(ctx.getAccountFile().getAcctCustomerIdReference());
					ctx.getWsInputFields().getInAccountNameReference().setValue(ctx.getAccountFile().getAcctNameReference());
					ctx.getWsInputFields().getInAccountTypeReference().setValue(ctx.getAccountFile().getAcctTypeReference());
					ctx.getWsInputFields().setInAccountBalance(BigDecimal.valueOf(ctx.getAccountFile().getAcctBalance()));
					break;
				} 
			}
		}
	}

	/**
	 * Process operation actualUpdate.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void actualUpdate(final AcctmgrContext ctx, final ExecutionController ctrl) {
		DisplayUtils.display(ctx, ctrl, LOGGER, "UPDATING ACCOUNT FILE...");
		StringConcatenationBuilder.newInstance(ctx.getWsTempStorage().getWsCommandReference())
			.addDelimitedBySize("python3 update_account.py ")
			.addDelimitedBySize(ctx.getWsInputFields().getInAccountNumberReference().getBytes())
			.addDelimitedBySize(" \"")
			.addDelimitedBySize(ctx.getWsInputFields().getInAccountNameReference().getBytes())
			.addDelimitedBySize("\"")
			.end();
		ctrl.callSubProgram("SYSTEM", CallBuilder.newInstance()
			.byReference(ctx.getWsTempStorage().getWsCommandReference())
			.getArguments(), ctx);
		ctx.getWsVariables().setWsReturnCode(0);
		cleanup(ctx, ctrl);
		ctrl.stopProgram();
	}

	/**
	 * Process operation cleanup.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void cleanup(final AcctmgrContext ctx, final ExecutionController ctrl) {
		SequentialFile accountFile = ctx.getAccountFileHandler(ctrl.getExecutionContext()); 
		SequentialFile customerFile = ctx.getCustomerFileHandler(ctrl.getExecutionContext()); 
		customerFile.close();
		accountFile.close();
		DisplayUtils.display(ctx, ctrl, LOGGER, "PROGRAM COMPLETED");
		DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "TOTAL ACCOUNTS: " , ctx.getWsVariables().getWsTotalAccountsReference().getDisplayValue(String.class));
		DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "RETURN CODE: " , ctx.getWsVariables().getWsReturnCodeReference().getDisplayValue(String.class));
	}

}
