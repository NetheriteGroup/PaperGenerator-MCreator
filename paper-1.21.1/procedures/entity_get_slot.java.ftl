/*@ItemStack*/(new Object() {
	public ItemStack getSlot(Entity _ent, int _slot) {
		if (_ent instanceof Player _player && _slot >= 0 && _slot < _player.getInventory().getSize()) {
			ItemStack _item = _player.getInventory().getItem(_slot);
			return _item != null ? _item : ItemStack.empty();
		}
		return ItemStack.empty();
	}
}.getSlot(${input$entity}, ${opt.toInt(input$slotid)}))