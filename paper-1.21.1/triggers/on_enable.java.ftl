<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onEnable(PluginEnableEvent event) {
		if (event.getPlugin().equals(${JavaModName}.plugin)) {
			execute(event);
		}
	}