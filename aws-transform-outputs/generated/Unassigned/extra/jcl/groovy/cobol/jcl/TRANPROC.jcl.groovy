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
	def jobName = "TRANPROC"
	mpr.setJobContext(jobContext)
	displayStartJob(jobName)
	Map programResults = jobContext.getProgramResults().clone()
	def lastProgramResult
	//
	// TRANSACTION PROCESSING PROGRAM EXECUTION
	// This JCL script runs the transaction processing program
	//
	lastProgramResult = stepSTEP1(shell, params, programResults)
	displayEndJob(jobName)
	return programResults.get("GroovyExecutionResult")
}
//*********************************************************************
//*                            STEPS                                  *
//*********************************************************************
// STEP STEP1 - PGM - TRANPROC****************************************************
def stepSTEP1(Object shell, Map params, Map programResults){
	shell.with {
		if (checkValidProgramResults(programResults)) {
			return execStep("STEP1", "TRANPROC", programResults, {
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
						.bluesam("RATES")
						.dataset("USER.RATES.DATA")
						.disposition("SHR")
						.build()
						.bluesam("ERRORLOG")
						.dataset("USER.ERROR.LOG")
						.disposition("MOD")
						.normalTermination("CATLG")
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
"""DP
ACCT001235
1500.00
DEPOSIT TRANSACTION
REF001
BR
TELLER01
TERM001
WD
ACCT001234
300.00
ATM WITHDRAWAL
REF002
AT
ATM001
TERM002
TR
ACCT001235
ACCT001234
500.00
TRANSFER TO CHECKING
REF003
BR
TELLER02
TERM003
X""", getEncoding())
						.build()
						.getFileConfigurations())
					.withParameters(params)
					.runProgram("TRANPROC")
				})
		}
	}
}
