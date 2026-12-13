import Std

/- 《天津市控制吸烟条例》
天津市人民代表大会常务委员会 · 索引公布日 2012-03-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
-/

namespace LocalLaw.«天津市».«本级».«天津市控制吸烟条例»

/- 原文
第九条　在各类公务和大型公共活动中不吸烟、不备烟、不敬烟。
-/

/- 公务及大型公共活动控烟。公务和大型公共活动不吸烟不备烟不敬烟 -/
def publicEventsTobaccoRule (officialEvent largePublicEvent smokes providesTobacco offersTobacco : Bool) : Bool :=
  (officialEvent || largePublicEvent) && (smokes || providesTobacco || offersTobacco)

theorem publicEventsTobaccoRuleBoundary :
    publicEventsTobaccoRule true true true true true = true ∧ publicEventsTobaccoRule false false true true true = false := by decide

example : publicEventsTobaccoRule true true true true true = true := by decide
example : publicEventsTobaccoRule false false true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市控制吸烟条例»
