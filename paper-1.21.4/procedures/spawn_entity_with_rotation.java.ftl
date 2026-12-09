<#assign entity = generator.map(field$entity, "entities", 1)!"null">
<#if entity != "null">
	world.spawnEntity(new Location(world, ${input$x}, ${input$y}, ${input$z}, ${opt.toFloat(input$yaw)}, ${opt.toFloat(input$pitch)}), ${entity});
</#if>