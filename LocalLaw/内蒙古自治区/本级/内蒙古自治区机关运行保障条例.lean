import Std

/- 《内蒙古自治区机关运行保障条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区机关运行保障条例»

/- 原文
第二十四条　旗县级以上负责机关事务管理的机构在同级节能管理部门的指导下，制定并组织实施公共机构节能规划、制度，负责本级机关节能的监督管理，推进、指导、协调和监督下级机关节能工作。
-/

/- 公共机构节能管理职责。旗县级以上机关事务管理机构在同级节能管理部门指导下，制定并组织实施公共机构节能规划和制度，并履行本级和下级机关节能管理职责。 -/
def fulfillsArticle24 (countyLevelOrAbove managesAgencyAffairs sameLevelGuidance : Bool)
    (formulatesPlanAndRules implementsPlanAndRules supervisesOwnLevel
      advancesGuidesCoordinatesAndSupervisesLowerLevels : Bool) : Bool :=
  !(countyLevelOrAbove && managesAgencyAffairs) ||
    (sameLevelGuidance && formulatesPlanAndRules && implementsPlanAndRules &&
      supervisesOwnLevel && advancesGuidesCoordinatesAndSupervisesLowerLevels)

theorem article24_formulation_without_implementation_insufficient
    (guidance ownLevel lowerLevels : Bool) :
    fulfillsArticle24 true true guidance true false ownLevel lowerLevels = false := by
  cases guidance <;> rfl

example : fulfillsArticle24 true true true true true true true = true := by decide
example : fulfillsArticle24 true true true true true true false = false := by decide

/- 原文
第四十条　机关运行保障工作有关事项依法向社会公开，自觉接受公众监督。
-/

/- 机关运行保障工作公开与监督。机关运行保障工作有关事项应依法向社会公开，并自觉接受公众监督。 -/
def fulfillsArticle40 (concernsAgencyOperationsSupport disclosedAsRequiredByLaw
    acceptsPublicOversight : Bool) : Bool :=
  !concernsAgencyOperationsSupport || (disclosedAsRequiredByLaw && acceptsPublicOversight)

theorem article40_disclosure_without_public_oversight_insufficient :
    fulfillsArticle40 true true false = false := by decide

example : fulfillsArticle40 true true true = true := by decide
example : fulfillsArticle40 true false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区机关运行保障条例»
