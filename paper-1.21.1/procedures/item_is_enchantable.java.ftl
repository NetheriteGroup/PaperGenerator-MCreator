<#include "mcitems.ftl">
(new Object() {
	public boolean isEnchantable(ItemStack _item) {
		return _item != null && !_item.isEmpty() && RegistryAccess.registryAccess().getRegistry(RegistryKey.ENCHANTMENT).stream().anyMatch(_ench -> _ench.canEnchantItem(_item));
	}
}.isEnchantable(${mappedMCItemToItemStackCode(input$item, 1)}))