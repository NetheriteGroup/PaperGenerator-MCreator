<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onServerLoad(ServerLoadEvent event) {
		execute(event);
	}