import Std

/- 《铁岭市人民代表大会及其常务委员会立法条例》
铁岭市人民代表大会 · 索引公布日 2024-08-12，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
-/

namespace LocalLaw.«辽宁省».«铁岭市».«铁岭市人民代表大会及其常务委员会立法条例»

/- 原文
第十七条　有下列情形之一的项目，一般不列入年度立法计划：
（一）相应的法律、行政法规、省地方性法规正在制定或者修改，即将出台的，或者相关管理体制即将发生变化的；
（二）制定属于实施性的地方性法规，相应的法律、行政法规、省地方性法规实施不满一年的，但法律、行政法规、省地方性法规有特殊要求的除外；
（三）通过制定政府规章能够有效规范的；
（四）其他不宜列入的情形。
-/

/- 年度立法计划第二项。属实施性地方性法规且相应上位规范实施不满一年时，一般不列入年度立法计划，上位规范有特殊要求的除外。 -/
def recentLawGround (implementing : Bool) (months : Nat) (specialRequirement : Bool) : Prop :=
  implementing = true ∧ months < 12 ∧ specialRequirement = false

theorem specialRequirementExcludesRecentLawGround (months : Nat) (specialRequirement : Bool)
    (h : months < 12) :
    recentLawGround true months specialRequirement ↔ specialRequirement = false :=
  ⟨fun ground => ground.2.2, fun ordinary => ⟨rfl, h, ordinary⟩⟩

example : recentLawGround true 11 false := by
  unfold recentLawGround
  decide

example : ¬ recentLawGround true 11 true := by
  unfold recentLawGround
  decide

example : ¬ recentLawGround true 12 false := by
  unfold recentLawGround
  decide

/- 原文
第六十九条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该法规，可以按照法定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。
-/

/- 法规案表决未通过后的重新提出。全体会议表决未通过且提案人认为必须制定的法规案，可依法重新提出。原在市人民代表大会未获通过的，重新提出后应提请市人民代表大会审议决定。 -/
inductive VotingBody where
  | assembly
  | standingCommittee
  deriving DecidableEq

def mayResubmit (failedFullVote necessary followsProcedure : Bool) : Prop :=
  failedFullVote = true ∧ necessary = true ∧ followsProcedure = true

def mustReferToAssembly (body : VotingBody)
    (failedFullVote necessary followsProcedure resubmitted : Bool) : Prop :=
  mayResubmit failedFullVote necessary followsProcedure ∧ resubmitted = true ∧
    body = .assembly

theorem renewedAssemblyBillGoesToAssembly (body : VotingBody)
    (failedFullVote necessary followsProcedure : Bool)
    (h : mayResubmit failedFullVote necessary followsProcedure) :
    mustReferToAssembly body failedFullVote necessary followsProcedure true ↔
      body = .assembly :=
  ⟨fun referral => referral.2.2, fun assembly => ⟨h, rfl, assembly⟩⟩

example : mustReferToAssembly .assembly true true true true := by
  unfold mustReferToAssembly mayResubmit
  decide

example : ¬ mustReferToAssembly .standingCommittee true true true true := by
  unfold mustReferToAssembly mayResubmit
  decide

example : ¬ mayResubmit true true false := by
  unfold mayResubmit
  decide

end LocalLaw.«辽宁省».«铁岭市».«铁岭市人民代表大会及其常务委员会立法条例»
