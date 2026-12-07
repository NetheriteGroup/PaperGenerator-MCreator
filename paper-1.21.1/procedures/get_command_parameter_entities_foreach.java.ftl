<@addTemplate file="utils/command/get_command_parameter_entities.java.ftl"/>
for (Entity entityiterator : commandParameterEntities(arguments, "${field$param}")) {
	${statement$foreach}
}