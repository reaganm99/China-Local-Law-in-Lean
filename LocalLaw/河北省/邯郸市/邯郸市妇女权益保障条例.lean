import Std

/- 《邯郸市妇女权益保障条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2026-04-15，施行日 2026-04-15
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市妇女权益保障条例»

/- 原文
第八条　市、县（市、区）、乡（镇）人民代表大会在换届选举时，妇女代表候选人的比例不得低于候选人总数的百分之二十五，并采取措施逐步提高妇女代表的比例。
居民委员会、村民委员会中应当有适当数量的女性成员。居民代表会议、村民代表会议中妇女代表应当占适当比例。
企业事业单位职工代表大会中的女代表比例应当与本单位的女职工比例相适应。
-/

/- 地方人大换届选举。妇女候选人须占候选人总数至少四分之一 -/
def meetsWomenCandidateQuota (women total : Nat) : Bool :=
  (0 < total) && (women ≤ total) && (total ≤ 4 * women)

theorem women_candidates_meet_quarter_threshold (women total : Nat)
    (h : meetsWomenCandidateQuota women total = true) : total ≤ 4 * women := by
  simp [meetsWomenCandidateQuota] at h
  exact h.2

example : meetsWomenCandidateQuota 3 12 = true := by decide
example : meetsWomenCandidateQuota 3 13 = false := by decide

/- 原文
第十四条　每年3月8日国际劳动妇女节，国家机关、社会团体、企业事业单位和其他组织应当安排妇女放假半天。女职工较多的，可以安排调休。
-/

/- 妇女节半天假与调休。适用组织应安排半天假，女职工较多时可以调休 -/
def womensDayLeaveArranged (halfDay manyWomen adjustedLeave : Bool) : Bool :=
  halfDay || (manyWomen && adjustedLeave)

theorem adjusted_leave_requires_large_staff (manyWomen adjustedLeave : Bool)
    (h : womensDayLeaveArranged false manyWomen adjustedLeave = true) :
    manyWomen = true ∧ adjustedLeave = true := by
  simpa [womensDayLeaveArranged] using h

example : womensDayLeaveArranged false true true = true := by decide
example : womensDayLeaveArranged false false true = false := by decide

/- 原文
第十七条　妇女对夫妻共有财产享有知情权，有权了解由男方管理的共有财产的状况。
夫妻一方持结婚证或者户口本等证明夫妻关系的有效证件和本人身份证，可以向市场主体登记机关、不动产登记机构、车辆管理部门等申请查询另一方的财产状况，有关部门或者单位应当受理，并且出具相关书面材料。
-/

/- 夫妻一方查询另一方财产。出示有效夫妻关系证件及本人身份证后，相关部门应受理并出具书面材料 -/
def spousePropertyQueryDocuments (marriageCertificate householdRegister
    otherValidProof ownId : Bool) : Bool :=
  (marriageCertificate || householdRegister || otherValidProof) && ownId

theorem marriage_certificate_and_id_qualify (householdRegister otherValidProof : Bool) :
    spousePropertyQueryDocuments true householdRegister otherValidProof true = true := by
  simp [spousePropertyQueryDocuments]

example : spousePropertyQueryDocuments false true false true = true := by decide
example : spousePropertyQueryDocuments true true true false = false := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市妇女权益保障条例»
