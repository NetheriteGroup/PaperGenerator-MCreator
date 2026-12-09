<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onItemSmelted(FurnaceSmeltEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "event.getBlock().getLocation().getX()",
			"y": "event.getBlock().getLocation().getY()",
			"z": "event.getBlock().getLocation().getZ()",
			"world": "event.getBlock().getWorld()",
			"entity": "(Entity) null",
			"itemstack": "event.getResult()",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(${dependenciesCode});
	}