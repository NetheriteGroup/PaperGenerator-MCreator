<#assign pluginName = settings.getModName()?replace("[^A-Za-z0-9_.-]", "", "r")>
main: ${package}.${JavaModName}
name: <#if pluginName?has_content>${pluginName}<#else>${modid}</#if>
version: "${settings.getVersion()?json_string}"
authors: ["${settings.getAuthor()?json_string}"]
bootstrapper: ${package}.${JavaModName}Bootstrap
<#if settings.getDescription()?has_content>
description: "${settings.getDescription()?json_string}"
</#if>
<#if settings.getWebsiteURL()?has_content>
website: "${settings.getWebsiteURL()?json_string}"
</#if>
api-version: '1.21'
<#if w.hasElementsOfType("command")>

permissions:
  <#list w.getElementsOfType("command") as command>
  <#if command.getGeneratableElement()??>
  "${command.getGeneratableElement().commandName?json_string}.use":
    default: op
  </#if>
  </#list>
</#if>
