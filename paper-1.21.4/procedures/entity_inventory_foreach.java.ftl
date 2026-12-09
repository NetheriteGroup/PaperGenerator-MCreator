{
	if (${input$entity} instanceof Player _player) {
		for (ItemStack _is : _player.getInventory().getContents()) {
			ItemStack itemstackiterator = _is != null ? _is : ItemStack.empty();
			${statement$foreach}
		}
	}
}