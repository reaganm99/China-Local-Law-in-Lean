import Std

/- 《延安市海绵城市建设管理条例》
延安市人民代表大会常务委员会 · 索引公布日 2024-10-09，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
-/

namespace LocalLaw.«陕西省».«延安市».«延安市海绵城市建设管理条例»

/- 原文
第十条　建设项目有下列情形的，对其海绵城市建设管控指标不作强制性要求：
（一）位于容易发生滑坡、崩塌、泥石流、地面塌陷等地质条件不适宜进行海绵城市建设区域的；
（二）石油化工生产基地、加油站、大量生产或者使用重金属企业、垃圾填埋场、综合性医院、传染病医院、危险化学品仓储区等因水污染防治需要，无法进行海绵城市建设的；
（三）属于桥梁、隧道、照明、保密工程、应急抢险、临时建筑、河道清淤、文物保护、通讯设施等工程类型的；
（四）对已有建筑物进行翻新、改建等不涉及室外工程的；
（五）其他因场地条件、项目类型等制约因素无法进行海绵城市建设的。
-/

/- 既有建筑翻新改建的指标豁免。已有建筑物翻新或改建等不涉及室外工程的，其海绵城市建设管控指标不作强制性要求。 -/
def existingBuildingIndoorExemptionRule (existingBuilding : Bool) (renovation : Bool) (alteration : Bool) (outdoorWork : Bool) : Bool :=
  existingBuilding && (renovation || alteration) && !outdoorWork

theorem existingBuildingIndoorExemption : existingBuildingIndoorExemptionRule true false true false = true := by decide

example : existingBuildingIndoorExemptionRule true true false false = true := by decide
example : existingBuildingIndoorExemptionRule true true false true = false := by decide

/- 原文
第十五条　政府投资建设的海绵城市设施由相关部门运营维护，或者采取政府购买服务等方式引进专业运营维护单位。
社会投资建设的海绵城市设施由所有权人或者其委托单位运营维护。
通过特许经营、政府与社会资本合作等投资模式建设的海绵城市设施，按照合同约定运营维护。
运营维护单位不明确的，按照“谁使用、谁维护”的原则确定运营维护主体。
-/

/- 社会投资建设设施的运营维护。社会投资建设的海绵城市设施由所有权人或其委托单位运营维护。 -/
def privateInvestmentMaintenanceRule (privateInvestment : Bool) (owner : Bool) (ownerDelegate : Bool) : Bool :=
  !privateInvestment || owner || ownerDelegate

theorem privateInvestmentMaintenance : privateInvestmentMaintenanceRule true false true = true := by decide

example : privateInvestmentMaintenanceRule true true false = true := by decide
example : privateInvestmentMaintenanceRule true false false = false := by decide

/- 原文
第十九条　禁止向海绵城市设施排放、倾倒易堵塞物以及易燃易爆、有毒有害、易腐蚀性物质等危害海绵城市设施的行为。
-/

/- 海绵城市设施防堵塞。禁止向海绵城市设施排放或倾倒易堵塞物。 -/
def spongeFacilityCloggingProhibitionRule (intoFacility : Bool) (cloggingMaterial : Bool) (discharges : Bool) (dumps : Bool) : Bool :=
  intoFacility && cloggingMaterial && (discharges || dumps)

theorem spongeFacilityCloggingProhibition : spongeFacilityCloggingProhibitionRule true true false true = true := by decide

example : spongeFacilityCloggingProhibitionRule true true true false = true := by decide
example : spongeFacilityCloggingProhibitionRule false true true false = false := by decide

end LocalLaw.«陕西省».«延安市».«延安市海绵城市建设管理条例»
