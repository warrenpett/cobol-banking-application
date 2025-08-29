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
 * Data simplifier entity CalculationParameters.
 * 
 * <p>About 'cpInterestRate' field, <br>
 * </p>
 * 
 * <p>About 'cpInterestAmount' field, <br>
 * </p>
 * 
 * <p>About 'cpDaysSinceLastInt' field, <br>
 * </p>
 * 
 * <p>About 'cpDaysInYear' field, <br>
 * </p>
 * 
 * <p>About 'cpMinimumInterest' field, <br>
 * </p>
 * 
 * @see RecordEntity
 */
public class CalculationParameters extends RecordEntity {

	private final Group root = new Group(getData()); 
	private final Elementary cpInterestRate = new Elementary(root,new ZonedType(3, 4, false),new BigDecimal("0.05"));
	private final Elementary cpInterestAmount = new Elementary(root,new ZonedType(12, 2, false));
	private final Elementary cpDaysSinceLastInt = new Elementary(root,new ZonedType(3, 0, false),Short.valueOf("30"));
	private final Elementary cpDaysInYear = new Elementary(root,new ZonedType(3, 0, false),Short.valueOf("365"));
	private final Elementary cpMinimumInterest = new Elementary(root,new ZonedType(5, 2, false),new BigDecimal("0.01"));
	
	/**
	 * Instantiate a new CalculationParameters with a default record.
	 * @param configuration the configuration
	 */
	public CalculationParameters(Configuration configuration) {
		super(configuration);
		setupRoot(root);
	}

	/**
	 * Instantiate a new CalculationParameters bound to the provided record.
	 * @param configuration the configuration
	 * @param record the existing record to bind
	 */
	public CalculationParameters(Configuration configuration, RecordAdaptable record) {
		super(configuration);
		setupRoot(root, record);
	}

	/**
	 * Gets the reference for attribute cpInterestRate.
	 * @return the cpInterestRate attribute reference
	 */
	public ElementaryRangeReference getCpInterestRateReference() {
		return cpInterestRate.getReference();
	}

	/**
	 * Getter for cpInterestRate attribute.
	 * @return cpInterestRate attribute
	 */
	public BigDecimal getCpInterestRate() {
		return cpInterestRate.getValue();
	}

	/**
	 * Setter for cpInterestRate attribute.
	 * @param cpInterestRate the new value of cpInterestRate
	 */
	public void setCpInterestRate(BigDecimal cpInterestRate) {
		this.cpInterestRate.setValue(cpInterestRate);
	}
	/**
	 * Gets the reference for attribute cpInterestAmount.
	 * @return the cpInterestAmount attribute reference
	 */
	public ElementaryRangeReference getCpInterestAmountReference() {
		return cpInterestAmount.getReference();
	}

	/**
	 * Getter for cpInterestAmount attribute.
	 * @return cpInterestAmount attribute
	 */
	public BigDecimal getCpInterestAmount() {
		return cpInterestAmount.getValue();
	}

	/**
	 * Setter for cpInterestAmount attribute.
	 * @param cpInterestAmount the new value of cpInterestAmount
	 */
	public void setCpInterestAmount(BigDecimal cpInterestAmount) {
		this.cpInterestAmount.setValue(cpInterestAmount);
	}
	/**
	 * Gets the reference for attribute cpDaysSinceLastInt.
	 * @return the cpDaysSinceLastInt attribute reference
	 */
	public ElementaryRangeReference getCpDaysSinceLastIntReference() {
		return cpDaysSinceLastInt.getReference();
	}

	/**
	 * Getter for cpDaysSinceLastInt attribute.
	 * @return cpDaysSinceLastInt attribute
	 */
	public int getCpDaysSinceLastInt() {
		return cpDaysSinceLastInt.getValue();
	}

	/**
	 * Setter for cpDaysSinceLastInt attribute.
	 * @param cpDaysSinceLastInt the new value of cpDaysSinceLastInt
	 */
	public void setCpDaysSinceLastInt(int cpDaysSinceLastInt) {
		this.cpDaysSinceLastInt.setValue(cpDaysSinceLastInt);
	}
	/**
	 * Gets the reference for attribute cpDaysInYear.
	 * @return the cpDaysInYear attribute reference
	 */
	public ElementaryRangeReference getCpDaysInYearReference() {
		return cpDaysInYear.getReference();
	}

	/**
	 * Getter for cpDaysInYear attribute.
	 * @return cpDaysInYear attribute
	 */
	public int getCpDaysInYear() {
		return cpDaysInYear.getValue();
	}

	/**
	 * Setter for cpDaysInYear attribute.
	 * @param cpDaysInYear the new value of cpDaysInYear
	 */
	public void setCpDaysInYear(int cpDaysInYear) {
		this.cpDaysInYear.setValue(cpDaysInYear);
	}
	/**
	 * Gets the reference for attribute cpMinimumInterest.
	 * @return the cpMinimumInterest attribute reference
	 */
	public ElementaryRangeReference getCpMinimumInterestReference() {
		return cpMinimumInterest.getReference();
	}

	/**
	 * Getter for cpMinimumInterest attribute.
	 * @return cpMinimumInterest attribute
	 */
	public BigDecimal getCpMinimumInterest() {
		return cpMinimumInterest.getValue();
	}

	/**
	 * Setter for cpMinimumInterest attribute.
	 * @param cpMinimumInterest the new value of cpMinimumInterest
	 */
	public void setCpMinimumInterest(BigDecimal cpMinimumInterest) {
		this.cpMinimumInterest.setValue(cpMinimumInterest);
	}
}
