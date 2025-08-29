package com.company.app_unassigned.intcalc.business.context;
import com.company.app_unassigned.intcalc.business.model.AccountFile;
import com.company.app_unassigned.intcalc.business.model.CalculationParameters;
import com.company.app_unassigned.intcalc.business.model.ConvertedBalance;
import com.company.app_unassigned.intcalc.business.model.FileStatusFields;
import com.company.app_unassigned.intcalc.business.model.TemporaryStorage;
import com.company.app_unassigned.intcalc.business.model.ValidationFlags;
import com.company.app_unassigned.intcalc.business.model.WorkingVariables;
import com.netfective.bluage.gapwalk.datasimplifier.configuration.Configuration;
import com.netfective.bluage.gapwalk.datasimplifier.entity.RangeReference;
import com.netfective.bluage.gapwalk.datasimplifier.entity.RecordEntity;
import com.netfective.bluage.gapwalk.io.metadata.builder.SequentialFileDescriptionBuilder;
import com.netfective.bluage.gapwalk.rt.io.AccessMode;
import com.netfective.bluage.gapwalk.rt.io.SequentialFile;
import com.netfective.bluage.gapwalk.rt.jics.context.JicsRuntimeContext;
import com.netfective.bluage.gapwalk.rt.shared.ExecutionContext;
import java.util.Arrays;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.context.annotation.Import;
import org.springframework.context.annotation.Lazy;
import org.springframework.context.annotation.Scope;
import org.springframework.stereotype.Component;

/**
 * Data simplifier context IntcalcContext.
 * 
 * <p>About 'onCode' field, <br>
 * </p>
 * 
 * <p>About 'onChar' field, <br>
 * </p>
 * 
 * <p>About 'accountFile' file, <br>uml entity: com.company.app_unassigned.intcalc.business.model.AccountFile
 * <br></p>
 * 
 * <p>About 'fileStatusFields' field, <br>uml entity: com.company.app_unassigned.intcalc.business.model.FileStatusFields
 * <br></p>
 * 
 * <p>About 'workingVariables' field, <br>uml entity: com.company.app_unassigned.intcalc.business.model.WorkingVariables
 * <br></p>
 * 
 * <p>About 'calculationParameters' field, <br>uml entity: com.company.app_unassigned.intcalc.business.model.CalculationParameters
 * <br></p>
 * 
 * <p>About 'convertedBalance' field, <br>uml entity: com.company.app_unassigned.intcalc.business.model.ConvertedBalance
 * <br></p>
 * 
 * <p>About 'temporaryStorage' field, <br>uml entity: com.company.app_unassigned.intcalc.business.model.TemporaryStorage
 * <br></p>
 * 
 * <p>About 'validationFlags' field, <br>uml entity: com.company.app_unassigned.intcalc.business.model.ValidationFlags
 * <br></p>
 * 
 */
@Component("com.company.app_unassigned.intcalc.business.context.IntcalcContext")
@Import({
	com.company.app_unassigned.intcalc.business.model.AccountFile.class
})
@Lazy
@Scope("prototype")
public class IntcalcContext extends JicsRuntimeContext {

	@Autowired
	private AccountFile accountFile;

	private SequentialFile accountFileFile;	
	
	private FileStatusFields fileStatusFields;
	private WorkingVariables workingVariables;
	private CalculationParameters calculationParameters;
	private ConvertedBalance convertedBalance;
	private TemporaryStorage temporaryStorage;
	private ValidationFlags validationFlags;

	private List<RecordEntity> recordEntities;

	/**
	 * Default constructor.
	 * @param configuration the datasimplifier configuration
	 */
	public IntcalcContext (@Qualifier("IntcalcContextConfiguration") Configuration configuration) {
		super(configuration);
		initWorking(configuration);
		
		initRecordEntities();
	}
	
	

	/**
	 * Getter for the file accountFile.
	 * @return the accountFile
	 */
	public AccountFile getAccountFile() {
		return this.accountFile;
	}
	
	/**
	 * Getter for the file handler accountFileFile.
	 * @param executionContext the execution context
	 * @return the accountFileFile
	 */
	public SequentialFile getAccountFileHandler(ExecutionContext executionContext) {
		
		if(this.accountFileFile == null){
			this.accountFileFile = executionContext.getFileProvider().getFile(
				"../../data/ACCOUNT.DAT",
				new SequentialFileDescriptionBuilder()
					.fileStatus(this.getFileStatusFields().getAccountStatusReference())
					.accessMode(AccessMode.SEQUENTIAL)
					.lineSequential()
					.build(),
				getConfiguration(), accountFile);
		}
		return this.accountFileFile;	
	}

	/**
	 * Getter for fileStatusFields.
	 * @return the fileStatusFields
	 */
	public FileStatusFields getFileStatusFields() {
		return this.fileStatusFields;
	}

	/**
	 * Setter for fileStatusFields.
	 * @param reference the new value for fileStatusFields
	 */
	public void setFileStatusFields(RangeReference reference) {
		this.fileStatusFields.setBytes(reference.getBytes());
	}

	/**
	 * Getter for workingVariables.
	 * @return the workingVariables
	 */
	public WorkingVariables getWorkingVariables() {
		return this.workingVariables;
	}

	/**
	 * Setter for workingVariables.
	 * @param reference the new value for workingVariables
	 */
	public void setWorkingVariables(RangeReference reference) {
		this.workingVariables.setBytes(reference.getBytes());
	}

	/**
	 * Getter for calculationParameters.
	 * @return the calculationParameters
	 */
	public CalculationParameters getCalculationParameters() {
		return this.calculationParameters;
	}

	/**
	 * Setter for calculationParameters.
	 * @param reference the new value for calculationParameters
	 */
	public void setCalculationParameters(RangeReference reference) {
		this.calculationParameters.setBytes(reference.getBytes());
	}

	/**
	 * Getter for convertedBalance.
	 * @return the convertedBalance
	 */
	public ConvertedBalance getConvertedBalance() {
		return this.convertedBalance;
	}

	/**
	 * Setter for convertedBalance.
	 * @param reference the new value for convertedBalance
	 */
	public void setConvertedBalance(RangeReference reference) {
		this.convertedBalance.setBytes(reference.getBytes());
	}

	/**
	 * Getter for temporaryStorage.
	 * @return the temporaryStorage
	 */
	public TemporaryStorage getTemporaryStorage() {
		return this.temporaryStorage;
	}

	/**
	 * Setter for temporaryStorage.
	 * @param reference the new value for temporaryStorage
	 */
	public void setTemporaryStorage(RangeReference reference) {
		this.temporaryStorage.setBytes(reference.getBytes());
	}

	/**
	 * Getter for validationFlags.
	 * @return the validationFlags
	 */
	public ValidationFlags getValidationFlags() {
		return this.validationFlags;
	}

	/**
	 * Setter for validationFlags.
	 * @param reference the new value for validationFlags
	 */
	public void setValidationFlags(RangeReference reference) {
		this.validationFlags.setBytes(reference.getBytes());
	}

	@Override 
	public void cleanUp(){
		if(this.accountFileFile !=null && this.accountFileFile.isOpen() && !this.accountFileFile.isShared()) {
			this.accountFileFile.close();
		}
		if(this.accountFileFile !=null && !this.accountFileFile.isShared()){
			this.accountFileFile = null;
		}
	}

	@Override
	protected void doReset() {
		cleanUp();
		this.accountFile.reset();
	    // reset the working
		recordEntities.stream().forEach(e -> e.reset());
	}

	
	private void initWorking(Configuration configuration) {
		fileStatusFields = new FileStatusFields(configuration);
		workingVariables = new WorkingVariables(configuration);
		calculationParameters = new CalculationParameters(configuration);
		convertedBalance = new ConvertedBalance(configuration);
		temporaryStorage = new TemporaryStorage(configuration);
		validationFlags = new ValidationFlags(configuration);
	}

	private void initRecordEntities() {
		recordEntities = Arrays.asList(fileStatusFields, workingVariables, calculationParameters, convertedBalance, temporaryStorage, validationFlags);
	}

	@Override
	public String toString(){
		StringBuilder toSB = new StringBuilder("\nIntcalcContext:\n");
		if(!this.recordEntities.isEmpty()){
			this.recordEntities.forEach(e -> toSB.append(e.getClass().getSimpleName()).append(" : [").append(e.toString()).append("]\n"));
		}
		return toSB.toString();
	}

}
