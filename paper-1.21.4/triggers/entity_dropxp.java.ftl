<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onEntityDies(EntityDeathEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "event.getEntity().getLocation().getX()",
			"y": "event.getEntity().getLocation().getY()",
			"z": "event.getEntity().getLocation().getZ()",
			"world": "event.getEntity().getWorld()",
			"entity": "event.getEntity()",
			"sourceentity": "event.getDamageSource().getCausingEntity()",
			"droppedexperience": "event.getDroppedExp()",
			"originalexperience": "event.getDroppedExp()",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(${dependenciesCode});
	}