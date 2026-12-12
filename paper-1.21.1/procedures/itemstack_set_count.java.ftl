<#include "mcitems.ftl">
${mappedMCItemToItemStackCode(input$item, 1)}.setAmount(Math.max(0, ${opt.toInt(input$amount)}));