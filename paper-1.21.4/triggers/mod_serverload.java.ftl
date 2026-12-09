<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onServerLoad(ServerLoadEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"event": "event"
			}/>
		</#compress></#assign>
		execute(${dependenciesCode});
	}