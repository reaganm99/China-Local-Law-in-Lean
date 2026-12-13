import Std

/- 《沈阳市民用建筑节能条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2009-03-02
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市民用建筑节能条例»

/- 原文
第一条　根据《中华人民共和国节约能源法》、国务院《民用建筑节能条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 制定依据。记录条文明列的两项制定依据。 -/
def namedBasesPresent (energyConservationLaw civilBuildingEnergyRegulation : Bool) : Bool :=
  energyConservationLaw && civilBuildingEnergyRegulation

theorem NamedBasesPresent : namedBasesPresent true true = true := by decide

example : namedBasesPresent true true = true := by decide
example : namedBasesPresent true false = false := by decide

/- 原文
第十五条　施工单位应当按照审查合格的施工图设计文件和民用建筑节能施工技术标准施工，不得擅自改变民用建筑节能设计，不得使用不符合施工图设计文件要求的墙体材料、保温材料、门窗、采暖制冷系统和照明设备等。
-/

/- 施工单位。施工须遵循审查合格的图纸及技术标准，并使用合规材料设备且不得擅改设计。 -/
def constructionConforms (approvedDrawings technicalStandards materialsConform unauthorizedChange : Bool) : Bool :=
  approvedDrawings && technicalStandards && materialsConform && !unauthorizedChange

theorem ConstructionConforms : constructionConforms true true true false = true := by decide

example : constructionConforms true true true false = true := by decide
example : constructionConforms true true true true = false := by decide

/- 原文
第二十九条　国家机关办公建筑、公共建筑所有权人、使用权人以及其委托的物业服务企业等应当根据能源消耗指标、用能系统特征制定相应的节能运行管理制度和操作规程，定期对建筑物用能系统进行维护、检修、监测及更新置换，保证用能系统的运行符合民用建筑节能强制性标准。
-/

/- 机关办公建筑和公共建筑用能管理。管理主体依据能耗指标和系统特征制定制度及操作规程。 -/
def energyManagementDocumentsReady (consumptionIndicators systemFeatures managementRules procedures : Bool) : Bool :=
  consumptionIndicators && systemFeatures && managementRules && procedures

theorem EnergyManagementDocumentsReady : energyManagementDocumentsReady true true true true = true := by decide

example : energyManagementDocumentsReady true true true true = true := by decide
example : energyManagementDocumentsReady true false true true = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市民用建筑节能条例»
