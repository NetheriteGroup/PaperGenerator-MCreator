<#function toResourceLocation string>
    <#if string?matches('"[^+]*"')>
        <#return "NamespacedKey.fromString(\"" + w.resolveModNamespace(string?lower_case?remove_beginning('"')?remove_ending('"')) + "\")">
    <#else>
        <#return "NamespacedKey.fromString((" + string + ").toLowerCase(java.util.Locale.ENGLISH))">
    </#if>
</#function>

<#function toAxis direction>
    <#if (direction == "BlockFace.EAST") || (direction == "BlockFace.WEST")>
        <#return "Axis.X">
    <#elseif (direction == "BlockFace.UP") || (direction == "BlockFace.DOWN")>
        <#return "Axis.Y">
    <#elseif (direction == "BlockFace.NORTH") || (direction == "BlockFace.SOUTH")>
        <#return "Axis.Z">
    <#else>
        <#return "Axis.Y">
    </#if>
</#function>

<#function toArmorSlot slot>
    <#if slot == "/*@int*/0">
        <#return "EquipmentSlot.FEET">
    <#elseif slot == "/*@int*/1">
        <#return "EquipmentSlot.LEGS">
    <#elseif slot == "/*@int*/2">
        <#return "EquipmentSlot.CHEST">
    <#elseif slot == "/*@int*/3">
        <#return "EquipmentSlot.HEAD">
    <#else>
        <#return "(switch ((int) (" + slot + ")) { case 0 -> EquipmentSlot.FEET; case 1 -> EquipmentSlot.LEGS; case 2 -> EquipmentSlot.CHEST; case 3 -> EquipmentSlot.HEAD; default -> EquipmentSlot.HAND; })">
    </#if>
</#function>

<#function toBlockPos x y z world="world">
    <#return "new Location(" + world + ", " + opt.removeParentheses(x) + ", " + opt.removeParentheses(y) + ", " + opt.removeParentheses(z) + ")">
</#function>