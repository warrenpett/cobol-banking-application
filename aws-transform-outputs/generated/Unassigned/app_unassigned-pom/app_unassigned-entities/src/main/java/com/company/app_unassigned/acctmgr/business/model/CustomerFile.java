package com.company.app_unassigned.acctmgr.business.model;

import com.netfective.bluage.gapwalk.datasimplifier.configuration.Configuration;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Elementary;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Group;
import com.netfective.bluage.gapwalk.datasimplifier.entity.ElementaryRangeReference;
import com.netfective.bluage.gapwalk.datasimplifier.entity.RangeReference;
import com.netfective.bluage.gapwalk.datasimplifier.entity.RecordEntity;
import com.netfective.bluage.gapwalk.datasimplifier.metadata.type.AlphanumericType;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.context.annotation.Lazy;
import org.springframework.context.annotation.Scope;
import org.springframework.stereotype.Component;

/**
 * Data simplifier file CustomerFile.
<pre>
 * 
 * Legacy Documentation:<br>
 *   ACCOUNT MANAGEMENT PROGRAM<br>
 *   This program handles customer account creation, updates, and del<br>
 *   It demonstrates various COBOL constructs and business logic patt<br>
</pre>
 * 
 * <p>About 'customerRecord' field, <br>uml entity: com.company.app_unassigned.acctmgr.business.model.CustomerRecord
 * <br></p>
 * 
 */
@Component("com.company.app_unassigned.acctmgr.business.model.CustomerFile")
@Lazy
@Scope("prototype")
public class CustomerFile extends RecordEntity {

	private final Group root = new Group(getData());
	private final Group customerRecord = new Group(root);
	private final Elementary custId = new Elementary(customerRecord,new AlphanumericType(10));
	private final Elementary custName = new Elementary(customerRecord,new AlphanumericType(50));
	private final Elementary custAddress = new Elementary(customerRecord,new AlphanumericType(100));
	private final Elementary custPhone = new Elementary(customerRecord,new AlphanumericType(15));
	private final Elementary custStatus = new Elementary(customerRecord,new AlphanumericType(1));
	 
	/**
	 * Instantiate a new CustomerFile.
	 * @param configuration the configuration
	 */
	public CustomerFile(@Qualifier("AcctmgrContextConfiguration") Configuration configuration) {
		super(configuration);
		setupRoot(root);
	}
	
	/**
	 * Gets the reference for attribute customerRecord.
	 * @return the customerRecord attribute reference
	 */
	public RangeReference getCustomerRecordReference() {
		return customerRecord.getReference();
	}	
				
	/**
	 * Setter for customerRecord .
	 */
   	public void setCustomerRecord(RangeReference reference) {
       	customerRecord.getReference().setBytes(reference.getBytes());
   	}
 
	/**
	 * Gets the reference for attribute custId.
	 * @return the custId attribute reference
	 */
	public ElementaryRangeReference getCustIdReference() {
		return custId.getReference();
	}

	/**
	 * Getter for custId attribute.
	 * @return custId attribute
	 */
	public String getCustId() {
		return custId.getValue();
	}

	/**
	 * Setter for custId attribute.
	 * @param custId the new value of custId
	 */
	public void setCustId(String custId) {
		this.custId.setValue(custId);
	}
	/**
	 * Gets the reference for attribute custName.
	 * @return the custName attribute reference
	 */
	public ElementaryRangeReference getCustNameReference() {
		return custName.getReference();
	}

	/**
	 * Getter for custName attribute.
	 * @return custName attribute
	 */
	public String getCustName() {
		return custName.getValue();
	}

	/**
	 * Setter for custName attribute.
	 * @param custName the new value of custName
	 */
	public void setCustName(String custName) {
		this.custName.setValue(custName);
	}
	/**
	 * Gets the reference for attribute custAddress.
	 * @return the custAddress attribute reference
	 */
	public ElementaryRangeReference getCustAddressReference() {
		return custAddress.getReference();
	}

	/**
	 * Getter for custAddress attribute.
	 * @return custAddress attribute
	 */
	public String getCustAddress() {
		return custAddress.getValue();
	}

	/**
	 * Setter for custAddress attribute.
	 * @param custAddress the new value of custAddress
	 */
	public void setCustAddress(String custAddress) {
		this.custAddress.setValue(custAddress);
	}
	/**
	 * Gets the reference for attribute custPhone.
	 * @return the custPhone attribute reference
	 */
	public ElementaryRangeReference getCustPhoneReference() {
		return custPhone.getReference();
	}

	/**
	 * Getter for custPhone attribute.
	 * @return custPhone attribute
	 */
	public String getCustPhone() {
		return custPhone.getValue();
	}

	/**
	 * Setter for custPhone attribute.
	 * @param custPhone the new value of custPhone
	 */
	public void setCustPhone(String custPhone) {
		this.custPhone.setValue(custPhone);
	}
	/**
	 * Gets the reference for attribute custStatus.
	 * @return the custStatus attribute reference
	 */
	public ElementaryRangeReference getCustStatusReference() {
		return custStatus.getReference();
	}

	/**
	 * Getter for custStatus attribute.
	 * @return custStatus attribute
	 */
	public String getCustStatus() {
		return custStatus.getValue();
	}

	/**
	 * Setter for custStatus attribute.
	 * @param custStatus the new value of custStatus
	 */
	public void setCustStatus(String custStatus) {
		this.custStatus.setValue(custStatus);
	}
}
