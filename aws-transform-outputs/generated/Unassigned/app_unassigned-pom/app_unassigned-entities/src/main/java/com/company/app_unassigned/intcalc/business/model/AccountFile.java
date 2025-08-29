package com.company.app_unassigned.intcalc.business.model;

import com.netfective.bluage.gapwalk.datasimplifier.configuration.Configuration;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Elementary;
import com.netfective.bluage.gapwalk.datasimplifier.data.structure.Group;
import com.netfective.bluage.gapwalk.datasimplifier.entity.ElementaryRangeReference;
import com.netfective.bluage.gapwalk.datasimplifier.entity.RecordEntity;
import com.netfective.bluage.gapwalk.datasimplifier.metadata.type.AlphanumericType;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.context.annotation.Lazy;
import org.springframework.context.annotation.Scope;
import org.springframework.stereotype.Component;

/**
 * Data simplifier file AccountFile.
 * 
 * <p>About 'fileAccountRecord' field, <br>uml entity: com.company.app_unassigned.intcalc.business.model.FileAccountRecord
 * <br></p>
 * 
 */
@Component("com.company.app_unassigned.intcalc.business.model.AccountFile")
@Lazy
@Scope("prototype")
public class AccountFile extends RecordEntity {

	private final Group root = new Group(getData());
	private final Elementary fileAccountRecord = new Elementary(root,new AlphanumericType(91));
	 
	/**
	 * Instantiate a new AccountFile.
	 * @param configuration the configuration
	 */
	public AccountFile(@Qualifier("IntcalcContextConfiguration") Configuration configuration) {
		super(configuration);
		setupRoot(root);
	}
 
	/**
	 * Gets the reference for attribute fileAccountRecord.
	 * @return the fileAccountRecord attribute reference
	 */
	public ElementaryRangeReference getFileAccountRecordReference() {
		return fileAccountRecord.getReference();
	}

	/**
	 * Getter for fileAccountRecord attribute.
	 * @return fileAccountRecord attribute
	 */
	public String getFileAccountRecord() {
		return fileAccountRecord.getValue();
	}

	/**
	 * Setter for fileAccountRecord attribute.
	 * @param fileAccountRecord the new value of fileAccountRecord
	 */
	public void setFileAccountRecord(String fileAccountRecord) {
		this.fileAccountRecord.setValue(fileAccountRecord);
	}
}
