<#include "mcitems.ftl">
(new Object() {
	public String getDisplayName(ItemStack _item) {
		return _item != null && _item.hasItemMeta() ? _item.getItemMeta().getDisplayName() : "";
	}
}.getDisplayName(${mappedMCItemToItemStackCode(input$item, 1)}))