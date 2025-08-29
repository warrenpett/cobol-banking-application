package com.company.app_unassigned.acctmgr.statemachine;

import com.company.app_unassigned.acctmgr.business.context.AcctmgrContext;
import com.company.app_unassigned.acctmgr.statemachine.AcctmgrProcedureDivisionStateMachineController.Events;
import com.company.app_unassigned.acctmgr.statemachine.AcctmgrProcedureDivisionStateMachineController.States;
import com.company.app_unassigned.acctmgr.statemachine.AcctmgrProcedureDivisionStateMachineService;
import com.github.oxo42.stateless4j.StateMachineConfig;
import com.netfective.bluage.gapwalk.rt.call.ExecutionController;
import com.netfective.bluage.gapwalk.rt.context.RuntimeContext;
import com.netfective.bluage.gapwalk.rt.statemachine.MultipleActiveContinuationController;
import jakarta.annotation.PostConstruct;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Import;
import org.springframework.context.annotation.Lazy;
import org.springframework.stereotype.Component;

/**
 * Controller managing the state machine "AcctmgrProcedureDivisionStateMachine" execution.
 */
@Component("com.company.app_unassigned.acctmgr.statemachine.AcctmgrProcedureDivisionStateMachineController")
@Import({
com.company.app_unassigned.acctmgr.statemachine.AcctmgrProcedureDivisionStateMachineService.class
})
@Lazy
public class AcctmgrProcedureDivisionStateMachineController extends MultipleActiveContinuationController<States, Events> {
	
	/**
	 * State machine states.
	 */
	public enum States {
		MAIN_LOGIC, CREATE_ACCOUNT, UPDATE_ACCOUNT, DELETE_ACCOUNT, QUERY_ACCOUNT, MAIN_MENU_POSTLOOP, MAIN_MENU_LOOP, MAIN_MENU_CASEBRANCH, MAIN_MENU_CASEBRANCH_1, MAIN_MENU_CASEBRANCH_2, MAIN_MENU_CASEBRANCH_3, MAIN_LOGIC_POST_MAINMENU, FINAL
	}

	/**
	 * State machine events.
	 */
	public enum Events {
		TO_MAIN_LOGIC, TO_CREATE_ACCOUNT, TO_UPDATE_ACCOUNT, TO_DELETE_ACCOUNT, TO_QUERY_ACCOUNT, TO_MAIN_MENU_POSTLOOP, TO_MAIN_MENU_LOOP, TO_MAIN_MENU_CASEBRANCH, TO_MAIN_MENU_CASEBRANCH_1, TO_MAIN_MENU_CASEBRANCH_2, TO_MAIN_MENU_CASEBRANCH_3, TO_MAIN_LOGIC_POST_MAINMENU, TO_FINAL
	}

	/**
	 * State machine state process service provider.
	 */
	@Autowired
	@Lazy
	private AcctmgrProcedureDivisionStateMachineService stateProcess;
	
	/**
	 * State machine controller initialization.
	 */
	@PostConstruct
	private void init(){
		initStateMachineController();
	}
	
	@Override
	protected StateMachineConfig<States, Events> configureStateMachine() throws Exception {
		throw new UnsupportedOperationException("Please use the two arguments configureStateMachine method instead: configureStateMachine(RuntimeContext ctx, ExecutionController ctrl)");
	}
	
	@Override
	protected StateMachineConfig<States, Events> configureStateMachine(RuntimeContext ctx, ExecutionController ctrl) throws Exception {
		
		StateMachineConfig<States, Events> configurer = new StateMachineConfig<>();
		configureInitialEnd(States.MAIN_LOGIC,States.FINAL);
		AcctmgrContext lctx = (AcctmgrContext) ctx;
		configurer.configure(States.MAIN_LOGIC).onEntry(buildRunAction(() -> {stateProcess.mainLogic(lctx, ctrl);}))
		.permit(Events.TO_MAIN_MENU_LOOP, States.MAIN_MENU_LOOP)
		;	
		configurer.configure(States.CREATE_ACCOUNT).onEntry(buildRunAction(() -> {stateProcess.createAccount(lctx, ctrl);}))
		.permit(Events.TO_UPDATE_ACCOUNT, States.UPDATE_ACCOUNT)
		.permit(Events.TO_MAIN_MENU_LOOP, States.MAIN_MENU_LOOP)
		;	
		configurer.configure(States.UPDATE_ACCOUNT).onEntry(buildRunAction(() -> {stateProcess.updateAccount(lctx, ctrl);}))
		.permit(Events.TO_DELETE_ACCOUNT, States.DELETE_ACCOUNT)
		.permit(Events.TO_MAIN_MENU_LOOP, States.MAIN_MENU_LOOP)
		;	
		configurer.configure(States.DELETE_ACCOUNT).onEntry(buildRunAction(() -> {stateProcess.deleteAccount(lctx, ctrl);}))
		.permit(Events.TO_QUERY_ACCOUNT, States.QUERY_ACCOUNT)
		.permit(Events.TO_MAIN_MENU_LOOP, States.MAIN_MENU_LOOP)
		;	
		configurer.configure(States.QUERY_ACCOUNT).onEntry(buildRunAction(() -> {stateProcess.queryAccount(lctx, ctrl);}))
		.permit(Events.TO_MAIN_MENU_LOOP, States.MAIN_MENU_LOOP)
		;	
		configurer.configure(States.MAIN_MENU_POSTLOOP).onEntry(buildRunAction(() -> {stateProcess.mainMenuPostloop(lctx, ctrl);}))
		.permit(Events.TO_MAIN_LOGIC_POST_MAINMENU, States.MAIN_LOGIC_POST_MAINMENU)
		;	
		configurer.configure(States.MAIN_MENU_LOOP).onEntry(buildRunAction(() -> {stateProcess.mainMenuLoop(lctx, ctrl);}))
		.permit(Events.TO_MAIN_MENU_POSTLOOP, States.MAIN_MENU_POSTLOOP)
		.permit(Events.TO_MAIN_MENU_CASEBRANCH, States.MAIN_MENU_CASEBRANCH)
		.permit(Events.TO_MAIN_MENU_CASEBRANCH_1, States.MAIN_MENU_CASEBRANCH_1)
		.permit(Events.TO_MAIN_MENU_CASEBRANCH_2, States.MAIN_MENU_CASEBRANCH_2)
		.permit(Events.TO_MAIN_MENU_CASEBRANCH_3, States.MAIN_MENU_CASEBRANCH_3)
		;	
		configurer.configure(States.MAIN_MENU_CASEBRANCH).onEntry(buildRunAction(() -> {stateProcess.mainMenuCasebranch(lctx, ctrl);}))
		.permit(Events.TO_CREATE_ACCOUNT, States.CREATE_ACCOUNT)
		;	
		configurer.configure(States.MAIN_MENU_CASEBRANCH_1).onEntry(buildRunAction(() -> {stateProcess.mainMenuCasebranch1(lctx, ctrl);}))
		.permit(Events.TO_UPDATE_ACCOUNT, States.UPDATE_ACCOUNT)
		;	
		configurer.configure(States.MAIN_MENU_CASEBRANCH_2).onEntry(buildRunAction(() -> {stateProcess.mainMenuCasebranch2(lctx, ctrl);}))
		.permit(Events.TO_DELETE_ACCOUNT, States.DELETE_ACCOUNT)
		;	
		configurer.configure(States.MAIN_MENU_CASEBRANCH_3).onEntry(buildRunAction(() -> {stateProcess.mainMenuCasebranch3(lctx, ctrl);}))
		.permit(Events.TO_QUERY_ACCOUNT, States.QUERY_ACCOUNT)
		;	
		configurer.configure(States.MAIN_LOGIC_POST_MAINMENU).onEntry(buildRunAction(() -> {stateProcess.mainLogicPostMainmenu(lctx, ctrl);}))
		;	
		return configurer;
	}
	
}
