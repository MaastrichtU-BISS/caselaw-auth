<#--
  Aud2sem email layout in the app's opal palette (#F6FFFF frame, #438686 accent,
  #266363 actions, #062E2E ink). Table-based layout with inline styles and zero
  remote fonts or scripts.
-->
<#assign font = "Roboto,-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif">
<#assign mono = "'SF Mono',SFMono-Regular,Menlo,Consolas,'Roboto Mono','Liberation Mono',monospace">
<#assign productUrl = (properties.emailProductUrl)!"https://next.aicoustics.org">
<#assign productHost = (properties.emailProductHost)!"next.aicoustics.org">

<#macro emailLayout heading="" preheader="" reason="">
<!doctype html>
<html lang="${locale.language}" dir="${(ltr!true)?then('ltr','rtl')}" xmlns="http://www.w3.org/1999/xhtml" xmlns:o="urn:schemas-microsoft-com:office:office">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="x-apple-disable-message-reformatting">
<meta name="format-detection" content="telephone=no,date=no,address=no,email=no">
<meta name="color-scheme" content="light dark">
<meta name="supported-color-schemes" content="light dark">
<title>${heading}</title>
<!--[if mso]><noscript><xml><o:OfficeDocumentSettings><o:PixelsPerInch>96</o:PixelsPerInch></o:OfficeDocumentSettings></xml></noscript><![endif]-->
<style>
body{margin:0;padding:0;-webkit-text-size-adjust:100%;-ms-text-size-adjust:100%}
table{border-collapse:collapse}
a{color:#266363}
.a2s-body p{margin:0 0 16px;font-family:${font};font-size:15px;line-height:24px;color:#114848}
@media (max-width:620px){
  .a2s-pad{padding-left:16px!important;padding-right:16px!important}
  .a2s-card{padding:28px 22px 12px!important}
  .a2s-code-v{font-size:30px!important;letter-spacing:7px!important}
  .a2s-h1{font-size:21px!important;line-height:28px!important}
}
@media (prefers-color-scheme:dark){
  .a2s-frame,body{background:#0B1717!important}
  .a2s-card{background:#122424!important;border-color:#264444!important}
  .a2s-code td{background:#0D1C1C!important;border-color:#264444!important}
  .a2s-code-v{color:#F6FFFF!important}
  .a2s-h1,.a2s-word{color:#E8F6F6!important}
  .a2s-card p,.a2s-card td{color:#C8E0E0!important}
  .a2s-card .a2s-b{color:#FFFFFF!important}
  .a2s-card .a2s-m{color:#8FB2B2!important}
  .a2s-foot,.a2s-foot a{color:#8FB2B2!important}
}
[data-ogsc] .a2s-card{background:#122424!important}
[data-ogsc] .a2s-h1,[data-ogsc] .a2s-word,[data-ogsc] .a2s-code-v{color:#E8F6F6!important}
</style>
</head>
<body class="a2s-frame" style="margin:0;padding:0;background:#F6FFFF">
<#if preheader?has_content><div style="display:none;max-height:0;overflow:hidden;mso-hide:all;font-size:1px;line-height:1px;color:#F6FFFF">${preheader}<#list 1..40 as i>&#8199;&#65279;&#847; </#list></div></#if>
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" class="a2s-frame" bgcolor="#F6FFFF" style="background:#F6FFFF">
<tr><td align="center" class="a2s-pad" style="padding:28px 24px 36px">
<!--[if mso]><table role="presentation" width="600" cellpadding="0" cellspacing="0" border="0"><tr><td><![endif]-->
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="max-width:600px;border-collapse:separate">
<tr><td style="padding:0 4px 18px">
<a href="${productUrl}" target="_blank" class="a2s-word" style="font-family:${font};font-size:17px;line-height:22px;font-weight:700;letter-spacing:-0.02em;color:#266363;text-decoration:none">Aud2sem</a>
</td></tr>
<tr><td class="a2s-card a2s-body" bgcolor="#FFFFFF" style="background:#FFFFFF;border:1px solid #CFE4E4;border-radius:12px;padding:36px 40px 16px;font-family:${font};font-size:15px;line-height:24px;color:#114848">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
<tr><td style="padding:0 0 16px"><table role="presentation" cellpadding="0" cellspacing="0" border="0"><tr><td width="40" height="4" bgcolor="#438686" style="width:40px;height:4px;background:#438686;border-radius:2px;font-size:0;line-height:0">&nbsp;</td></tr></table></td></tr>
<#if heading?has_content><tr><td style="padding:0 0 14px"><h1 class="a2s-h1" style="margin:0;font-family:${font};font-size:22px;line-height:30px;font-weight:700;color:#062E2E;mso-line-height-rule:exactly">${heading}</h1></td></tr></#if>
<tr><td style="padding:0;font-family:${font};font-size:15px;line-height:24px;color:#114848">
<#nested>
</td></tr>
</table>
</td></tr>
<tr><td class="a2s-foot" style="padding:20px 4px 0;font-family:${font};font-size:12px;line-height:19px;color:#4B7070">
<#if reason?has_content>${reason}<br></#if><strong style="font-weight:600">Aud2sem</strong> &middot; ${msg("aud2semMadeAt")}<br>${msg("aud2semBiss")} &middot; <a href="${productUrl}" target="_blank" style="color:#4B7070;text-decoration:underline">${productHost}</a>
</td></tr>
</table>
<!--[if mso]></td></tr></table><![endif]-->
</td></tr>
</table>
</body>
</html>
</#macro>

<#macro p>
<p style="margin:0 0 16px;font-family:${font};font-size:15px;line-height:24px;color:#114848"><#nested></p>
</#macro>

<#macro b><strong class="a2s-b" style="font-weight:600;color:#062E2E"><#nested></strong></#macro>

<#macro small>
<p class="a2s-m" style="margin:0 0 16px;font-family:${font};font-size:13px;line-height:20px;color:#4B7070"><#nested></p>
</#macro>

<#macro code value note="">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" class="a2s-code" style="margin:4px 0 22px;border-collapse:separate"><tr><td align="center" bgcolor="#E8F6F6" style="background:#E8F6F6;border:1px solid #B4D3D3;border-radius:10px;padding:22px 12px 18px">
<div class="a2s-code-v" style="font-family:${mono};font-size:36px;line-height:44px;font-weight:600;letter-spacing:10px;color:#062E2E;mso-line-height-rule:exactly">${value}</div>
<#if note?has_content><div class="a2s-m" style="font-family:${font};font-size:13px;line-height:20px;color:#4B7070;padding-top:6px">${note}</div></#if>
</td></tr></table>
</#macro>

<#macro button label url>
<table role="presentation" cellpadding="0" cellspacing="0" border="0" style="margin:8px 0 22px"><tr><td bgcolor="#266363" style="background:#266363;border-radius:8px;mso-padding-alt:13px 24px">
<a href="${url}" target="_blank" style="display:inline-block;padding:13px 24px;font-family:${font};font-size:15px;line-height:20px;font-weight:600;color:#FFFFFF;text-decoration:none;border-radius:8px;border:1px solid #266363">${label}</a>
</td></tr></table>
</#macro>
