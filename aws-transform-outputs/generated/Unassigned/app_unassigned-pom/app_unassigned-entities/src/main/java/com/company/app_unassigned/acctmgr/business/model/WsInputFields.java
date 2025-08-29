package com.company.app_unassigned.acctmgr.business.model;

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
 * Data simplifier entity WsInputFields.
 * 
 * <p>About 'inAction' field, <br>
 * </p>
 * 
 * <p>About 'inCustomerId' field, <br>
 * </p>
 * 
 * <p>About 'inAccountNumber' field, <br>
 * </p>
 * 
 * <p>About 'inAccountName' field, <br>
 * </p>
 * 
 * <p>About 'inAccountType' field, <br>
 * </p>
 * 
 * <p>About 'inAccountBalance' field, <br>
 * </p>
 * 
 * @see RecordEntity
 */
public class WsInputFields extends RecordEntity {

	private final Group root = new Group(getData()); 
	private final Elementary inAction = new Elementary(root,new AlphanumericType(1));
	private final Elementary inCustomerId = new Elementary(root,new AlphanumericType(10));
	private final Elementary inAccountNumber = new Elementary(root,new AlphanumericType(16));
	private final Elementary inAccountName = new Elementary(root,new AlphanumericType(40));
	private final Elementary inAccountType = new Elementary(root,new AlphanumericType(2));
	private final Elementary inAccountBalance = new Elementary(root,new ZonedType(12, 2, false));
	
	/**
	 * Instantiate a new WsInputFields with a default record.
	 * @param configuration the configuration
	 */
	public WsInputFields(Configuration configuration) {
		super(configuration);
		setupRoot(root);
	}

	/**
	 * Instantiate a new WsInputFields bound to the provided record.
	 * @param configuration the configuration
	 * @param record the existing record to bind
	 */
	public WsInputFields(Configuration configuration, RecordAdaptable record) {
		super(configuration);
		setupRoot(root, record);
	}

	/**
	 * Gets the reference for attribute inAction.
	 * @return the inAction attribute reference
	 */
	public ElementaryRangeReference getInActionReference() {
		return inAction.getReference();
	}

	/**
	 * Getter for inAction attribute.
	 * @return inAction attribute
	 */
	public String getInAction() {
		return inAction.getValue();
	}

	/**
	 * Setter for inAction attribute.
	 * @param inAction the new value of inAction
	 */
	public void setInAction(String inAction) {
		this.inAction.setValue(inAction);
	}
	/**
	 * Gets the reference for attribute inCustomerId.
	 * @return the inCustomerId attribute reference
	 */
	public ElementaryRangeReference getInCustomerIdReference() {
		return inCustomerId.getReference();
	}

	/**
	 * Getter for inCustomerId attribute.
	 * @return inCustomerId attribute
	 */
	public String getInCustomerId() {
		return inCustomerId.getValue();
	}

	/**
	 * Setter for inCustomerId attribute.
	 * @param inCustomerId the new value of inCustomerId
	 */
	public void setInCustomerId(String inCustomerId) {
		this.inCustomerId.setValue(inCustomerId);
	}
	/**
	 * Gets the reference for attribute inAccountNumber.
	 * @return the inAccountNumber attribute reference
	 */
	public ElementaryRangeReference getInAccountNumberReference() {
		return inAccountNumber.getReference();
	}

	/**
	 * Getter for inAccountNumber attribute.
	 * @return inAccountNumber attribute
	 */
	public String getInAccountNumber() {
		return inAccountNumber.getValue();
	}

	/**
	 * Setter for inAccountNumber attribute.
	 * @param inAccountNumber the new value of inAccountNumber
	 */
	public void setInAccountNumber(String inAccountNumber) {
		this.inAccountNumber.setValue(inAccountNumber);
	}
	/**
	 * Gets the reference for attribute inAccountName.
	 * @return the inAccountName attribute reference
	 */
	public ElementaryRangeReference getInAccountNameReference() {
		return inAccountName.getReference();
	}

	/**
	 * Getter for inAccountName attribute.
	 * @return inAccountName attribute
	 */
	public String getInAccountName() {
		return inAccountName.getValue();
	}

	/**
	 * Setter for inAccountName attribute.
	 * @param inAccountName the new value of inAccountName
	 */
	public void setInAccountName(String inAccountName) {
		this.inAccountName.setValue(inAccountName);
	}
	/**
	 * Gets the reference for attribute inAccountType.
	 * @return the inAccountType attribute reference
	 */
	public ElementaryRangeReference getInAccountTypeReference() {
		return inAccountType.getReference();
	}

	/**
	 * Getter for inAccountType attribute.
	 * @return inAccountType attribute
	 */
	public String getInAccountType() {
		return inAccountType.getValue();
	}

	/**
	 * Setter for inAccountType attribute.
	 * @param inAccountType the new value of inAccountType
	 */
	public void setInAccountType(String inAccountType) {
		this.inAccountType.setValue(inAccountType);
	}
	/**
	 * Gets the reference for attribute inAccountBalance.
	 * @return the inAccountBalance attribute reference
	 */
	public ElementaryRangeReference getInAccountBalanceReference() {
		return inAccountBalance.getReference();
	}

	/**
	 * Getter for inAccountBalance attribute.
	 * @return inAccountBalance attribute
	 */
	public BigDecimal getInAccountBalance() {
		return inAccountBalance.getValue();
	}

	/**
	 * Setter for inAccountBalance attribute.
	 * @param inAccountBalance the new value of inAccountBalance
	 */
	public void setInAccountBalance(BigDecimal inAccountBalance) {
		this.inAccountBalance.setValue(inAccountBalance);
	}
}
