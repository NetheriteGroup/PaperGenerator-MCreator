<#include "mcitems.ftl">
{
	ItemStack _ist = ${mappedMCItemToItemStackCode(input$item, 1)};
	_ist.setAmount(_ist.getAmount() + ${opt.toInt(input$amount)});
}