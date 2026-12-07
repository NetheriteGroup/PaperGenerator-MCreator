(new Object() {
	public double nextDouble(double _min, double _max) {
		return _min >= _max ? _min : java.util.concurrent.ThreadLocalRandom.current().nextDouble(_min, _max);
	}
}.nextDouble(${opt.removeParentheses(input$min)}, ${opt.removeParentheses(input$max)}))