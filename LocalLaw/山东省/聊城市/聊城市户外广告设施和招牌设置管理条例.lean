import Std

/- 《聊城市户外广告设施和招牌设置管理条例》
聊城市人民代表大会常务委员会 · 索引公布日 2021-12-03，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市户外广告设施和招牌设置管理条例»

/- 原文
第十一条　户外广告设施和招牌的设置应当安全牢固，符合专项规划、设置方案、技术规范和城镇容貌标准等，使之与城乡区域规划功能相适应，与城乡风貌、周边建（构）筑物风格和整体景观相协调，并应当接受城市管理（综合行政执法）部门的指导监督。
-/

/- 户外广告设施与招牌的设置条件。同时检查安全牢固、规划和方案、技术规范、容貌标准、区域规划功能、城乡风貌、周边建构筑物风格、整体景观及接受指导监督。 -/
def installationMeetsRequirements (safeAndStable specialPlan installationPlan technicalStandards appearanceStandards regionalFunction urbanRuralCharacter nearbyStructures overallLandscape acceptsGuidanceAndSupervision : Bool) : Bool :=
  safeAndStable && specialPlan && installationPlan && technicalStandards && appearanceStandards && regionalFunction && urbanRuralCharacter && nearbyStructures && overallLandscape && acceptsGuidanceAndSupervision

theorem installationMeetsRequirements_requires_stability (specialPlan installationPlan technicalStandards appearanceStandards regionalFunction urbanRuralCharacter nearbyStructures overallLandscape acceptsGuidanceAndSupervision : Bool) :
    installationMeetsRequirements false specialPlan installationPlan technicalStandards appearanceStandards regionalFunction urbanRuralCharacter nearbyStructures overallLandscape acceptsGuidanceAndSupervision = false := by
  rfl

example : installationMeetsRequirements true true true true true true true true true true = true := by decide
example : installationMeetsRequirements false true true true true true true true true true = false := by decide

end LocalLaw.«山东省».«聊城市».«聊城市户外广告设施和招牌设置管理条例»
