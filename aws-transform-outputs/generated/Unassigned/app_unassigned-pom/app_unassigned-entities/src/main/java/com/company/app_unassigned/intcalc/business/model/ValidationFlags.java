package com.company.app_unassigned.intcalc.business.model;

import com.netfective.bluage.gapwalk.datasimplifier.configuration.Configuration;
import com.netfective.bluage.gapwalk.datasimplifier.data.RecordAdaptable;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Elementary;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Group;
import com.netfective.bluage.gapwalk.datasimplifier.entity.ElementaryRangeReference;
import com.netfective.bluage.gapwalk.datasimplifier.entity.RecordEntity;
import com.netfective.bluage.gapwalk.datasimplifier.metadata.type.AlphanumericType;
/**
 * Data simplifier entity ValidationFlags.
 * 
 * <p>About 'valAccountActive' field, <br>
 * </p>
 * 
 * <p>About 'valBalanceEligible' field, <br>
 * </p>
 * 
 * <p>About 'valAccountType' field, <br>
 * </p>
 * 
 * @see RecordEntity
 */
public class ValidationFlags extends RecordEntity {

	private final Group root = new Group(getData()); 
	private final Elementary valAccountActive = new Elementary(root,new AlphanumericType(1),"N");
	private final Elementary valBalanceEligible = new Elementary(root,new AlphanumericType(1),"N");
	private final Elementary valAccountType = new Elementary(root,new AlphanumericType(1),"N");
	
	/**
	 * Instantiate a new ValidationFlags with a default record.
	 * @param configuration the configuration
	 */
	public ValidationFlags(Configuration configuration) {
		super(configuration);
		setupRoot(root);
	}

	/**
	 * Instantiate a new ValidationFlags bound to the provided record.
	 * @param configuration the configuration
	 * @param record the existing record to bind
	 */
	public ValidationFlags(Configuration configuration, RecordAdaptable record) {
		super(configuration);
		setupRoot(root, record);
	}

	/**
	 * Gets the reference for attribute valAccountActive.
	 * @return the valAccountActive attribute reference
	 */
	public ElementaryRangeReference getValAccountActiveReference() {
		return valAccountActive.getReference();
	}

	/**
	 * Getter for valAccountActive attribute.
	 * @return valAccountActive attribute
	 */
	public String getValAccountActive() {
		return valAccountActive.getValue();
	}

	/**
	 * Setter for valAccountActive attribute.
	 * @param valAccountActive the new value of valAccountActive
	 */
	public void setValAccountActive(String valAccountActive) {
		this.valAccountActive.setValue(valAccountActive);
	}
	/**
	 * Gets the reference for attribute valBalanceEligible.
	 * @return the valBalanceEligible attribute reference
	 */
	public ElementaryRangeReference getValBalanceEligibleReference() {
		return valBalanceEligible.getReference();
	}

	/**
	 * Getter for valBalanceEligible attribute.
	 * @return valBalanceEligible attribute
	 */
	public String getValBalanceEligible() {
		return valBalanceEligible.getValue();
	}

	/**
	 * Setter for valBalanceEligible attribute.
	 * @param valBalanceEligible the new value of valBalanceEligible
	 */
	public void setValBalanceEligible(String valBalanceEligible) {
		this.valBalanceEligible.setValue(valBalanceEligible);
	}
	/**
	 * Gets the reference for attribute valAccountType.
	 * @return the valAccountType attribute reference
	 */
	public ElementaryRangeReference getValAccountTypeReference() {
		return valAccountType.getReference();
	}

	/**
	 * Getter for valAccountType attribute.
	 * @return valAccountType attribute
	 */
	public String getValAccountType() {
		return valAccountType.getValue();
	}

	/**
	 * Setter for valAccountType attribute.
	 * @param valAccountType the new value of valAccountType
	 */
	public void setValAccountType(String valAccountType) {
		this.valAccountType.setValue(valAccountType);
	}
}
