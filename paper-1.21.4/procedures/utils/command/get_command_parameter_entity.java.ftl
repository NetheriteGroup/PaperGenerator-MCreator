private static Entity commandParameterEntity(CommandContext<CommandSourceStack> arguments, String parameter) {
	try {
		Object _resolver = arguments.getArgument(parameter, Object.class);
		if (_resolver instanceof EntitySelectorArgumentResolver _esr) {
			List<Entity> _entities = _esr.resolve(arguments.getSource());
			return _entities.isEmpty() ? null : _entities.getFirst();
		} else if (_resolver instanceof PlayerSelectorArgumentResolver _psr) {
			List<Player> _players = _psr.resolve(arguments.getSource());
			return _players.isEmpty() ? null : _players.getFirst();
		}
		return null;
	} catch (CommandSyntaxException e) {
		e.printStackTrace();
		return null;
	}
}