<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onWorldUnloaded(WorldUnloadEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"world": "event.getWorld()",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(${dependenciesCode});
	}