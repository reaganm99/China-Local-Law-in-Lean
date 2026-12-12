import Std

/- 《宁夏回族自治区供用电条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2019-09-27
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区供用电条例»

/- 原文
第十五条　与供电企业签订供用电合同的用户转让合同中约定的权利义务的，应当与供电企业签订变更合同。未签订变更合同的，由原用户承担权利义务。
-/

/- 供用电合同权利义务转让后的变更及原用户责任。已经签订供用电合同的用户转让约定的权利义务时，须与供电企业签订变更合同。未签订变更合同的，权利义务由原用户承担。 -/
def OriginalUserRetains (signed transferred amended : Bool) : Prop :=
  signed = true ∧ transferred = true ∧ amended = false

theorem original_user_retains_without_amendment {signed transferred amended : Bool}
    (contract : signed = true) (transfer : transferred = true)
    (noAmendment : amended = false) :
    OriginalUserRetains signed transferred amended :=
  ⟨contract, transfer, noAmendment⟩

example : OriginalUserRetains true true false := by
  unfold OriginalUserRetains
  decide

example : ¬ OriginalUserRetains true true true := by
  unfold OriginalUserRetains
  decide

/- 原文
第三十六条　用户对供电需求、供电质量、计量装置的记录、电价执行、电费收取、用电检查等有异议的，有权向供电企业查询；供电企业应当自受理查询之日起七日内答复。逾期不答复或者对答复有异议的，用户可以向电力、市场监督管理等行政主管部门投诉，有关部门应当受理。
-/

/- 用户异议查询的七日期限及投诉条件。用户向供电企业查询后，自受理之日起七日内应当答复。逾期未答复或者用户对答复有异议时，用户可以向有关行政主管部门投诉。模型以受理和本条列举的异议事项为前提。 -/
def MayComplainAfterInquiry (elapsedDays : Nat) (replyReceived replyDisputed : Bool) : Prop :=
  (7 < elapsedDays ∧ replyReceived = false) ∨
    (replyReceived = true ∧ replyDisputed = true)

theorem complaint_after_unanswered_deadline {elapsedDays : Nat}
    (late : 7 < elapsedDays) :
    MayComplainAfterInquiry elapsedDays false false :=
  Or.inl ⟨late, rfl⟩

example : MayComplainAfterInquiry 8 false false := by
  unfold MayComplainAfterInquiry
  decide

example : ¬ MayComplainAfterInquiry 7 false false := by
  unfold MayComplainAfterInquiry
  decide

example : MayComplainAfterInquiry 3 true true := by
  unfold MayComplainAfterInquiry
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区供用电条例»
