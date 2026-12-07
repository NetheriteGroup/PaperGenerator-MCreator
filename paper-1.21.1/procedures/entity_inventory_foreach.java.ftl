if (${input$entity} instanceof Player _player) {
	for (ItemStack itemstackiterator : _player.getInventory().getContents()) {
		if (itemstackiterator == null)
			itemstackiterator = ItemStack.empty();
		${statement$foreach}
	}
}