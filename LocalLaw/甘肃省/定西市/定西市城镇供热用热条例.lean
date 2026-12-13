import Std

/- 《定西市城镇供热用热条例》
定西市人民代表大会常务委员会 · 索引公布日 2022-09-29，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
-/

namespace LocalLaw.«甘肃省».«定西市».«定西市城镇供热用热条例»

/- 原文
第六条　供热应积极推广先进技术、先进工艺、先进设备，提高供热效益。鼓励开发和利用地热、太阳能、生物质能等新能源供热。充分利用热电联产、工业余热、天然气等能源供热。
-/

/- 供热效率改进的推广措施。提高供热效益的推广方向包括先进技术、先进工艺和先进设备。 -/
def heatingImprovementPromotionRule (technology process equipment : Bool) : Bool :=
  technology && process && equipment

theorem heatingImprovementPromotion : heatingImprovementPromotionRule true true true = true := by decide

example : heatingImprovementPromotionRule true true true = true := by decide
example : heatingImprovementPromotionRule true false true = false := by decide

/- 原文
第十条　已经建成使用的二次换热及供热管网等共用供热设施设备，未交付供热经营企业的，在本条例实施后六个月内，由住房城乡建设主管部门牵头，建设单位与供热经营企业参与共同进行查验，查验合格后由建设单位向供热经营企业移交设施和相关资料，供热经营企业负责运行、管理、维护、维修。
-/

/- 既有共用供热设施六个月内组织查验。对于已建成使用而尚未交付的共用设施，由住建主管部门牵头、建设单位和供热企业参与，在施行后六个月内共同查验。 -/
def jointHeatingInspectionRule (withinSixMonths authorityLeads builderParticipates operatorParticipates : Bool) : Bool :=
  withinSixMonths && authorityLeads && builderParticipates && operatorParticipates

theorem jointHeatingInspection : jointHeatingInspectionRule true true true true = true := by decide

example : jointHeatingInspectionRule true true true true = true := by decide
example : jointHeatingInspectionRule true true true false = false := by decide

end LocalLaw.«甘肃省».«定西市».«定西市城镇供热用热条例»
