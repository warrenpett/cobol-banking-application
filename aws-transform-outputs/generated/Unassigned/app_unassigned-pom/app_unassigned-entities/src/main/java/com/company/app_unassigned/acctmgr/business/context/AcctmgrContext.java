package com.company.app_unassigned.acctmgr.business.context;
import com.company.app_unassigned.acctmgr.business.model.AccountFile;
import com.company.app_unassigned.acctmgr.business.model.CustomerFile;
import com.company.app_unassigned.acctmgr.business.model.WsFileStatus;
import com.company.app_unassigned.acctmgr.business.model.WsInputFields;
import com.company.app_unassigned.acctmgr.business.model.WsTempStorage;
import com.company.app_unassigned.acctmgr.business.model.WsVariables;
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
 * Data simplifier context AcctmgrContext.
 * 
 * <p>About 'onCode' field, <br>
 * </p>
 * 
 * <p>About 'onChar' field, <br>
 * </p>
 * 
 * <p>About 'customerFile' file, <br>uml entity: com.company.app_unassigned.acctmgr.business.model.CustomerFile
 * <br></p>
 * 
 * <p>About 'accountFile' file, <br>uml entity: com.company.app_unassigned.acctmgr.business.model.AccountFile
 * <br></p>
 * 
 * <p>About 'wsVariables' field, <br>uml entity: com.company.app_unassigned.acctmgr.business.model.WsVariables
 * <br></p>
 * 
 * <p>About 'wsFileStatus' field, <br>uml entity: com.company.app_unassigned.acctmgr.business.model.WsFileStatus
 * <br></p>
 * 
 * <p>About 'wsInputFields' field, <br>uml entity: com.company.app_unassigned.acctmgr.business.model.WsInputFields
 * <br></p>
 * 
 * <p>About 'wsTempStorage' field, <br>uml entity: com.company.app_unassigned.acctmgr.business.model.WsTempStorage
 * <br></p>
 * 
 * <p>About 'exitParagraphThroughPerform' field, <br>
 * </p>
 * 
 */
@Component("com.company.app_unassigned.acctmgr.business.context.AcctmgrContext")
@Import({
	com.company.app_unassigned.acctmgr.business.model.CustomerFile.class
,	com.company.app_unassigned.acctmgr.business.model.AccountFile.class
})
@Lazy
@Scope("prototype")
public class AcctmgrContext extends JicsRuntimeContext {

	@Autowired
	private CustomerFile customerFile;

	@Autowired
	private AccountFile accountFile;

	private SequentialFile customerFileFile;	

	private SequentialFile accountFileFile;	
	
	private WsVariables wsVariables;
	private WsFileStatus wsFileStatus;
	private WsInputFields wsInputFields;
	private WsTempStorage wsTempStorage;

	private boolean exitParagraphThroughPerform;

	private List<RecordEntity> recordEntities;

	/**
	 * Default constructor.
	 * @param configuration the datasimplifier configuration
	 */
	public AcctmgrContext (@Qualifier("AcctmgrContextConfiguration") Configuration configuration) {
		super(configuration);
		initWorking(configuration);
		
		initRecordEntities();
	}
	
	

	/**
	 * Getter for the file customerFile.
	 * @return the customerFile
	 */
	public CustomerFile getCustomerFile() {
		return this.customerFile;
	}
	
	/**
	 * Getter for the file handler customerFileFile.
	 * @param executionContext the execution context
	 * @return the customerFileFile
	 */
	public SequentialFile getCustomerFileHandler(ExecutionContext executionContext) {
		
		if(this.customerFileFile == null){
			this.customerFileFile = executionContext.getFileProvider().getFile(
				"../../data/CUSTOMER.DAT",
				new SequentialFileDescriptionBuilder()
					.fileStatus(this.getWsFileStatus().getCustomerStatusReference())
					.accessMode(AccessMode.SEQUENTIAL)
					.build(),
				getConfiguration(), customerFile);
		}
		return this.customerFileFile;	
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
					.fileStatus(this.getWsFileStatus().getAccountStatusReference())
					.accessMode(AccessMode.SEQUENTIAL)
					.lineSequential()
					.build(),
				getConfiguration(), accountFile);
		}
		return this.accountFileFile;	
	}

	/**
	 * Getter for wsVariables.
	 * @return the wsVariables
	 */
	public WsVariables getWsVariables() {
		return this.wsVariables;
	}

	/**
	 * Setter for wsVariables.
	 * @param reference the new value for wsVariables
	 */
	public void setWsVariables(RangeReference reference) {
		this.wsVariables.setBytes(reference.getBytes());
	}

	/**
	 * Getter for wsFileStatus.
	 * @return the wsFileStatus
	 */
	public WsFileStatus getWsFileStatus() {
		return this.wsFileStatus;
	}

	/**
	 * Setter for wsFileStatus.
	 * @param reference the new value for wsFileStatus
	 */
	public void setWsFileStatus(RangeReference reference) {
		this.wsFileStatus.setBytes(reference.getBytes());
	}

	/**
	 * Getter for wsInputFields.
	 * @return the wsInputFields
	 */
	public WsInputFields getWsInputFields() {
		return this.wsInputFields;
	}

	/**
	 * Setter for wsInputFields.
	 * @param reference the new value for wsInputFields
	 */
	public void setWsInputFields(RangeReference reference) {
		this.wsInputFields.setBytes(reference.getBytes());
	}

	/**
	 * Getter for wsTempStorage.
	 * @return the wsTempStorage
	 */
	public WsTempStorage getWsTempStorage() {
		return this.wsTempStorage;
	}

	/**
	 * Setter for wsTempStorage.
	 * @param reference the new value for wsTempStorage
	 */
	public void setWsTempStorage(RangeReference reference) {
		this.wsTempStorage.setBytes(reference.getBytes());
	}

	/**
	 * Getter for exitParagraphThroughPerform.
	 * @return the exitParagraphThroughPerform
	 */
	public boolean isExitParagraphThroughPerform() {
		return this.exitParagraphThroughPerform;
	}

	/**
	 * Setter for exitParagraphThroughPerform.
	 * @param value the new value for exitParagraphThroughPerform
	 */
	public void setExitParagraphThroughPerform(boolean value) {
		this.exitParagraphThroughPerform = value;
	}

	

	@Override 
	public void cleanUp(){
		if(this.customerFileFile !=null && this.customerFileFile.isOpen() && !this.customerFileFile.isShared()) {
			this.customerFileFile.close();
		}
		if(this.customerFileFile !=null && !this.customerFileFile.isShared()){
			this.customerFileFile = null;
		}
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
		this.customerFile.reset();
		this.accountFile.reset();
	    // reset the working
		recordEntities.stream().forEach(e -> e.reset());
		this.exitParagraphThroughPerform = false;
	}

	
	private void initWorking(Configuration configuration) {
		wsVariables = new WsVariables(configuration);
		wsFileStatus = new WsFileStatus(configuration);
		wsInputFields = new WsInputFields(configuration);
		wsTempStorage = new WsTempStorage(configuration);
	}

	private void initRecordEntities() {
		recordEntities = Arrays.asList(wsVariables, wsFileStatus, wsInputFields, wsTempStorage);
	}

	@Override
	public String toString(){
		StringBuilder toSB = new StringBuilder("\nAcctmgrContext:\n");
		if(!this.recordEntities.isEmpty()){
			this.recordEntities.forEach(e -> toSB.append(e.getClass().getSimpleName()).append(" : [").append(e.toString()).append("]\n"));
		}
		return toSB.toString();
	}

}
