<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onItemSmelted(FurnaceExtractEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "event.getBlock().getLocation().getX()",
			"y": "event.getBlock().getLocation().getY()",
			"z": "event.getBlock().getLocation().getZ()",
			"world": "event.getBlock().getWorld()",
			"entity": "event.getPlayer()",
			"itemstack": "new ItemStack(event.getItemType(), event.getItemAmount())"
			}/>
		</#compress></#assign>
		execute(event<#if dependenciesCode?has_content>, </#if>${dependenciesCode});
	}