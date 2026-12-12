import Std

/- 《浙江省可再生能源开发利用促进条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
-/

namespace LocalLaw.«浙江省».«本级».«浙江省可再生能源开发利用促进条例»

/- 原文
第七条　县级以上人民政府可再生能源综合管理部门应当会同有关部门和机构，按照国家有关技术规范和要求，对本行政区域内可再生能源资源进行调查。
有关部门和机构应当提供可再生能源资源调查所需的资料与信息。
可再生能源资源的调查结果应当公布。但是，国家规定需要保密的内容除外。
-/

/- 县级以上行政区域内的可再生能源资源调查结果。调查结果应当公布，但国家规定需要保密的内容除外。 -/
def surveyPublicationRequired (isSurveyResult nationalSecrecy : Bool) : Bool :=
  isSurveyResult && !nationalSecrecy

theorem nationalSecrecyExemptsPublication (isSurveyResult : Bool) :
    surveyPublicationRequired isSurveyResult true = false := by
  cases isSurveyResult <;> rfl

example : surveyPublicationRequired true false = true := rfl
example : surveyPublicationRequired true true = false := rfl
example : surveyPublicationRequired false false = false := rfl

/- 原文
第三十一条　设区的市、县（市）行政区域内可再生能源的开发利用量，超过上级人民政府核定的部分，按照规定不计入该行政区域的能源消费总量考核控制指标。
-/

/- 设区市及县（市）可再生能源开发利用量的能源消费总量考核。符合条文行政区域范围时，按规定排除超过上级人民政府核定量的部分。 -/
inductive EnergyRegion where
  | districtedCity | countyOrCountyCity | other

def excludedEnergy (region : EnergyRegion) (used quota : Nat) : Nat :=
  match region with
  | .districtedCity | .countyOrCountyCity => used - quota
  | .other => 0

theorem noExclusionWithinQuota (region : EnergyRegion) (used quota : Nat)
    (h : used ≤ quota) : excludedEnergy region used quota = 0 := by
  cases region
  · exact Nat.sub_eq_zero_of_le h
  · exact Nat.sub_eq_zero_of_le h
  · rfl

example : excludedEnergy .districtedCity 120 100 = 20 := rfl
example : excludedEnergy .countyOrCountyCity 80 100 = 0 := rfl
example : excludedEnergy .other 120 100 = 0 := rfl

end LocalLaw.«浙江省».«本级».«浙江省可再生能源开发利用促进条例»
