{
	Entity _ent = ${input$entity};
	if (_ent instanceof Player _player) {
		_player.setDisplayName(${input$displayname});
	} else if (_ent != null) {
		_ent.customName(Component.text(${input$displayname}));
		_ent.setCustomNameVisible(true);
	}
}
