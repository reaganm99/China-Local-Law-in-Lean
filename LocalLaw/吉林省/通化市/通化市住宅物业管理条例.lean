import Std

/- 《通化市住宅物业管理条例》
通化市人民代表大会常务委员会 · 索引公布日 2026-03-25，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
-/

namespace LocalLaw.«吉林省».«通化市».«通化市住宅物业管理条例»

/- 原文
第三十八条　通过招投标方式选聘物业服务人，评标委员会应当由招标人代表和物业管理方面的专家组成，成员为五人以上的单数，其中招标人代表以外的物业管理方面的专家不得少于成员总数的三分之二，与投标人有利害关系的人，不得进入相关项目的评标委员会。
-/

/- 通过招投标方式选聘物业服务人时的评标委员会组成。成员仅由招标人代表和物业管理专家组成，总数为五人以上的单数，招标人代表以外的物业管理专家至少占三分之二，且成员均与投标人无利害关系。 -/
def committeeCompliant (members outsideExperts : Nat)
    (eligibleCategories noConflict : Bool) : Prop :=
  eligibleCategories = true ∧ noConflict = true ∧
    5 ≤ members ∧ members % 2 = 1 ∧ 2 * members ≤ 3 * outsideExperts

theorem committee_invalid_below_expert_ratio
    (members outsideExperts : Nat) (eligibleCategories noConflict : Bool)
    (shortfall : 3 * outsideExperts < 2 * members) :
    ¬ committeeCompliant members outsideExperts eligibleCategories noConflict := by
  intro compliant
  exact Nat.not_lt_of_ge compliant.2.2.2.2 shortfall

example : committeeCompliant 5 4 true true := by
  unfold committeeCompliant
  decide

example : ¬ committeeCompliant 5 3 true true := by
  apply committee_invalid_below_expert_ratio
  decide

end LocalLaw.«吉林省».«通化市».«通化市住宅物业管理条例»
