<#include "mcitems.ftl">
if (${input$entity} instanceof Player _player) {
	int _amount = ${opt.toInt(input$amount)};
	if (_amount > 0) {
		ItemStack _setstack = ${mappedMCItemToItemStackCode(input$item, 1)}.clone();
		_setstack.setAmount(_amount);
		_player.getInventory().addItem(_setstack);
	}
}