package com.company.app_unassigned.acctmgr.business.model;

import com.netfective.bluage.gapwalk.datasimplifier.configuration.Configuration;
import com.netfective.bluage.gapwalk.datasimplifier.data.RecordAdaptable;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Elementary;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Group;
import com.netfective.bluage.gapwalk.datasimplifier.entity.ElementaryRangeReference;
import com.netfective.bluage.gapwalk.datasimplifier.entity.RecordEntity;
import com.netfective.bluage.gapwalk.datasimplifier.metadata.type.AlphanumericType;
import com.netfective.bluage.gapwalk.datasimplifier.metadata.type.ZonedType;
/**
 * Data simplifier entity WsVariables.
 * 
 * <p>About 'wsReturnCode' field, <br>
 * </p>
 * 
 * <p>About 'wsTotalAccounts' field, <br>
 * </p>
 * 
 * <p>About 'wsCurrentDate' field, <br>
 * </p>
 * 
 * @see RecordEntity
 */
public class WsVariables extends RecordEntity {

	private final Group root = new Group(getData()); 
	private final Elementary wsReturnCode = new Elementary(root,new ZonedType(4, 0, false),Short.valueOf("0"));
	private final Elementary wsTotalAccounts = new Elementary(root,new ZonedType(5, 0, false),Integer.valueOf("0"));
	private final Elementary wsCurrentDate = new Elementary(root,new AlphanumericType(8));
	
	/**
	 * Instantiate a new WsVariables with a default record.
	 * @param configuration the configuration
	 */
	public WsVariables(Configuration configuration) {
		super(configuration);
		setupRoot(root);
	}

	/**
	 * Instantiate a new WsVariables bound to the provided record.
	 * @param configuration the configuration
	 * @param record the existing record to bind
	 */
	public WsVariables(Configuration configuration, RecordAdaptable record) {
		super(configuration);
		setupRoot(root, record);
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
}
