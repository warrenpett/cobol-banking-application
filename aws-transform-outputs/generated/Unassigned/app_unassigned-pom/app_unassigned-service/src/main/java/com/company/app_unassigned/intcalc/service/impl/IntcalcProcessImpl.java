
package com.company.app_unassigned.intcalc.service.impl;

import com.company.app_unassigned.intcalc.business.context.IntcalcContext;
import com.company.app_unassigned.intcalc.service.IntcalcProcess;
import com.netfective.bluage.gapwalk.datasimplifier.data.Record;
import com.netfective.bluage.gapwalk.datasimplifier.utils.DataUtils;
import com.netfective.bluage.gapwalk.datasimplifier.utils.NumberUtils;
import com.netfective.bluage.gapwalk.rt.call.ExecutionController;
import com.netfective.bluage.gapwalk.rt.io.OpenMode;
import com.netfective.bluage.gapwalk.rt.io.SequentialFile;
import com.netfective.bluage.gapwalk.runtime.statements.DateHelper;
import com.netfective.bluage.gapwalk.runtime.tool.DisplayUtils;
import java.math.BigDecimal;
import java.math.MathContext;
import java.math.RoundingMode;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.context.annotation.Lazy;
import org.springframework.stereotype.Service;

/**
 * Class IntcalcProcessImpl
 * 
 * Defines application services for IntcalcProcess
 * @see IntcalcProcess
 */
@Service("com.company.app_unassigned.intcalc.service.IntcalcProcess")
@Lazy

public class IntcalcProcessImpl implements IntcalcProcess {

	/**
	 * The logger.
	 */
	private static final Logger LOGGER = LoggerFactory.getLogger(IntcalcProcessImpl.class);


	/**
	 * Process operation mainProgram.
	 * 
	 * PROGRAM-ID.INTCALC.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void mainProgram(final IntcalcContext ctx, final ExecutionController ctrl) {
		initialization(ctx, ctrl);
		processInterest(ctx, ctrl);
		cleanup(ctx, ctrl);
		ctrl.stopRunUnit();
	}

	/**
	 * Process operation initialization.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void initialization(final IntcalcContext ctx, final ExecutionController ctrl) {
		ctx.getWorkingVariables().setWsCurrentDate(DateHelper.getFormattedDate("yyyyMMddHHmmssSSZZZ"));
		openFiles(ctx, ctrl);
		DisplayUtils.display(ctx, ctrl, LOGGER, "INTEREST CALCULATION SYSTEM STARTED");
	}

	/**
	 * Process operation openFiles.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void openFiles(final IntcalcContext ctx, final ExecutionController ctrl) {
		SequentialFile accountFile = ctx.getAccountFileHandler(ctrl.getExecutionContext()); 
		accountFile.open(OpenMode.IO);
		if (DataUtils.compare(ctx.getFileStatusFields().getAccountStatusReference(), "00") != 0) {
			DisplayUtils.display(ctx, ctrl, LOGGER, "ERROR OPENING ACCOUNT FILE");
			ctx.getWorkingVariables().setWsReturnCode(16);
			ctrl.stopRunUnit();
		}
	}

	/**
	 * Process operation processInterest.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void processInterest(final IntcalcContext ctx, final ExecutionController ctrl) {
		DisplayUtils.display(ctx, ctrl, LOGGER, "PROCESSING INTEREST CALCULATIONS");
		DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "DATE: " , ctx.getWorkingVariables().getWsCurrentDate());
		readAllAccounts(ctx, ctrl);
		displaySummary(ctx, ctrl);
	}

	/**
	 * Process operation readAllAccounts.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void readAllAccounts(final IntcalcContext ctx, final ExecutionController ctrl) {
		SequentialFile accountFile = ctx.getAccountFileHandler(ctrl.getExecutionContext()); 
		boolean eof = false; 
		ctx.getAccountFile().getFileAccountRecordReference().setBytes(Record.LOW_VALUES);
		DisplayUtils.display(ctx, ctrl, LOGGER, "STARTING TO READ ACCOUNTS");
		while (DataUtils.compare(ctx.getFileStatusFields().getAccountStatusReference(), "00") == 0) {
			accountFile.read();
			eof = accountFile.isAtEnd();
			if (eof) {
				DisplayUtils.display(ctx, ctrl, LOGGER, "REACHED END OF FILE");
				break;
			} else {
				DisplayUtils.display(ctx, ctrl, LOGGER, "READING ACCOUNT RECORD");
				processAccountInterest(ctx, ctrl);
			}
		}
	}

	/**
	 * Process operation processAccountInterest.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void processAccountInterest(final IntcalcContext ctx, final ExecutionController ctrl) {
		ctx.getTemporaryStorage().getTempAccountRecordReference().setBytes(ctx.getAccountFile().getFileAccountRecordReference().getBytes());
		DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "ACCOUNT TYPE: " , ctx.getTemporaryStorage().getTempAcctType());
		DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "ACCOUNT STATUS: " , ctx.getTemporaryStorage().getTempAcctStatus());
		DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "ACCOUNT BALANCE: " , ctx.getTemporaryStorage().getTempAcctCurrentBalanceReference().getDisplayValue(String.class));
		validateAccountForInterest(ctx, ctrl);
		if (DataUtils.compare(ctx.getValidationFlags().getValAccountActiveReference(), "Y") == 0 && DataUtils.compare(ctx.getValidationFlags().getValBalanceEligibleReference(), "Y") == 0 && DataUtils.compare(ctx.getValidationFlags().getValAccountTypeReference(), "Y") == 0) {
			calculateInterest(ctx, ctrl);
			ctx.getWorkingVariables().setWsSuccessCount(ctx.getWorkingVariables().getWsSuccessCount() + 1);
		} else {
			ctx.getWorkingVariables().setWsErrorCount(ctx.getWorkingVariables().getWsErrorCount() + 1);
		}
		ctx.getWorkingVariables().setWsTotalAccounts(ctx.getWorkingVariables().getWsTotalAccounts() + 1);
	}

	/**
	 * Process operation validateAccountForInterest.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void validateAccountForInterest(final IntcalcContext ctx, final ExecutionController ctrl) {
		validateAccountStatus(ctx, ctrl);
		validateBalanceEligibility(ctx, ctrl);
		validateAccountType(ctx, ctrl);
	}

	/**
	 * Process operation validateAccountStatus.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void validateAccountStatus(final IntcalcContext ctx, final ExecutionController ctrl) {
		if (DataUtils.compare(ctx.getTemporaryStorage().getTempAcctStatusReference(), "O") == 0) {
			ctx.getValidationFlags().setValAccountActive("Y");
		} else {
			ctx.getValidationFlags().setValAccountActive("N");
		}
	}

	/**
	 * Process operation validateBalanceEligibility.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void validateBalanceEligibility(final IntcalcContext ctx, final ExecutionController ctrl) {
		ctx.getConvertedBalance().setConvertedBalance(new BigDecimal(ctx.getTemporaryStorage().getTempAcctCurrentBalance()).divide(new BigDecimal("100"), MathContext.DECIMAL128));
		if (NumberUtils.gt(ctx.getConvertedBalance().getConvertedBalanceReference(), 0)) {
			ctx.getValidationFlags().setValBalanceEligible("Y");
		} else {
			ctx.getValidationFlags().setValBalanceEligible("N");
		}
	}

	/**
	 * Process operation validateAccountType.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void validateAccountType(final IntcalcContext ctx, final ExecutionController ctrl) {
		if (DataUtils.compare(ctx.getTemporaryStorage().getTempAcctTypeReference(), "SV") == 0 || DataUtils.compare(ctx.getTemporaryStorage().getTempAcctTypeReference(), "IN") == 0) {
			ctx.getValidationFlags().setValAccountType("Y");
		} else {
			ctx.getValidationFlags().setValAccountType("N");
		}
	}

	/**
	 * Process operation calculateInterest.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void calculateInterest(final IntcalcContext ctx, final ExecutionController ctrl) {
		ctx.getCalculationParameters().setCpInterestAmount((ctx.getConvertedBalance().getConvertedBalance().multiply(ctx.getCalculationParameters().getCpInterestRate().divide(new BigDecimal("100"), MathContext.DECIMAL128).setScale(ctx.getCalculationParameters().getCpInterestAmount().scale(), RoundingMode.DOWN))).multiply(new BigDecimal(ctx.getCalculationParameters().getCpDaysSinceLastInt()).divide(new BigDecimal(ctx.getCalculationParameters().getCpDaysInYear()), MathContext.DECIMAL128)));
		if (NumberUtils.lt(ctx.getCalculationParameters().getCpInterestAmountReference(), ctx.getCalculationParameters().getCpMinimumInterestReference())) {
			ctx.getCalculationParameters().setCpInterestAmount(BigDecimal.ZERO);
		} 
		ctx.getWorkingVariables().setWsTotalInterest(ctx.getWorkingVariables().getWsTotalInterest().add(ctx.getCalculationParameters().getCpInterestAmount()));
	}

	/**
	 * Process operation displaySummary.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void displaySummary(final IntcalcContext ctx, final ExecutionController ctrl) {
		DisplayUtils.display(ctx, ctrl, LOGGER, " ");
		DisplayUtils.display(ctx, ctrl, LOGGER, "PROCESSING SUMMARY");
		DisplayUtils.display(ctx, ctrl, LOGGER, "=================");
		DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "TOTAL ACCOUNTS PROCESSED: " , ctx.getWorkingVariables().getWsTotalAccountsReference().getDisplayValue(String.class));
		DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "SUCCESSFUL CALCULATIONS: " , ctx.getWorkingVariables().getWsSuccessCountReference().getDisplayValue(String.class));
		DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "ERRORS ENCOUNTERED: " , ctx.getWorkingVariables().getWsErrorCountReference().getDisplayValue(String.class));
		DisplayUtils.display(ctx, ctrl, LOGGER, "{}{}" , "TOTAL INTEREST CALCULATED: " , ctx.getWorkingVariables().getWsTotalInterestReference().getDisplayValue(String.class));
	}

	/**
	 * Process operation cleanup.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void cleanup(final IntcalcContext ctx, final ExecutionController ctrl) {
		closeFiles(ctx, ctrl);
		DisplayUtils.display(ctx, ctrl, LOGGER, "PROCESSING COMPLETED");
	}

	/**
	 * Process operation closeFiles.
	 * 
	 * @param ctx 
	 * @param ctrl 
	 */
	@Override
	public void closeFiles(final IntcalcContext ctx, final ExecutionController ctrl) {
		SequentialFile accountFile = ctx.getAccountFileHandler(ctrl.getExecutionContext()); 
		accountFile.close();
	}

}
