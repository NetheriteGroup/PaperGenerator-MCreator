<#assign pluginName = settings.getModName()?replace("[^A-Za-z0-9_.-]", "", "r")>
main: ${package}.${JavaModName}
name: <#if pluginName?has_content>${pluginName}<#else>${modid}</#if>
version: '${settings.getVersion()?replace("'", "''")}'
<#if settings.getAuthor()?has_content>
authors: ['${settings.getAuthor()?replace("'", "''")}']
</#if>
bootstrapper: ${package}.${JavaModName}Bootstrap
<#if settings.getDescription()?has_content>
description: '${settings.getDescription()?replace("'", "''")}'
</#if>
<#if settings.getWebsiteURL()?has_content>
website: '${settings.getWebsiteURL()?replace("'", "''")}'
</#if>
api-version: '1.21.4'
<#if w.hasElementsOfType("command")>

permissions:
  <#list w.getElementsOfType("command") as command>
  ${command.getGeneratableElement().commandName}.use:
    description: 'Allows using the /${command.getGeneratableElement().commandName} command'
    default: op
  </#list>
</#if>
