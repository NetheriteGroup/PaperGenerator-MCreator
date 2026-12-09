try {
	Object _resolver = arguments.getArgument("${field$param}", Object.class);
	List<? extends Entity> _entities = _resolver instanceof EntitySelectorArgumentResolver _esr
		? _esr.resolve(arguments.getSource())
		: (_resolver instanceof PlayerSelectorArgumentResolver _psr ? _psr.resolve(arguments.getSource()) : List.of());
	for (Entity entityiterator : _entities) {
		${statement$foreach}
	}
} catch (CommandSyntaxException e) {
	e.printStackTrace();
}