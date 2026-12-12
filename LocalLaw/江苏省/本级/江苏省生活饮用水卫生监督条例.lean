import Std

/- 《江苏省生活饮用水卫生监督条例》
江苏省人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
-/

namespace LocalLaw.«江苏省».«本级».«江苏省生活饮用水卫生监督条例»

/- 原文
第十八条　生产、销售的涉水产品应当依法取得卫生许可，国家规定不需要取得卫生许可的除外。涉水产品应当符合国家卫生标准和卫生规范。
禁止伪造、变造或者冒用涉水产品卫生许可批准文件、卫生安全检验报告和其他相关证明文件。
-/

/- 涉水产品生产销售的卫生许可要求及国家规定例外。生产或销售涉水产品触发许可要求，但国家规定无需许可时除外 -/
def PermitRequired (produces sells nationalExemption : Bool) : Bool :=
  (produces || sells) && !nationalExemption

theorem nationalExemption_excludesPermitRequirement (produces sells : Bool) :
    PermitRequired produces sells true = false := by
  simp [PermitRequired]

example : PermitRequired false true false = true := by decide
example : PermitRequired true true true = false := by decide
example : PermitRequired false false false = false := by decide

/- 原文
第二十一条　涉水产品的标签和说明书应当符合下列规定：
（一）标注产品的名称、生产日期或者生产批号、产品卫生许可批准文号以及生产企业信息、注意事项等内容；委托生产加工或者境外进口的，同时标注委托方或者进口总代理商信息。
（二）标注卫生许可批准的技术参数。
（三）不得标注具有防治疾病作用或者夸大功能的内容。
（四）国家对涉水产品标签、说明书管理的其他规定。
-/

/- 涉水产品标签和说明书中的日期或批号及附加主体信息。日期和批号择一即可，委托生产加工或境外进口时还须标注相应主体信息 -/
def IdentificationFields
    (hasDate hasBatch commissioned imported hasPrincipal hasImporter : Bool) : Bool :=
  (hasDate || hasBatch) && (!commissioned || hasPrincipal) && (!imported || hasImporter)

theorem missingPrincipal_failsIdentification
    (hasDate hasBatch imported hasImporter : Bool) :
    IdentificationFields hasDate hasBatch true imported false hasImporter = false := by
  simp [IdentificationFields]

example : IdentificationFields false true true false true false = true := by decide
example : IdentificationFields true true true false false false = false := by decide
example : IdentificationFields true false false true false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省生活饮用水卫生监督条例»
