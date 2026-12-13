import Std

/- 《宁德市畲族文化保护条例》
宁德市人民代表大会常务委员会 · 索引公布日 2017-05-31，施行日 2017-07-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
-/

namespace LocalLaw.«福建省».«宁德市».«宁德市畲族文化保护条例»

/- 原文
第十七条　对具有重大价值的优秀畲族文化，市、县（市、区）人民政府支持有关单位和个人申报省级、国家级文物保护单位或非物质文化遗产代表性项目。
-/

/- 市、县级人民政府的申报支持。对具有重大价值的优秀畲族文化，支持单位和个人申报省级或国家级文物保护单位或非遗代表性项目 -/
inductive GovernmentLevel where
  | city | county | other

inductive DesignationLevel where
  | provincial | national | other

inductive DesignationKind where
  | protectedCulturalSite | representativeIntangibleHeritage | other

def supportsCulturalDesignation (government : GovernmentLevel) (excellentSheCulture greatValue : Bool)
    (level : DesignationLevel) (kind : DesignationKind) : Bool :=
  match government, level, kind with
  | .other, _, _ | _, .other, _ | _, _, .other => false
  | _, _, _ => excellentSheCulture && greatValue

theorem citySupportsNationalHeritageApplication :
    supportsCulturalDesignation .city true true .national .representativeIntangibleHeritage = true := rfl

example : supportsCulturalDesignation .county true true .provincial .protectedCulturalSite = true := by decide
example : supportsCulturalDesignation .city true false .national .representativeIntangibleHeritage = false := by decide

end LocalLaw.«福建省».«宁德市».«宁德市畲族文化保护条例»
