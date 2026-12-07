if (${input$entity} instanceof Player _player) {
	boolean _fly = ${input$condition};
	if (_fly && !_player.getAllowFlight())
		_player.setAllowFlight(true);
	_player.setFlying(_fly);
}