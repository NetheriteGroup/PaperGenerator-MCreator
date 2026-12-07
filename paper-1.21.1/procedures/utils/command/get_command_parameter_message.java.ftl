private static String commandParameterMessage(CommandContext<CommandSourceStack> arguments, String parameter) {
	try {
		return arguments.getArgument(parameter, SignedMessageResolver.class).content();
	} catch (IllegalArgumentException e) {
		e.printStackTrace();
		return "";
	}
}