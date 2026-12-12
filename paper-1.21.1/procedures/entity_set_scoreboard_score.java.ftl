{
	Entity _ent = ${input$entity};
	if (_ent instanceof Player _player) {
		String _score = ${input$score};
		if (_score != null && !_score.isEmpty()) {
			Scoreboard _sc = _player.getScoreboard();
			Objective _so = _sc.getObjective(_score);
			if (_so == null)
				_so = _sc.registerNewObjective(_score, Criteria.DUMMY, Component.text(_score), RenderType.INTEGER);
			_so.getScore(_player.getName()).setScore(${opt.toInt(input$value)});
		}
	}
}