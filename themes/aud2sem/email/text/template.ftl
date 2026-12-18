<#ftl output_format="plainText">
<#assign productUrl = (properties.emailProductUrl)!"https://next.aicoustics.org">
<#macro textLayout heading="" reason="">
Aud2sem

<#if heading?has_content>${heading}

</#if><#nested>

--
<#if reason?has_content>${reason}
</#if>Aud2sem · ${msg("aud2semMadeAt")}
${msg("aud2semBiss")} · ${productUrl}
</#macro>
