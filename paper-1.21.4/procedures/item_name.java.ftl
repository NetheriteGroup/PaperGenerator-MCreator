<#include "mcitems.ftl">
(new Object() {
	public String getName(ItemStack _item) {
		if (_item == null || _item.isEmpty())
			return "";
		ItemMeta _meta = _item.getItemMeta();
		return _meta != null && _meta.hasDisplayName() ? _meta.getDisplayName() : _item.getType().name();
	}
}.getName(${mappedMCItemToItemStackCode(input$item, 1)}))