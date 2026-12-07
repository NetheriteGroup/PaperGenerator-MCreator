<#if generator.map(field$gamerulesnumber, "gamerules") != "null">
/*@int*/(world.getGameRuleValue(${generator.map(field$gamerulesnumber, "gamerules")}) instanceof Integer _grVal${cbi} ? _grVal${cbi} : 0)
<#else>
0
</#if>