import Std

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
江苏省人民代表大会常务委员会 · 索引公布日 2004-04-16，施行日 2004-05-01
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
-/

namespace LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国集会游行示威法》办法»

/- 原文
第六条　举行集会、游行、示威必须向主管机关提出申请并获得许可。依照《中华人民共和国集会游行示威法》第七条规定不需申请的除外。
-/

/- 活动申请和许可的一般条件。依法免于申请的活动满足本条程序条件，其余活动须同时提出申请并获得许可。 -/
def ApplicationCondition (exempt applied permitted : Prop) : Prop :=
  exempt ∨ (applied ∧ permitted)

theorem withoutApplicationNeedsExemption (exempt permitted : Prop) :
    ApplicationCondition exempt False permitted ↔ exempt := by
  simp [ApplicationCondition]

example : ApplicationCondition True False False := Or.inl True.intro
example : ¬ ApplicationCondition False True False := by
  simp [ApplicationCondition]

/- 原文
第八条　举行集会、游行、示威，必须有负责人，负责人为两人以上的，应当确定一人为主要负责人。
-/

/- 活动负责人及主要负责人。须有负责人，负责人达到两人时须确定一人为主要负责人。 -/
def LeadershipCondition (leaders designatedPrincipals : Nat) : Prop :=
  0 < leaders ∧ (2 ≤ leaders → designatedPrincipals = 1)

theorem multipleLeadersWithOnePrincipal (leaders : Nat)
    (multiple : 2 ≤ leaders) : LeadershipCondition leaders 1 :=
  ⟨Nat.lt_of_lt_of_le (by decide : 0 < 2) multiple, fun _ => rfl⟩

example : LeadershipCondition 2 1 := multipleLeadersWithOnePrincipal 2 (by decide)
example : ¬ LeadershipCondition 2 0 := by
  unfold LeadershipCondition
  decide

end LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国集会游行示威法》办法»
