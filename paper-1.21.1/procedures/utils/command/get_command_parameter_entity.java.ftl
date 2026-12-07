private static Entity commandParameterEntity(CommandContext<CommandSourceStack> arguments, String parameter) {
	try {
		Object _resolver = arguments.getArgument(parameter, Object.class);
		if (_resolver instanceof EntitySelectorArgumentResolver _entityResolver) {
			List<Entity> _entities = _entityResolver.resolve(arguments.getSource());
			return _entities.isEmpty() ? null : _entities.getFirst();
		} else if (_resolver instanceof PlayerSelectorArgumentResolver _playerResolver) {
			List<Player> _players = _playerResolver.resolve(arguments.getSource());
			return _players.isEmpty() ? null : _players.getFirst();
		}
	} catch (CommandSyntaxException | IllegalArgumentException e) {
		e.printStackTrace();
	}
	return null;
}