import Std

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
葫芦岛市人民代表大会 · 索引公布日 2026-07-03，施行日 2026-07-03
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
-/

namespace LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市人民代表大会及其常务委员会立法条例»

/- 原文
第十八条　有下列情形之一的项目，一般不列入年度立法计划：
（一）相应的法律、行政法规、省地方性法规正在制定或者修改，即将出台的，或者相关管理体制即将发生变化的；
（二）制定属于实施性的地方性法规，相应的法律、行政法规、省地方性法规实施不满一年的，但法律、行政法规、省地方性法规有特殊要求的除外；
（三）通过制定政府规章能够有效规范的；
（四）其他不宜列入的情形。
-/

/- 第二项的一般不列入规则。实施性立法对应的上位法实施不满一年时，一般不纳入年度计划，上位法有特殊要求的除外 -/
def youngHigherLawGround (implementing specialRequirement : Bool) (elapsedMonths : Nat) : Prop :=
  implementing = true ∧ elapsedMonths < 12 ∧ specialRequirement = false

theorem oneYearGroundExpires (implementing specialRequirement : Bool) (elapsedMonths : Nat)
    (h : 12 ≤ elapsedMonths) :
    ¬youngHigherLawGround implementing specialRequirement elapsedMonths :=
  fun ground => (Nat.not_lt_of_ge h) ground.2.1

example : youngHigherLawGround true false 11 := by
  unfold youngHigherLawGround
  decide

example : ¬youngHigherLawGround true true 11 := by
  unfold youngHigherLawGround
  decide

example : ¬youngHigherLawGround true false 12 := by
  unfold youngHigherLawGround
  decide

/- 原文
第八十二条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。
-/

/- 未获通过法规案的重新提出。表决未获通过且提案人认为必须制定的，可按规定程序重新提出，市人民代表大会未通过的重新提出后提请其审议决定 -/
inductive FailedVoteBody where
  | assembly | standingCommittee
  deriving DecidableEq

def mayResubmitBill (failedVote proposerDeemsNecessary followingProcedure : Bool) : Bool :=
  failedVote && proposerDeemsNecessary && followingProcedure

def mustReferResubmissionToAssembly (body : FailedVoteBody)
    (failedVote proposerDeemsNecessary followingProcedure actuallyResubmitted : Bool) : Prop :=
  body = .assembly ∧ mayResubmitBill failedVote proposerDeemsNecessary followingProcedure = true
    ∧ actuallyResubmitted = true

theorem assemblyBillReturnsToAssembly (necessary procedure : Bool)
    (h : mayResubmitBill true necessary procedure = true) :
    mustReferResubmissionToAssembly .assembly true necessary procedure true :=
  ⟨rfl, h, rfl⟩

example : mustReferResubmissionToAssembly .assembly true true true true := by
  unfold mustReferResubmissionToAssembly
  decide

example : ¬mustReferResubmissionToAssembly .standingCommittee true true true true := by
  unfold mustReferResubmissionToAssembly
  decide

end LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市人民代表大会及其常务委员会立法条例»
