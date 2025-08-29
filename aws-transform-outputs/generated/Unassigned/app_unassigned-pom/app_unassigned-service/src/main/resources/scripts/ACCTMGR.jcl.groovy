// Import
import com.netfective.bluage.gapwalk.rt.provider.ScriptRegistry
import com.netfective.bluage.gapwalk.rt.call.MainProgramRunner
import com.netfective.bluage.gapwalk.io.support.FileConfigurationUtils
import com.netfective.bluage.gapwalk.rt.job.support.DefaultJobContext
import com.netfective.bluage.gapwalk.rt.utils.GroovyUtils
import com.netfective.bluage.gapwalk.rt.io.support.FileConfiguration
import com.netfective.bluage.gapwalk.rt.shared.AbendException
import com.netfective.bluage.gapwalk.rt.call.exception.GroovyExecutionException
// Variables
mpr = applicationContext.getBean("com.netfective.bluage.gapwalk.rt.call.ExecutionController", MainProgramRunner.class)
TreeMap mapTransfo = [:]
Map params = ["MapTransfo":mapTransfo]
// Execute job with utility functions
Binding binding = new Binding()
binding.setVariable("jobContext", jobContext)
def shell = new GroovyShell(binding).parse(ScriptRegistry.getScript("functions"))
//*********************************************************************
//*                             JOB                                   *
//*********************************************************************
shell.with {
	def jobName = "ACCTMGR"
	mpr.setJobContext(jobContext)
	displayStartJob(jobName)
	Map programResults = jobContext.getProgramResults().clone()
	def lastProgramResult
	//
	// ACCOUNT MANAGEMENT PROGRAM EXECUTION
	// This JCL script runs the account management program
	//
	lastProgramResult = stepSTEP1(shell, params, programResults)
	displayEndJob(jobName)
	return programResults.get("GroovyExecutionResult")
}
//*********************************************************************
//*                            STEPS                                  *
//*********************************************************************
// STEP STEP1 - PGM - ACCTMGR*****************************************************
def stepSTEP1(Object shell, Map params, Map programResults){
	shell.with {
		if (checkValidProgramResults(programResults)) {
			return execStep("STEP1", "ACCTMGR", programResults, {
				mpr
					.withFileConfigurations(new FileConfigurationUtils()
						.withJobContext(jobContext)
						.bluesam("STEPLIB")
						.dataset("USER.LOADLIB")
						.disposition("SHR")
						.build()
						.bluesam("CUSTOMER")
						.dataset("USER.CUSTOMER.DATA")
						.disposition("SHR")
						.build()
						.bluesam("ACCOUNT")
						.dataset("USER.ACCOUNT.DATA")
						.disposition("SHR")
						.build()
						.bluesam("TRANSACT")
						.dataset("USER.TRANSACTION.DATA")
						.disposition("SHR")
						.build()
						.bluesam("ERRORLOG")
						.dataset("USER.ERROR.LOG")
						.disposition("NEW")
						.normalTermination("CATLG")
						.abnormalTermination("DELETE")
						.build()
						.bluesam("REPORT")
						.dataset("USER.ACCTRPT.RPT")
						.disposition("NEW")
						.normalTermination("CATLG")
						.abnormalTermination("DELETE")
						.build()
						.systemOut("SYSOUT")
						.output("*")
						.build()
						.systemOut("SYSPRINT")
						.output("*")
						.build()
						.systemOut("SYSUDUMP")
						.output("*")
						.build()
						.fileSystem("SYSIN")
						.stream(
"""C
CUST000001
CH
John Smith Checking Account
1000.00
U
ACCT001234
New Account Name
D
ACCT001238
Q
ACCT001235
R
X""", getEncoding())
						.build()
						.getFileConfigurations())
					.withParameters(params)
					.runProgram("ACCTMGR")
				})
		}
	}
}
