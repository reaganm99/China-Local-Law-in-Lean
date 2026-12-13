import Std

/- 《广州市南沙新区条例》
广州市人民代表大会常务委员会 · 索引公布日 2014-08-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
-/

namespace LocalLaw.«广东省».«广州市».«广州市南沙新区条例»

/- 原文
第三条　南沙新区的战略定位是建设粤港澳优质生活圈、新型城市化典范、以生产性服务业为主导的现代产业新高地、具有世界先进水平的综合服务枢纽和社会管理服务创新试验区，打造粤港澳全面合作示范区。
-/

/- 战略定位。将优质生活圈、新型城市化、现代产业、综合枢纽、社会管理服务创新及全面合作示范分别纳入战略定位。 -/
def strategicPositioningRule (qualityLiving urbanization producerServices advancedHub socialInnovation cooperation : Bool) : Bool := qualityLiving && urbanization && producerServices && advancedHub && socialInnovation && cooperation

theorem strategicPositioning (qualityLiving urbanization producerServices advancedHub socialInnovation cooperation : Bool) : strategicPositioningRule qualityLiving urbanization producerServices advancedHub socialInnovation cooperation = true ↔ qualityLiving = true ∧ urbanization = true ∧ producerServices = true ∧ advancedHub = true ∧ socialInnovation = true ∧ cooperation = true := by
  simp [strategicPositioningRule, Bool.and_eq_true, and_assoc]

example : strategicPositioningRule true true true true true true = true := by decide
example : strategicPositioningRule true true true true true false = false := by decide

/- 原文
第四十九条　南沙新区在市级行政审批管理权限范围内对企业实行行政审批零收费制度，但资源补偿、环境保护和国际对等类行政事业性收费除外。
-/

/- 企业行政审批收费。在市级审批权限内对企业实行零收费，资源补偿、环境保护和国际对等类行政事业性收费除外。 -/
def enterpriseZeroFeeRule (enterprise municipalApproval notResourceCompensation notEnvironmentalProtection notInternationalReciprocity : Bool) : Bool := enterprise && municipalApproval && notResourceCompensation && notEnvironmentalProtection && notInternationalReciprocity

theorem enterpriseZeroFee (enterprise municipalApproval notResourceCompensation notEnvironmentalProtection notInternationalReciprocity : Bool) : enterpriseZeroFeeRule enterprise municipalApproval notResourceCompensation notEnvironmentalProtection notInternationalReciprocity = true ↔ enterprise = true ∧ municipalApproval = true ∧ notResourceCompensation = true ∧ notEnvironmentalProtection = true ∧ notInternationalReciprocity = true := by
  simp [enterpriseZeroFeeRule, Bool.and_eq_true, and_assoc]

example : enterpriseZeroFeeRule true true true true true = true := by decide
example : enterpriseZeroFeeRule true true true true false = false := by decide

/- 原文
第七十五条　市人民政府、南沙新区管理机构应当在本条例的实施细则或者其他规范性文件中，对本条例的"鼓励"、"支持"条款明确具体的鼓励、支持措施，并向社会公布。
-/

/- 实施措施与公布。市人民政府、管理机构应在实施细则或其他规范性文件中明确鼓励、支持措施，并公布。 -/
def publishSpecificMeasuresRule (responsibleAuthority implementingRulesOrNormativeDocument specificMeasures publiclyPublished : Bool) : Bool := responsibleAuthority && implementingRulesOrNormativeDocument && specificMeasures && publiclyPublished

theorem publishSpecificMeasures (responsibleAuthority implementingRulesOrNormativeDocument specificMeasures publiclyPublished : Bool) : publishSpecificMeasuresRule responsibleAuthority implementingRulesOrNormativeDocument specificMeasures publiclyPublished = true ↔ responsibleAuthority = true ∧ implementingRulesOrNormativeDocument = true ∧ specificMeasures = true ∧ publiclyPublished = true := by
  simp [publishSpecificMeasuresRule, Bool.and_eq_true, and_assoc]

example : publishSpecificMeasuresRule true true true true = true := by decide
example : publishSpecificMeasuresRule true true true false = false := by decide

/- 原文
第七十六条　南沙新区获得的优惠政策适用于南沙新区范围内的经济技术开发区、保税港区和高新技术产业园区。
-/

/- 优惠政策适用。优惠政策覆盖新区内经开区、保税港区和高新技术产业园区。 -/
def preferentialPolicyCoverageRule (withinNansha economicTech bondedPort highTech : Bool) : Bool := withinNansha && (economicTech || bondedPort || highTech)

theorem preferentialPolicyCoverage (withinNansha economicTech bondedPort highTech : Bool) : preferentialPolicyCoverageRule withinNansha economicTech bondedPort highTech = true ↔ withinNansha = true ∧ (economicTech = true ∨ bondedPort = true ∨ highTech = true) := by
  simp [preferentialPolicyCoverageRule, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : preferentialPolicyCoverageRule true false true false = true := by decide
example : preferentialPolicyCoverageRule false false true false = false := by decide

end LocalLaw.«广东省».«广州市».«广州市南沙新区条例»
