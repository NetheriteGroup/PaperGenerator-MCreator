private static List<? extends Entity> commandParameterEntities(CommandContext<CommandSourceStack> arguments, String parameter) {
	try {
		Object _resolver = arguments.getArgument(parameter, Object.class);
		if (_resolver instanceof EntitySelectorArgumentResolver _entityResolver) {
			return _entityResolver.resolve(arguments.getSource());
		} else if (_resolver instanceof PlayerSelectorArgumentResolver _playerResolver) {
			return _playerResolver.resolve(arguments.getSource());
		}
	} catch (CommandSyntaxException | IllegalArgumentException e) {
		e.printStackTrace();
	}
	return java.util.Collections.emptyList();
}
