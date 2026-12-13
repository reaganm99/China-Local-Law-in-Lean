import Std

/- 《长沙市爱国卫生工作若干规定》
长沙市人民代表大会常务委员会 · 索引公布日 2023-12-21，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfce57d943e56
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市爱国卫生工作若干规定»

/- 原文
第十三条　本市行政区域内生活垃圾管理、市容环境卫生管理、病媒生物预防控制、饮用水安全保障、养犬管理等与爱国卫生有关的其他工作，按照相关法律法规规章执行。
-/

/- 本市相关爱国卫生工作的规范转引。对生活垃圾管理、市容环境卫生管理、饮用水安全保障、养犬管理等相关工作的执行转引法律法规规章。 -/
inductive RelatedWork where
  | householdWaste | citySanitation | drinkingWaterSafety | dogManagement
  | other (relatedToPatrioticHealth : Bool)

def refersWorkToRelevantRules (insideCity : Bool) (work : RelatedWork) : Bool :=
  insideCity && match work with
  | .householdWaste | .citySanitation | .drinkingWaterSafety | .dogManagement => true
  | .other related => related

theorem referralRequiresLocalJurisdiction (work : RelatedWork) :
    refersWorkToRelevantRules false work = false := by
  cases work <;> rfl

example : refersWorkToRelevantRules true .dogManagement = true := by decide
example : refersWorkToRelevantRules true (.other false) = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市爱国卫生工作若干规定»
