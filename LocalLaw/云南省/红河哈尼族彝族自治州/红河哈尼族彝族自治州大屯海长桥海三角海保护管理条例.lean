import Std

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
红河哈尼族彝族自治州人民代表大会常务委员会 · 索引公布日 2019-12-12，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
-/

namespace LocalLaw.«云南省».«红河哈尼族彝族自治州».«红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例»

/- 原文
第十二条　州人民政府及其有关部门组织编制涉及三海的城乡规划、土地利用规划和有关专项规划时，应当对三海流域的环境影响作出专项说明。
保护管理范围内的建设项目应当依法进行环境影响评价。
-/

/- 建设项目环境影响评价。保护管理范围内的建设项目应当依法进行环境影响评价 -/
def projectAssessmentRequired (inManagementArea constructionProject : Bool) : Bool :=
  inManagementArea && constructionProject

theorem outsideOrNonProjectHasNoAssessmentDuty (inArea project : Bool)
    (outsideScope : inArea = false ∨ project = false) :
    projectAssessmentRequired inArea project = false := by
  rcases outsideScope with h | h <;> simp [projectAssessmentRequired, h]

example : projectAssessmentRequired true true = true := by decide
example : projectAssessmentRequired false true = false := by decide
example : projectAssessmentRequired true false = false := by decide

/- 原文
第十三条　州人民政府应当加强对三海的保护管理。一级保护区内不得新建、改建、扩建与三海保护管理无关的建筑物、构筑物。经州级以上人民政府批准的建设项目除外。
一级保护区内已经建成的与三海保护管理无关的建筑物、构筑物，确需拆除的，由州人民政府依法予以拆除。
-/

/- 一级保护区建设限制。一级保护区内禁止新建、改建、扩建与保护管理无关的建筑物、构筑物，州级以上人民政府批准的建设项目除外 -/
def primaryZoneConstructionProhibited
    (inPrimaryZone coveredConstruction unrelatedToProtection approvedByPrefectureOrAbove : Bool) :
    Bool :=
  inPrimaryZone && coveredConstruction && unrelatedToProtection && !approvedByPrefectureOrAbove

theorem approvalExemptsPrimaryZoneConstruction (inZone construction unrelated : Bool) :
    primaryZoneConstructionProhibited inZone construction unrelated true = false := by
  simp [primaryZoneConstructionProhibited]

example : primaryZoneConstructionProhibited true true true false = true := by decide
example : primaryZoneConstructionProhibited true true true true = false := by decide
example : primaryZoneConstructionProhibited true true false false = false := by decide

end LocalLaw.«云南省».«红河哈尼族彝族自治州».«红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例»


/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
红河哈尼族彝族自治州人民代表大会常务委员会 · 索引公布日 2019-12-12，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
-/

namespace LocalLaw.«云南省».«红河哈尼族彝族自治州».«红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例».Extra2

/- 原文
第二条　本条例所称的大屯海（含中海）、长桥海、三角海（以下简称三海）是蒙自市、个旧市、开远市行政区域内具有生产用水功能和自然生态特性的高原湖泊。
-/

/- 全文。三海指大屯海（含中海）、长桥海及三角海。 -/
def threeLakes2 : List String := ["大屯海", "中海", "长桥海", "三角海"]
def isNamedLake2 (name : String) : Bool := threeLakes2.contains name
theorem middleLakeIncluded2 : isNamedLake2 "中海" = true := by decide
example : isNamedLake2 "长桥海" = true := by decide
example : isNamedLake2 "异龙湖" = false := by decide

/- 原文
第四条　三海水质以《地表水环境质量标准》（GB3838---2002）III类为目标，科学治理，改善、提高水质。
-/

/- 全文。三海水质治理以GB3838—2002第III类为目标。 -/
def matchesWaterQualityTarget4 (standardNumber targetClass : Nat) : Bool :=
  decide (standardNumber = 3838 ∧ targetClass = 3)
theorem waterTargetIII4 : matchesWaterQualityTarget4 3838 3 = true := by decide
example : matchesWaterQualityTarget4 3838 3 = true := by decide
example : matchesWaterQualityTarget4 3838 4 = false := by decide

end LocalLaw.«云南省».«红河哈尼族彝族自治州».«红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例».Extra2
