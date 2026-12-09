<#include "mcitems.ftl">
(${input$entity} instanceof Player _playerHasItem${cbi} && _playerHasItem${cbi}.getInventory().containsAtLeast(${mappedMCItemToItemStackCode(input$item, 1)}, 1))