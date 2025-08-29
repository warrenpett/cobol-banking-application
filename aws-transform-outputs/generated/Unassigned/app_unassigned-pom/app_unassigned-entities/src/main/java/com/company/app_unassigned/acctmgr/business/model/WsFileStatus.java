package com.company.app_unassigned.acctmgr.business.model;

import com.netfective.bluage.gapwalk.datasimplifier.configuration.Configuration;
import com.netfective.bluage.gapwalk.datasimplifier.data.RecordAdaptable;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Elementary;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Group;
import com.netfective.bluage.gapwalk.datasimplifier.entity.ElementaryRangeReference;
import com.netfective.bluage.gapwalk.datasimplifier.entity.RecordEntity;
import com.netfective.bluage.gapwalk.datasimplifier.metadata.type.AlphanumericType;
/**
 * Data simplifier entity WsFileStatus.
 * 
 * <p>About 'customerStatus' field, <br>
 * </p>
 * 
 * <p>About 'accountStatus' field, <br>
 * </p>
 * 
 * @see RecordEntity
 */
public class WsFileStatus extends RecordEntity {

	private final Group root = new Group(getData()); 
	private final Elementary customerStatus = new Elementary(root,new AlphanumericType(2));
	private final Elementary accountStatus = new Elementary(root,new AlphanumericType(2));
	
	/**
	 * Instantiate a new WsFileStatus with a default record.
	 * @param configuration the configuration
	 */
	public WsFileStatus(Configuration configuration) {
		super(configuration);
		setupRoot(root);
	}

	/**
	 * Instantiate a new WsFileStatus bound to the provided record.
	 * @param configuration the configuration
	 * @param record the existing record to bind
	 */
	public WsFileStatus(Configuration configuration, RecordAdaptable record) {
		super(configuration);
		setupRoot(root, record);
	}

	/**
	 * Gets the reference for attribute customerStatus.
	 * @return the customerStatus attribute reference
	 */
	public ElementaryRangeReference getCustomerStatusReference() {
		return customerStatus.getReference();
	}

	/**
	 * Getter for customerStatus attribute.
	 * @return customerStatus attribute
	 */
	public String getCustomerStatus() {
		return customerStatus.getValue();
	}

	/**
	 * Setter for customerStatus attribute.
	 * @param customerStatus the new value of customerStatus
	 */
	public void setCustomerStatus(String customerStatus) {
		this.customerStatus.setValue(customerStatus);
	}
	/**
	 * Gets the reference for attribute accountStatus.
	 * @return the accountStatus attribute reference
	 */
	public ElementaryRangeReference getAccountStatusReference() {
		return accountStatus.getReference();
	}

	/**
	 * Getter for accountStatus attribute.
	 * @return accountStatus attribute
	 */
	public String getAccountStatus() {
		return accountStatus.getValue();
	}

	/**
	 * Setter for accountStatus attribute.
	 * @param accountStatus the new value of accountStatus
	 */
	public void setAccountStatus(String accountStatus) {
		this.accountStatus.setValue(accountStatus);
	}
}
