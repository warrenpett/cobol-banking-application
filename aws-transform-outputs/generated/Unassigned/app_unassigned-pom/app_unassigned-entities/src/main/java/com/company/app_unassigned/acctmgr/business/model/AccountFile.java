package com.company.app_unassigned.acctmgr.business.model;

import com.netfective.bluage.gapwalk.datasimplifier.configuration.Configuration;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Elementary;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Group;
import com.netfective.bluage.gapwalk.datasimplifier.entity.ElementaryRangeReference;
import com.netfective.bluage.gapwalk.datasimplifier.entity.RangeReference;
import com.netfective.bluage.gapwalk.datasimplifier.entity.RecordEntity;
import com.netfective.bluage.gapwalk.datasimplifier.metadata.type.AlphanumericType;
import com.netfective.bluage.gapwalk.datasimplifier.metadata.type.ZonedType;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.context.annotation.Lazy;
import org.springframework.context.annotation.Scope;
import org.springframework.stereotype.Component;

/**
 * Data simplifier file AccountFile.
 * 
 * <p>About 'accountRecord' field, <br>uml entity: com.company.app_unassigned.acctmgr.business.model.AccountRecord
 * <br></p>
 * 
 */
@Component("com.company.app_unassigned.acctmgr.business.model.AccountFile")
@Lazy
@Scope("prototype")
public class AccountFile extends RecordEntity {

	private final Group root = new Group(getData());
	private final Group accountRecord = new Group(root);
	private final Elementary acctNumber = new Elementary(accountRecord,new AlphanumericType(16));
	private final Elementary acctCustomerId = new Elementary(accountRecord,new AlphanumericType(10));
	private final Elementary acctName = new Elementary(accountRecord,new AlphanumericType(40));
	private final Elementary acctType = new Elementary(accountRecord,new AlphanumericType(2));
	private final Elementary acctBalance = new Elementary(accountRecord,new ZonedType(15, 0, false));
	private final Elementary acctStatus = new Elementary(accountRecord,new AlphanumericType(1));
	private final Elementary acctOpenDate = new Elementary(accountRecord,new AlphanumericType(8));
	 
	/**
	 * Instantiate a new AccountFile.
	 * @param configuration the configuration
	 */
	public AccountFile(@Qualifier("AcctmgrContextConfiguration") Configuration configuration) {
		super(configuration);
		setupRoot(root);
	}
	
	/**
	 * Gets the reference for attribute accountRecord.
	 * @return the accountRecord attribute reference
	 */
	public RangeReference getAccountRecordReference() {
		return accountRecord.getReference();
	}	
				
	/**
	 * Setter for accountRecord .
	 */
   	public void setAccountRecord(RangeReference reference) {
       	accountRecord.getReference().setBytes(reference.getBytes());
   	}
 
	/**
	 * Gets the reference for attribute acctNumber.
	 * @return the acctNumber attribute reference
	 */
	public ElementaryRangeReference getAcctNumberReference() {
		return acctNumber.getReference();
	}

	/**
	 * Getter for acctNumber attribute.
	 * @return acctNumber attribute
	 */
	public String getAcctNumber() {
		return acctNumber.getValue();
	}

	/**
	 * Setter for acctNumber attribute.
	 * @param acctNumber the new value of acctNumber
	 */
	public void setAcctNumber(String acctNumber) {
		this.acctNumber.setValue(acctNumber);
	}
	/**
	 * Gets the reference for attribute acctCustomerId.
	 * @return the acctCustomerId attribute reference
	 */
	public ElementaryRangeReference getAcctCustomerIdReference() {
		return acctCustomerId.getReference();
	}

	/**
	 * Getter for acctCustomerId attribute.
	 * @return acctCustomerId attribute
	 */
	public String getAcctCustomerId() {
		return acctCustomerId.getValue();
	}

	/**
	 * Setter for acctCustomerId attribute.
	 * @param acctCustomerId the new value of acctCustomerId
	 */
	public void setAcctCustomerId(String acctCustomerId) {
		this.acctCustomerId.setValue(acctCustomerId);
	}
	/**
	 * Gets the reference for attribute acctName.
	 * @return the acctName attribute reference
	 */
	public ElementaryRangeReference getAcctNameReference() {
		return acctName.getReference();
	}

	/**
	 * Getter for acctName attribute.
	 * @return acctName attribute
	 */
	public String getAcctName() {
		return acctName.getValue();
	}

	/**
	 * Setter for acctName attribute.
	 * @param acctName the new value of acctName
	 */
	public void setAcctName(String acctName) {
		this.acctName.setValue(acctName);
	}
	/**
	 * Gets the reference for attribute acctType.
	 * @return the acctType attribute reference
	 */
	public ElementaryRangeReference getAcctTypeReference() {
		return acctType.getReference();
	}

	/**
	 * Getter for acctType attribute.
	 * @return acctType attribute
	 */
	public String getAcctType() {
		return acctType.getValue();
	}

	/**
	 * Setter for acctType attribute.
	 * @param acctType the new value of acctType
	 */
	public void setAcctType(String acctType) {
		this.acctType.setValue(acctType);
	}
	/**
	 * Gets the reference for attribute acctBalance.
	 * @return the acctBalance attribute reference
	 */
	public ElementaryRangeReference getAcctBalanceReference() {
		return acctBalance.getReference();
	}

	/**
	 * Getter for acctBalance attribute.
	 * @return acctBalance attribute
	 */
	public long getAcctBalance() {
		return acctBalance.getValue();
	}

	/**
	 * Setter for acctBalance attribute.
	 * @param acctBalance the new value of acctBalance
	 */
	public void setAcctBalance(long acctBalance) {
		this.acctBalance.setValue(acctBalance);
	}
	/**
	 * Gets the reference for attribute acctStatus.
	 * @return the acctStatus attribute reference
	 */
	public ElementaryRangeReference getAcctStatusReference() {
		return acctStatus.getReference();
	}

	/**
	 * Getter for acctStatus attribute.
	 * @return acctStatus attribute
	 */
	public String getAcctStatus() {
		return acctStatus.getValue();
	}

	/**
	 * Setter for acctStatus attribute.
	 * @param acctStatus the new value of acctStatus
	 */
	public void setAcctStatus(String acctStatus) {
		this.acctStatus.setValue(acctStatus);
	}
	/**
	 * Gets the reference for attribute acctOpenDate.
	 * @return the acctOpenDate attribute reference
	 */
	public ElementaryRangeReference getAcctOpenDateReference() {
		return acctOpenDate.getReference();
	}

	/**
	 * Getter for acctOpenDate attribute.
	 * @return acctOpenDate attribute
	 */
	public String getAcctOpenDate() {
		return acctOpenDate.getValue();
	}

	/**
	 * Setter for acctOpenDate attribute.
	 * @param acctOpenDate the new value of acctOpenDate
	 */
	public void setAcctOpenDate(String acctOpenDate) {
		this.acctOpenDate.setValue(acctOpenDate);
	}
}
