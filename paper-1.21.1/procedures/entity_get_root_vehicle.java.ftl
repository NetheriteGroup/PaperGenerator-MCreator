(new Object() {
	public Entity getRootVehicle(Entity _ent) {
		if (_ent == null)
			return null;
		while (_ent.getVehicle() != null)
			_ent = _ent.getVehicle();
		return _ent;
	}
}.getRootVehicle(${input$entity}))