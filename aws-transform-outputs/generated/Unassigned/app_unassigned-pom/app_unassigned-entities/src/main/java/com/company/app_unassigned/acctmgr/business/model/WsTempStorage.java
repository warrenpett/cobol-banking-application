package com.company.app_unassigned.acctmgr.business.model;

import com.netfective.bluage.gapwalk.datasimplifier.configuration.Configuration;
import com.netfective.bluage.gapwalk.datasimplifier.data.RecordAdaptable;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Elementary;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Group;
import com.netfective.bluage.gapwalk.datasimplifier.entity.ElementaryRangeReference;
import com.netfective.bluage.gapwalk.datasimplifier.entity.RecordEntity;
import com.netfective.bluage.gapwalk.datasimplifier.metadata.type.AlphanumericType;
/**
 * Data simplifier entity WsTempStorage.
 * 
 * <p>About 'wsCustomerFound' field, <br>
 * </p>
 * 
 * <p>About 'wsAccountFound' field, <br>
 * </p>
 * 
 * <p>About 'wsCommand' field, <br>
 * </p>
 * 
 * @see RecordEntity
 */
public class WsTempStorage extends RecordEntity {

	private final Group root = new Group(getData()); 
	private final Elementary wsCustomerFound = new Elementary(root,new AlphanumericType(1),"N");
	private final Elementary wsAccountFound = new Elementary(root,new AlphanumericType(1),"N");
	private final Elementary wsCommand = new Elementary(root,new AlphanumericType(200));
	
	/**
	 * Instantiate a new WsTempStorage with a default record.
	 * @param configuration the configuration
	 */
	public WsTempStorage(Configuration configuration) {
		super(configuration);
		setupRoot(root);
	}

	/**
	 * Instantiate a new WsTempStorage bound to the provided record.
	 * @param configuration the configuration
	 * @param record the existing record to bind
	 */
	public WsTempStorage(Configuration configuration, RecordAdaptable record) {
		super(configuration);
		setupRoot(root, record);
	}

	/**
	 * Gets the reference for attribute wsCustomerFound.
	 * @return the wsCustomerFound attribute reference
	 */
	public ElementaryRangeReference getWsCustomerFoundReference() {
		return wsCustomerFound.getReference();
	}

	/**
	 * Getter for wsCustomerFound attribute.
	 * @return wsCustomerFound attribute
	 */
	public String getWsCustomerFound() {
		return wsCustomerFound.getValue();
	}

	/**
	 * Setter for wsCustomerFound attribute.
	 * @param wsCustomerFound the new value of wsCustomerFound
	 */
	public void setWsCustomerFound(String wsCustomerFound) {
		this.wsCustomerFound.setValue(wsCustomerFound);
	}
	/**
	 * Gets the reference for attribute wsAccountFound.
	 * @return the wsAccountFound attribute reference
	 */
	public ElementaryRangeReference getWsAccountFoundReference() {
		return wsAccountFound.getReference();
	}

	/**
	 * Getter for wsAccountFound attribute.
	 * @return wsAccountFound attribute
	 */
	public String getWsAccountFound() {
		return wsAccountFound.getValue();
	}

	/**
	 * Setter for wsAccountFound attribute.
	 * @param wsAccountFound the new value of wsAccountFound
	 */
	public void setWsAccountFound(String wsAccountFound) {
		this.wsAccountFound.setValue(wsAccountFound);
	}
	/**
	 * Gets the reference for attribute wsCommand.
	 * @return the wsCommand attribute reference
	 */
	public ElementaryRangeReference getWsCommandReference() {
		return wsCommand.getReference();
	}

	/**
	 * Getter for wsCommand attribute.
	 * @return wsCommand attribute
	 */
	public String getWsCommand() {
		return wsCommand.getValue();
	}

	/**
	 * Setter for wsCommand attribute.
	 * @param wsCommand the new value of wsCommand
	 */
	public void setWsCommand(String wsCommand) {
		this.wsCommand.setValue(wsCommand);
	}
}
