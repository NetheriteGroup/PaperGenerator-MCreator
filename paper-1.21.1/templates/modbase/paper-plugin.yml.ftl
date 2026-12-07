main: ${package}.${JavaModName}
name: ${settings.getModName()?replace("[^A-Za-z0-9_.-]", "", "r")}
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
  ${command.getGeneratableElement().commandName}.use:
    default: op
  </#list>
</#if>
