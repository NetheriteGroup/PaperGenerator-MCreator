<#include "mcitems.ftl">
if (${input$entity} instanceof Player _player) {
	int _amount = ${opt.toInt(input$amount)};
	if (_amount > 0) {
		ItemStack _stktoremove = ${mappedMCItemToItemStackCode(input$item, 1)}.clone();
		_stktoremove.setAmount(_amount);
		_player.getInventory().removeItem(_stktoremove);
	}
}