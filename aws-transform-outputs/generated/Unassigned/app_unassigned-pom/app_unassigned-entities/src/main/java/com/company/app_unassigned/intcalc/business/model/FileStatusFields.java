package com.company.app_unassigned.intcalc.business.model;

import com.netfective.bluage.gapwalk.datasimplifier.configuration.Configuration;
import com.netfective.bluage.gapwalk.datasimplifier.data.RecordAdaptable;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Elementary;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Group;
import com.netfective.bluage.gapwalk.datasimplifier.entity.ElementaryRangeReference;
import com.netfective.bluage.gapwalk.datasimplifier.entity.RecordEntity;
import com.netfective.bluage.gapwalk.datasimplifier.metadata.type.AlphanumericType;
/**
 * Data simplifier entity FileStatusFields.
 * 
 * <p>About 'accountStatus' field, <br>
 * </p>
 * 
 * @see RecordEntity
 */
public class FileStatusFields extends RecordEntity {

	private final Group root = new Group(getData()); 
	private final Elementary accountStatus = new Elementary(root,new AlphanumericType(2));
	
	/**
	 * Instantiate a new FileStatusFields with a default record.
	 * @param configuration the configuration
	 */
	public FileStatusFields(Configuration configuration) {
		super(configuration);
		setupRoot(root);
	}

	/**
	 * Instantiate a new FileStatusFields bound to the provided record.
	 * @param configuration the configuration
	 * @param record the existing record to bind
	 */
	public FileStatusFields(Configuration configuration, RecordAdaptable record) {
		super(configuration);
		setupRoot(root, record);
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
