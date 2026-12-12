import Std

/- 《宁波市人民调解条例》
宁波市人民代表大会常务委员会 · 索引公布日 2015-04-13
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市人民调解条例»

/- 原文
第十七条　人民调解委员会受理公民、法人、其他社会组织之间涉及民事权利义务争议的各类民间纠纷，但法律、法规规定只能由专门机关管辖受理或者禁止采用人民调解方式解决的纠纷除外。
-/

/- 民间纠纷的受理范围。民事权利义务纠纷属于受理范围，但法定专属管辖或者法定禁止人民调解时除外 -/
def disputeWithinAcceptanceScope
    (civilDispute amongListedParties exclusiveJurisdiction mediationProhibited : Bool) : Bool :=
  civilDispute && amongListedParties && !exclusiveJurisdiction && !mediationProhibited

theorem statutoryExceptionExcludesAcceptance
    (civilDispute amongListedParties exclusiveJurisdiction mediationProhibited : Bool)
    (h : exclusiveJurisdiction = true ∨ mediationProhibited = true) :
    disputeWithinAcceptanceScope civilDispute amongListedParties
      exclusiveJurisdiction mediationProhibited = false := by
  rcases h with h | h
  · simp [disputeWithinAcceptanceScope, h]
  · simp [disputeWithinAcceptanceScope, h]

example : disputeWithinAcceptanceScope true true false false = true := by decide
example : disputeWithinAcceptanceScope true true true false = false := by decide
example : disputeWithinAcceptanceScope true true false true = false := by decide
example : disputeWithinAcceptanceScope true false false false = false := by decide

/- 原文
第二十九条　民政部门应当为因调解工作致伤致残、生活发生困难且符合救助条件的人民调解员提供生活救助；对在人民调解工作岗位上牺牲的人民调解员的配偶、子女按国家规定给予抚恤和优待。
-/

/- 第一分句，因调解工作致伤致残的人民调解员生活救助。人民调解员因调解工作致伤致残、生活发生困难且符合救助条件的，民政部门应提供生活救助 -/
def mediatorLivingReliefRequired
    (peopleMediator mediationWorkHarm livingHardship meetsReliefConditions : Bool) : Bool :=
  peopleMediator && mediationWorkHarm && livingHardship && meetsReliefConditions

theorem reliefRequiresWorkRelatedHarm (mediationWorkHarm : Bool) :
    mediatorLivingReliefRequired true mediationWorkHarm true true = mediationWorkHarm := by
  simp [mediatorLivingReliefRequired]

example : mediatorLivingReliefRequired true true true true = true := by decide
example : mediatorLivingReliefRequired true false true true = false := by decide
example : mediatorLivingReliefRequired true true false true = false := by decide
example : mediatorLivingReliefRequired true true true false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市人民调解条例»
