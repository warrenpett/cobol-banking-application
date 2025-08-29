package com.company.app_unassigned.intcalc.business.model;

import com.netfective.bluage.gapwalk.datasimplifier.configuration.Configuration;
import com.netfective.bluage.gapwalk.datasimplifier.data.RecordAdaptable;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Elementary;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Group;
import com.netfective.bluage.gapwalk.datasimplifier.entity.ElementaryRangeReference;
import com.netfective.bluage.gapwalk.datasimplifier.entity.RecordEntity;
import com.netfective.bluage.gapwalk.datasimplifier.metadata.type.ZonedType;
import java.math.BigDecimal;
/**
 * Data simplifier entity ConvertedBalance.
 * 
 * <p>About 'convertedBalance' field, <br>
 * </p>
 * 
 * @see RecordEntity
 */
public class ConvertedBalance extends RecordEntity {

	private final Group root = new Group(getData()); 
	private final Elementary convertedBalance = new Elementary(root,new ZonedType(12, 2, false));
	
	/**
	 * Instantiate a new ConvertedBalance with a default record.
	 * @param configuration the configuration
	 */
	public ConvertedBalance(Configuration configuration) {
		super(configuration);
		setupRoot(root);
	}

	/**
	 * Instantiate a new ConvertedBalance bound to the provided record.
	 * @param configuration the configuration
	 * @param record the existing record to bind
	 */
	public ConvertedBalance(Configuration configuration, RecordAdaptable record) {
		super(configuration);
		setupRoot(root, record);
	}

	/**
	 * Gets the reference for attribute convertedBalance.
	 * @return the convertedBalance attribute reference
	 */
	public ElementaryRangeReference getConvertedBalanceReference() {
		return convertedBalance.getReference();
	}

	/**
	 * Getter for convertedBalance attribute.
	 * @return convertedBalance attribute
	 */
	public BigDecimal getConvertedBalance() {
		return convertedBalance.getValue();
	}

	/**
	 * Setter for convertedBalance attribute.
	 * @param convertedBalance the new value of convertedBalance
	 */
	public void setConvertedBalance(BigDecimal convertedBalance) {
		this.convertedBalance.setValue(convertedBalance);
	}
}
