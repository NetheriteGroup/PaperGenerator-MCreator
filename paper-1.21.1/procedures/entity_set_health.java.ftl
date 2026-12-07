if (${input$entity} instanceof LivingEntity _entity) {
	double _maxHealth = _entity.getAttribute(Attribute.GENERIC_MAX_HEALTH) != null ? _entity.getAttribute(Attribute.GENERIC_MAX_HEALTH).getValue() : 20.0;
	_entity.setHealth(Math.max(0.0, Math.min(_maxHealth, ${opt.removeParentheses(input$health)})));
}