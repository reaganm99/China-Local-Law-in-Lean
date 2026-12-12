import Std

/- 《无锡市外送快餐卫生管理规定》
无锡市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612884de373cdf
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市外送快餐卫生管理规定»

/- 原文
第五条　外送快餐生产经营实行卫生责任告知与承诺制度。
食品药品监督管理部门应当在外送快餐生产经营者申请集体用餐配送食品经营许可时，以书面形式告知其在生产经营活动中必须遵守的相关法律法规；外送快餐生产经营者应当对其所供外送快餐的卫生安全向食品药品监督管理部门作出书面承诺。
-/

/- 集体用餐配送食品经营许可申请阶段的书面告知。外送快餐生产经营者申请集体用餐配送食品经营许可时，食品药品监督管理部门应书面告知生产经营中必须遵守的相关法律法规。 -/
def noticeRequirementMet
    (deliveryOperator appliesForGroupMealLicence written coversApplicableRules : Bool) : Bool :=
  !(deliveryOperator && appliesForGroupMealLicence) || (written && coversApplicableRules)

theorem oralNoticeInsufficientForCoveredApplication :
    noticeRequirementMet true true false true = false := by decide

example : noticeRequirementMet true true true true = true := by decide
example : noticeRequirementMet true true true false = false := by decide

/- 原文
第十五条　外送快餐必须在其运输包装的显著位置标出品名、生产单位及地址、生产日期及时间、保质期限、保存条件和食用方法等，不得含有虚假内容。
-/

/- 外送快餐运输包装标识。运输包装须在显著位置标出条文列示的信息，且标识不得含有虚假内容。 -/
def meetsListedPackageLabelRequirements
    (prominent name producerAndAddress productionDateAndTime shelfLife
      storageConditions consumptionInstructions containsFalseContent : Bool) : Bool :=
  prominent && name && producerAndAddress && productionDateAndTime && shelfLife &&
    storageConditions && consumptionInstructions && !containsFalseContent

theorem falseContentDefeatsPackageLabelCompliance :
    meetsListedPackageLabelRequirements true true true true true true true true = false := by decide

example :
    meetsListedPackageLabelRequirements true true true true true true true false = true := by decide
example :
    meetsListedPackageLabelRequirements false true true true true true true false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市外送快餐卫生管理规定»
