<#include "mcelements.ftl">
/*@ItemStack*/(new Object() {
	public ItemStack getArmorSlot(Entity _ent, EquipmentSlot _slot) {
		if (_ent instanceof LivingEntity _livEnt && _livEnt.getEquipment() != null) {
			ItemStack _item = _livEnt.getEquipment().getItem(_slot);
			return _item != null ? _item : ItemStack.empty();
		}
		return ItemStack.empty();
	}
}.getArmorSlot(${input$entity}, ${toArmorSlot(input$slotid)}))