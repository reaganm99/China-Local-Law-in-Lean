import Std

/- 《抚顺市城市供水用水管理条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2016-03-23，施行日 2016-07-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市城市供水用水管理条例»

/- 原文
第十六条　供水设施包括城市供水企业管理的引水渠道、泵站、净水设施、输配水管网、进户水表、公用给水站等公共供水设施和用户自建的与公共供水管道连接的地下水池、水箱、水塔、水泵机组、管道等供水设施。
-/

/- 用户自建设施纳入供水设施范围。用户自建且与公共供水管道连接的供水设施纳入本条列明范围 -/
def userBuiltFacilityCovered (isSupplyFacility userBuilt connectedToPublicPipe : Bool) : Bool :=
  isSupplyFacility && userBuilt && connectedToPublicPipe

theorem userBuiltFacilityRequiresConnection (facility userBuilt connected : Bool) :
    userBuiltFacilityCovered facility userBuilt connected = true ↔
      (facility = true ∧ userBuilt = true) ∧ connected = true := by
  simp [userBuiltFacilityCovered, Bool.and_eq_true]

example : userBuiltFacilityCovered true true true = true := by decide
example : userBuiltFacilityCovered true true false = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市城市供水用水管理条例»
