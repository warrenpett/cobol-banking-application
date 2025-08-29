package com.company.app_unassigned.intcalc.business.model;

import com.netfective.bluage.gapwalk.datasimplifier.configuration.Configuration;
import com.netfective.bluage.gapwalk.datasimplifier.data.RecordAdaptable;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Elementary;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Group;
import com.netfective.bluage.gapwalk.datasimplifier.entity.ElementaryRangeReference;
import com.netfective.bluage.gapwalk.datasimplifier.entity.RangeReference;
import com.netfective.bluage.gapwalk.datasimplifier.entity.RecordEntity;
import com.netfective.bluage.gapwalk.datasimplifier.metadata.type.AlphanumericType;
import com.netfective.bluage.gapwalk.datasimplifier.metadata.type.ZonedType;
/**
 * Data simplifier entity TemporaryStorage.
 * 
 * <p>About 'tempAccountRecord' field, <br>uml entity: com.company.app_unassigned.intcalc.business.model.TempAccountRecord
 * <br></p>
 * 
 * @see RecordEntity
 */
public class TemporaryStorage extends RecordEntity {

	private final Group root = new Group(getData()); 
	private final Group tempAccountRecord = new Group(root);
	private final Elementary tempAcctNumber = new Elementary(tempAccountRecord,new AlphanumericType(16));
	private final Elementary tempAcctCustomerId = new Elementary(tempAccountRecord,new AlphanumericType(10));
	private final Elementary tempAcctName = new Elementary(tempAccountRecord,new AlphanumericType(40));
	private final Elementary tempAcctType = new Elementary(tempAccountRecord,new AlphanumericType(2));
	private final Elementary tempAcctCurrentBalance = new Elementary(tempAccountRecord,new ZonedType(14, 0, false));
	private final Elementary tempAcctStatus = new Elementary(tempAccountRecord,new AlphanumericType(1));
	private final Elementary tempAcctOpenDate = new Elementary(tempAccountRecord,new AlphanumericType(8));
	
	/**
	 * Instantiate a new TemporaryStorage with a default record.
	 * @param configuration the configuration
	 */
	public TemporaryStorage(Configuration configuration) {
		super(configuration);
		setupRoot(root);
	}

	/**
	 * Instantiate a new TemporaryStorage bound to the provided record.
	 * @param configuration the configuration
	 * @param record the existing record to bind
	 */
	public TemporaryStorage(Configuration configuration, RecordAdaptable record) {
		super(configuration);
		setupRoot(root, record);
	}

	
	/**
	 * Gets the reference for attribute tempAccountRecord.
	 * @return the tempAccountRecord attribute reference
	 */
	public RangeReference getTempAccountRecordReference() {
		return tempAccountRecord.getReference();
	}	
				
	/**
	 * Setter for tempAccountRecord .
	 */
   	public void setTempAccountRecord(RangeReference reference) {
       	tempAccountRecord.getReference().setBytes(reference.getBytes());
   	}
 
	/**
	 * Gets the reference for attribute tempAcctNumber.
	 * @return the tempAcctNumber attribute reference
	 */
	public ElementaryRangeReference getTempAcctNumberReference() {
		return tempAcctNumber.getReference();
	}

	/**
	 * Getter for tempAcctNumber attribute.
	 * @return tempAcctNumber attribute
	 */
	public String getTempAcctNumber() {
		return tempAcctNumber.getValue();
	}

	/**
	 * Setter for tempAcctNumber attribute.
	 * @param tempAcctNumber the new value of tempAcctNumber
	 */
	public void setTempAcctNumber(String tempAcctNumber) {
		this.tempAcctNumber.setValue(tempAcctNumber);
	}
	/**
	 * Gets the reference for attribute tempAcctCustomerId.
	 * @return the tempAcctCustomerId attribute reference
	 */
	public ElementaryRangeReference getTempAcctCustomerIdReference() {
		return tempAcctCustomerId.getReference();
	}

	/**
	 * Getter for tempAcctCustomerId attribute.
	 * @return tempAcctCustomerId attribute
	 */
	public String getTempAcctCustomerId() {
		return tempAcctCustomerId.getValue();
	}

	/**
	 * Setter for tempAcctCustomerId attribute.
	 * @param tempAcctCustomerId the new value of tempAcctCustomerId
	 */
	public void setTempAcctCustomerId(String tempAcctCustomerId) {
		this.tempAcctCustomerId.setValue(tempAcctCustomerId);
	}
	/**
	 * Gets the reference for attribute tempAcctName.
	 * @return the tempAcctName attribute reference
	 */
	public ElementaryRangeReference getTempAcctNameReference() {
		return tempAcctName.getReference();
	}

	/**
	 * Getter for tempAcctName attribute.
	 * @return tempAcctName attribute
	 */
	public String getTempAcctName() {
		return tempAcctName.getValue();
	}

	/**
	 * Setter for tempAcctName attribute.
	 * @param tempAcctName the new value of tempAcctName
	 */
	public void setTempAcctName(String tempAcctName) {
		this.tempAcctName.setValue(tempAcctName);
	}
	/**
	 * Gets the reference for attribute tempAcctType.
	 * @return the tempAcctType attribute reference
	 */
	public ElementaryRangeReference getTempAcctTypeReference() {
		return tempAcctType.getReference();
	}

	/**
	 * Getter for tempAcctType attribute.
	 * @return tempAcctType attribute
	 */
	public String getTempAcctType() {
		return tempAcctType.getValue();
	}

	/**
	 * Setter for tempAcctType attribute.
	 * @param tempAcctType the new value of tempAcctType
	 */
	public void setTempAcctType(String tempAcctType) {
		this.tempAcctType.setValue(tempAcctType);
	}
	/**
	 * Gets the reference for attribute tempAcctCurrentBalance.
	 * @return the tempAcctCurrentBalance attribute reference
	 */
	public ElementaryRangeReference getTempAcctCurrentBalanceReference() {
		return tempAcctCurrentBalance.getReference();
	}

	/**
	 * Getter for tempAcctCurrentBalance attribute.
	 * @return tempAcctCurrentBalance attribute
	 */
	public long getTempAcctCurrentBalance() {
		return tempAcctCurrentBalance.getValue();
	}

	/**
	 * Setter for tempAcctCurrentBalance attribute.
	 * @param tempAcctCurrentBalance the new value of tempAcctCurrentBalance
	 */
	public void setTempAcctCurrentBalance(long tempAcctCurrentBalance) {
		this.tempAcctCurrentBalance.setValue(tempAcctCurrentBalance);
	}
	/**
	 * Gets the reference for attribute tempAcctStatus.
	 * @return the tempAcctStatus attribute reference
	 */
	public ElementaryRangeReference getTempAcctStatusReference() {
		return tempAcctStatus.getReference();
	}

	/**
	 * Getter for tempAcctStatus attribute.
	 * @return tempAcctStatus attribute
	 */
	public String getTempAcctStatus() {
		return tempAcctStatus.getValue();
	}

	/**
	 * Setter for tempAcctStatus attribute.
	 * @param tempAcctStatus the new value of tempAcctStatus
	 */
	public void setTempAcctStatus(String tempAcctStatus) {
		this.tempAcctStatus.setValue(tempAcctStatus);
	}
	/**
	 * Gets the reference for attribute tempAcctOpenDate.
	 * @return the tempAcctOpenDate attribute reference
	 */
	public ElementaryRangeReference getTempAcctOpenDateReference() {
		return tempAcctOpenDate.getReference();
	}

	/**
	 * Getter for tempAcctOpenDate attribute.
	 * @return tempAcctOpenDate attribute
	 */
	public String getTempAcctOpenDate() {
		return tempAcctOpenDate.getValue();
	}

	/**
	 * Setter for tempAcctOpenDate attribute.
	 * @param tempAcctOpenDate the new value of tempAcctOpenDate
	 */
	public void setTempAcctOpenDate(String tempAcctOpenDate) {
		this.tempAcctOpenDate.setValue(tempAcctOpenDate);
	}
}
