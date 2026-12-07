<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onDisable(PluginDisableEvent event) {
		if (event.getPlugin().equals(${JavaModName}.plugin)) {
			<#assign dependenciesCode><#compress>
				<@procedureDependenciesCode dependencies, {
				"event": "event"
				}/>
			</#compress></#assign>
			execute(${dependenciesCode});
		}
	}