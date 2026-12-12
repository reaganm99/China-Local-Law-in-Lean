import Std

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
阿坝藏族羌族自治州人民代表大会常务委员会 · 索引公布日 2023-04-03，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
-/

namespace LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州红色资源保护传承条例»

/- 原文
第十一条　自治州实行红色资源名录制度。
红色资源名录应当载明红色资源的名称、类型、产权归属、文化内涵、历史价值、保护责任人。对红色资源中的遗址、遗迹以及英雄烈士纪念设施和其他纪念设施等，还应当载明地理坐标、海拔高程、保护范围以及相应的界址地形图等内容。
-/

/- 红色资源名录字段。名录须载明六项基本信息。遗址、遗迹及纪念设施等另须载明地理坐标、海拔、保护范围与界址地形图。 -/
structure RegisterFields where
  namePresent : Bool
  typePresent : Bool
  ownershipPresent : Bool
  culturalMeaningPresent : Bool
  historicalValuePresent : Bool
  custodianPresent : Bool
  coordinatesPresent : Bool
  altitudePresent : Bool
  protectionAreaPresent : Bool
  boundaryMapPresent : Bool

def registerEntryComplete (needsSiteDetails : Bool) (fields : RegisterFields) : Bool :=
  fields.namePresent && fields.typePresent && fields.ownershipPresent &&
    fields.culturalMeaningPresent && fields.historicalValuePresent && fields.custodianPresent &&
    (!needsSiteDetails || (fields.coordinatesPresent && fields.altitudePresent &&
      fields.protectionAreaPresent && fields.boundaryMapPresent))

theorem specialEntryWithoutBoundaryMapIncomplete (fields : RegisterFields)
    (missingMap : fields.boundaryMapPresent = false) :
    registerEntryComplete true fields = false := by
  simp [registerEntryComplete, missingMap]

example : registerEntryComplete true ⟨true, true, true, true, true, true, true, true, true, true⟩ = true := by decide
example : registerEntryComplete true ⟨true, true, true, true, true, true, true, true, true, false⟩ = false := by decide
example : registerEntryComplete false ⟨true, true, true, true, true, true, false, false, false, false⟩ = true := by decide

/- 原文
第十六条　列入名录的不可移动红色资源，应当由核定公布的自治州、县（市）人民政府设置保护标识。保护标识应当在名录公布之日起六个月内设置。
列入名录的可移动红色资源应当登记建档、妥善管理。
-/

/- 列入名录的不可移动红色资源保护标识。核定公布的自治州或县（市）人民政府应在名录公布之日起六个月内设置保护标识。以依法计算的设置日期是否超过期限建模。 -/
def article16MarkerSatisfied (listed immovable setByPublishingGovernment withinSixMonths : Bool) : Bool :=
  !(listed && immovable) || (setByPublishingGovernment && withinSixMonths)

theorem lateMarkerFailsArticle16 (setByPublishingGovernment : Bool) :
    article16MarkerSatisfied true true setByPublishingGovernment false = false := by
  simp [article16MarkerSatisfied]

example : article16MarkerSatisfied true true true true = true := by decide
example : article16MarkerSatisfied true true false true = false := by decide
example : article16MarkerSatisfied true false false false = true := by decide

end LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州红色资源保护传承条例»
