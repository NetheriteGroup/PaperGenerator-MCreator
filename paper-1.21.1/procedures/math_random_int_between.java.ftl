/*@int*/(new Object() {
	public int nextInt(int _min, int _max) {
		return _min >= _max ? _min : (int) java.util.concurrent.ThreadLocalRandom.current().nextLong(_min, (long) _max + 1L);
	}
}.nextInt(${opt.toInt(input$min)}, ${opt.toInt(input$max)}))