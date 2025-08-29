package com.company.app_unassigned.intcalc.business.model;

import com.netfective.bluage.gapwalk.datasimplifier.configuration.Configuration;
import com.netfective.bluage.gapwalk.datasimplifier.data.RecordAdaptable;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Elementary;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Group;
import com.netfective.bluage.gapwalk.datasimplifier.entity.ElementaryRangeReference;
import com.netfective.bluage.gapwalk.datasimplifier.entity.RecordEntity;
import com.netfective.bluage.gapwalk.datasimplifier.metadata.type.AlphanumericType;
import com.netfective.bluage.gapwalk.datasimplifier.metadata.type.ZonedType;
import java.math.BigDecimal;
/**
 * Data simplifier entity WorkingVariables.
 * 
 * <p>About 'wsCurrentDate' field, <br>
 * </p>
 * 
 * <p>About 'wsReturnCode' field, <br>
 * </p>
 * 
 * <p>About 'wsErrorCount' field, <br>
 * </p>
 * 
 * <p>About 'wsSuccessCount' field, <br>
 * </p>
 * 
 * <p>About 'wsTotalAccounts' field, <br>
 * </p>
 * 
 * <p>About 'wsTotalInterest' field, <br>
 * </p>
 * 
 * @see RecordEntity
 */
public class WorkingVariables extends RecordEntity {

	private final Group root = new Group(getData()); 
	private final Elementary wsCurrentDate = new Elementary(root,new AlphanumericType(8));
	private final Elementary wsReturnCode = new Elementary(root,new ZonedType(2, 0, false),Short.valueOf("0"));
	private final Elementary wsErrorCount = new Elementary(root,new ZonedType(3, 0, false),Short.valueOf("0"));
	private final Elementary wsSuccessCount = new Elementary(root,new ZonedType(3, 0, false),Short.valueOf("0"));
	private final Elementary wsTotalAccounts = new Elementary(root,new ZonedType(5, 0, false),Integer.valueOf("0"));
	private final Elementary wsTotalInterest = new Elementary(root,new ZonedType(12, 2, false),new BigDecimal("0"));
	
	/**
	 * Instantiate a new WorkingVariables with a default record.
	 * @param configuration the configuration
	 */
	public WorkingVariables(Configuration configuration) {
		super(configuration);
		setupRoot(root);
	}

	/**
	 * Instantiate a new WorkingVariables bound to the provided record.
	 * @param configuration the configuration
	 * @param record the existing record to bind
	 */
	public WorkingVariables(Configuration configuration, RecordAdaptable record) {
		super(configuration);
		setupRoot(root, record);
	}

	/**
	 * Gets the reference for attribute wsCurrentDate.
	 * @return the wsCurrentDate attribute reference
	 */
	public ElementaryRangeReference getWsCurrentDateReference() {
		return wsCurrentDate.getReference();
	}

	/**
	 * Getter for wsCurrentDate attribute.
	 * @return wsCurrentDate attribute
	 */
	public String getWsCurrentDate() {
		return wsCurrentDate.getValue();
	}

	/**
	 * Setter for wsCurrentDate attribute.
	 * @param wsCurrentDate the new value of wsCurrentDate
	 */
	public void setWsCurrentDate(String wsCurrentDate) {
		this.wsCurrentDate.setValue(wsCurrentDate);
	}
	/**
	 * Gets the reference for attribute wsReturnCode.
	 * @return the wsReturnCode attribute reference
	 */
	public ElementaryRangeReference getWsReturnCodeReference() {
		return wsReturnCode.getReference();
	}

	/**
	 * Getter for wsReturnCode attribute.
	 * @return wsReturnCode attribute
	 */
	public int getWsReturnCode() {
		return wsReturnCode.getValue();
	}

	/**
	 * Setter for wsReturnCode attribute.
	 * @param wsReturnCode the new value of wsReturnCode
	 */
	public void setWsReturnCode(int wsReturnCode) {
		this.wsReturnCode.setValue(wsReturnCode);
	}
	/**
	 * Gets the reference for attribute wsErrorCount.
	 * @return the wsErrorCount attribute reference
	 */
	public ElementaryRangeReference getWsErrorCountReference() {
		return wsErrorCount.getReference();
	}

	/**
	 * Getter for wsErrorCount attribute.
	 * @return wsErrorCount attribute
	 */
	public int getWsErrorCount() {
		return wsErrorCount.getValue();
	}

	/**
	 * Setter for wsErrorCount attribute.
	 * @param wsErrorCount the new value of wsErrorCount
	 */
	public void setWsErrorCount(int wsErrorCount) {
		this.wsErrorCount.setValue(wsErrorCount);
	}
	/**
	 * Gets the reference for attribute wsSuccessCount.
	 * @return the wsSuccessCount attribute reference
	 */
	public ElementaryRangeReference getWsSuccessCountReference() {
		return wsSuccessCount.getReference();
	}

	/**
	 * Getter for wsSuccessCount attribute.
	 * @return wsSuccessCount attribute
	 */
	public int getWsSuccessCount() {
		return wsSuccessCount.getValue();
	}

	/**
	 * Setter for wsSuccessCount attribute.
	 * @param wsSuccessCount the new value of wsSuccessCount
	 */
	public void setWsSuccessCount(int wsSuccessCount) {
		this.wsSuccessCount.setValue(wsSuccessCount);
	}
	/**
	 * Gets the reference for attribute wsTotalAccounts.
	 * @return the wsTotalAccounts attribute reference
	 */
	public ElementaryRangeReference getWsTotalAccountsReference() {
		return wsTotalAccounts.getReference();
	}

	/**
	 * Getter for wsTotalAccounts attribute.
	 * @return wsTotalAccounts attribute
	 */
	public int getWsTotalAccounts() {
		return wsTotalAccounts.getValue();
	}

	/**
	 * Setter for wsTotalAccounts attribute.
	 * @param wsTotalAccounts the new value of wsTotalAccounts
	 */
	public void setWsTotalAccounts(int wsTotalAccounts) {
		this.wsTotalAccounts.setValue(wsTotalAccounts);
	}
	/**
	 * Gets the reference for attribute wsTotalInterest.
	 * @return the wsTotalInterest attribute reference
	 */
	public ElementaryRangeReference getWsTotalInterestReference() {
		return wsTotalInterest.getReference();
	}

	/**
	 * Getter for wsTotalInterest attribute.
	 * @return wsTotalInterest attribute
	 */
	public BigDecimal getWsTotalInterest() {
		return wsTotalInterest.getValue();
	}

	/**
	 * Setter for wsTotalInterest attribute.
	 * @param wsTotalInterest the new value of wsTotalInterest
	 */
	public void setWsTotalInterest(BigDecimal wsTotalInterest) {
		this.wsTotalInterest.setValue(wsTotalInterest);
	}
}
