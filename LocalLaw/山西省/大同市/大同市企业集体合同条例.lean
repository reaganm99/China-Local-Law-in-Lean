import Std

/- 《大同市企业集体合同条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
-/

namespace LocalLaw.«山西省».«大同市».«大同市企业集体合同条例»

/- 原文
第八条　签订集体合同必须经过集体协商。
集体协商代表每方为三至十人，候补协商代表一至二人，职工与企业双方的协商人数对等，并各自确定一名首席代表。企业有女职工的，协商代表中应有女代表。
协商代表的任期与集体合同期限相同。
-/

/- 双方正式代表人数。职工与企业的正式协商代表每方三至十人且人数对等 -/
def representativeCountsValid (workers employer : Nat) : Prop :=
  3 ≤ workers ∧ workers ≤ 10 ∧ 3 ≤ employer ∧ employer ≤ 10 ∧ workers = employer

theorem employerMinimum (workers employer : Nat)
    (h : representativeCountsValid workers employer) : 3 ≤ employer :=
  h.2.2.1

example : representativeCountsValid 3 3 := by
  unfold representativeCountsValid
  decide

example : ¬ representativeCountsValid 3 4 := by
  unfold representativeCountsValid
  decide

/- 原文
第十三条　集体协商未达成一致或出现未预料的情况时，经双方协商代表同意可以中止协商，但同时应确定恢复协商的时间、地点和内容。
-/

/- 中止协商及恢复安排。未达成一致或出现未预料情况时，双方代表同意可以中止，同时确定恢复时间、地点和内容 -/
def compliantSuspension (noAgreement unexpected bothConsent time place agenda : Bool) : Bool :=
  (noAgreement || unexpected) && bothConsent && time && place && agenda

theorem missingResumptionPlace (noAgreement unexpected bothConsent time agenda : Bool) :
    compliantSuspension noAgreement unexpected bothConsent time false agenda = false := by
  simp [compliantSuspension]

example : compliantSuspension false true true true true true = true := rfl
example : compliantSuspension true false false true true true = false := rfl

end LocalLaw.«山西省».«大同市».«大同市企业集体合同条例»
