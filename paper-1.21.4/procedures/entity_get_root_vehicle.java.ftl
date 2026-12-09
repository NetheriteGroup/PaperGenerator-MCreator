(new Object() {
	public Entity getRootVehicle(Entity _ent) {
		if (_ent == null || _ent.getVehicle() == null)
			return null;
		Entity _root = _ent.getVehicle();
		while (_root.getVehicle() != null)
			_root = _root.getVehicle();
		return _root;
	}
}.getRootVehicle(${input$entity}))