import Std

/- 《新疆维吾尔自治区非公有制企业工会条例》
新疆维吾尔自治区人民代表大会常务委员会 · 施行日 2001-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区非公有制企业工会条例»

/- 原文
第八条　企业工会会员人数在25人以上的应当建立工会委员会和工会经费审查委员会。不足25人的，可以选举组织员１人，组织会员开展活动，或者由上级工会按照区域或行业组成联合工会委员会。
-/

/- 企业工会达到法定人数时的组织设置。工会会员人数达到25人时，工会委员会和工会经费审查委员会应同时设立。 -/
def UnionCommitteesSatisfied (members : Nat) (unionCommittee auditCommittee : Prop) : Prop :=
  25 ≤ members → unionCommittee ∧ auditCommittee

theorem unionCommitteesAtThreshold (members : Nat) (unionCommittee auditCommittee : Prop)
    (threshold : 25 ≤ members)
    (compliance : UnionCommitteesSatisfied members unionCommittee auditCommittee) :
    unionCommittee ∧ auditCommittee :=
  compliance threshold

example : UnionCommitteesSatisfied 25 True True := fun _ => ⟨trivial, trivial⟩
example : ¬ UnionCommitteesSatisfied 25 True False := fun h => (h (by decide)).2

/- 原文
第十条　企业女劳动者人数在25人以上的，设立工会女工委员会，女工委员会主任由工会女性负责人兼任，不足25人的设女工委员１人，依法维护女工利益。
-/

/- 企业工会的女工代表机构设置。女劳动者达到25人时设女工委员会，由工会女性负责人兼任主任。人数不足25人时设一名女工委员。 -/
def WomenRepresentationSatisfied (workers : Nat)
    (committee chairIsWomanUnionLeader : Prop) (representatives : Nat) : Prop :=
  if 25 ≤ workers then committee ∧ chairIsWomanUnionLeader else representatives = 1

theorem womenCommitteeAtThreshold (workers representatives : Nat)
    (committee chairIsWomanUnionLeader : Prop) (threshold : 25 ≤ workers)
    (compliance : WomenRepresentationSatisfied workers committee chairIsWomanUnionLeader representatives) :
    committee ∧ chairIsWomanUnionLeader := by
  simpa [WomenRepresentationSatisfied, threshold] using compliance

example : WomenRepresentationSatisfied 24 False False 1 := by
  simp [WomenRepresentationSatisfied]
example : ¬ WomenRepresentationSatisfied 25 True False 1 := by
  simp [WomenRepresentationSatisfied]

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区非公有制企业工会条例»
