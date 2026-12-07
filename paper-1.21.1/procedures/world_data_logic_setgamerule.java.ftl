<#if generator.map(field$gamerulesboolean, "gamerules") != "null">
	world.setGameRule(${generator.map(field$gamerulesboolean, "gamerules")}, ${input$gameruleValue});
</#if>