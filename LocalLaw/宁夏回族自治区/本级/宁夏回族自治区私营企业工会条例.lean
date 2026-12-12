import Std

/- 《宁夏回族自治区私营企业工会条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2000-11-17，施行日 2001-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区私营企业工会条例»

/- 原文
第六条　私营企业有工会会员十人以上的，建立基层工会委员会；不足十人的，设组织员一人，组织会员开展工作；有会员一百五十人以上的，设专职工会主席或者副主席。
私营企业中少数民族工会会员较多的，工会委员会中应有少数民族委员。
私营企业工会有女职工会员十人以上的，工会应当成立女职工委员会，女职工会员不足十人的，推选产生一名女职工委员。
-/

/- 私营企业工会组织与岗位的会员人数门槛。分别以工会会员总人数和女职工会员人数确定委员会、组织员、专职岗位及女职工委员要求。 -/
def grassrootsCommitteeRequired (memberCount : Nat) : Prop := 10 ≤ memberCount
def singleOrganizerRequired (memberCount : Nat) : Prop := memberCount < 10
def fullTimeOfficerRequired (memberCount : Nat) : Prop := 150 ≤ memberCount
def womenCommitteeRequired (womenMemberCount : Nat) : Prop := 10 ≤ womenMemberCount
def singleWomanRepresentativeRequired (womenMemberCount : Nat) : Prop :=
  womenMemberCount < 10

theorem fullTimeOfficerRequiresCommittee (members : Nat)
    (h : fullTimeOfficerRequired members) : grassrootsCommitteeRequired members :=
  Nat.le_trans (by decide : 10 ≤ 150) h

example : fullTimeOfficerRequired 150 := by
  unfold fullTimeOfficerRequired
  decide

example : ¬ womenCommitteeRequired 9 := by
  unfold womenCommitteeRequired
  decide

/- 原文
第十七条　私营企业工会主席、副主席任职期间未经本工会委员会并报上一级工会组织同意，私营企业不得解除其劳动合同。
私营企业调动、处分、辞退担任工会主席、副主席的职工，应当事先征得上一级工会的同意。
-/

/- 私营企业工会主席、副主席任职期间劳动合同解除程序。以任职期间解除劳动合同为范围，检查本工会委员会同意和报上一级工会组织同意两项条件。 -/
def terminationConsentSatisfied (committeeConsent upperUnionConsent : Bool) : Bool :=
  committeeConsent && upperUnionConsent

theorem committeeConsentCannotBeOmitted :
    terminationConsentSatisfied false true = false := rfl

example : terminationConsentSatisfied true true = true := rfl
example : terminationConsentSatisfied true false = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区私营企业工会条例»
