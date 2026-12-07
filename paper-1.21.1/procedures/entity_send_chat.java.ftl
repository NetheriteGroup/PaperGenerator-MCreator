{
	Entity _ent = ${input$entity};
	if (_ent instanceof Player _player) {
		if (${input$actbar}) {
			_player.sendActionBar(Component.text(${input$text}));
		} else {
			_player.sendMessage(${input$text});
		}
	} else if (_ent != null) {
		_ent.sendMessage(${input$text});
	}
}