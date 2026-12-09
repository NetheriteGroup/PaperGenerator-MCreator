/*@int*/(new Object(){
	public int getScore(String score, Entity _ent){
		if (_ent instanceof Player _player${cbi}) {
			Scoreboard _sc = _player${cbi}.getScoreboard();
			Objective _so = _sc.getObjective(score);
			if (_so != null) {
				return _so.getScore(_player${cbi}.getName()).getScore();
			}
		}
		return 0;
	}
}.getScore(${input$score}, ${input$entity}))