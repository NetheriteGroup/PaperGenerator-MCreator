<#include "mcitems.ftl">
(new Object() {
	public String getDisplayName(ItemStack _item) {
		return _item != null && !_item.isEmpty() ? PlainTextComponentSerializer.plainText().serialize(_item.displayName()) : "";
	}
}.getDisplayName(${mappedMCItemToItemStackCode(input$item, 1)}))