<#assign fluidMode = (field$fluid_mode!"NONE")?replace("NONE", "NEVER")?replace("ANY", "ALWAYS")?replace("WATER", "ALWAYS")>
/*@int*/(new Object() {
	public int getLookPos(Entity _ent, double _dist) {
		if (_ent instanceof LivingEntity _le) {
			RayTraceResult _rt = _le.rayTraceBlocks(_dist, FluidCollisionMode.${fluidMode});
			if (_rt != null && _rt.getHitBlock() != null)
				return _rt.getHitBlock().getY();
		}
		return _ent.getLocation().getBlockY();
	}
}.getLookPos(${input$entity}, ${input$maxdistance}))