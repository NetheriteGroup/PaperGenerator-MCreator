/*@int*/(new Object() {
	public int nextInt(int _min, int _max) {
		return _min >= _max ? _min : java.util.concurrent.ThreadLocalRandom.current().nextInt(_min, _max + 1);
	}
}.nextInt(${opt.toInt(input$min)}, ${opt.toInt(input$max)}))