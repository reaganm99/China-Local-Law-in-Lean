import Std

/- 《广西壮族自治区优化营商环境条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2020-05-19，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区优化营商环境条例»

/- 原文
第三十四条　县级以上人民政府及其有关部门应当通过全国一体化在线政务服务平台和广西数字政务一体化平台查询、核验市场主体信息，对网络平台已经采集的信息，不得要求申请人重复提交。
能够通过信息共享和网络核验获取的信息以及前序流程已经收取的材料，有关部门不得要求申请人重复登记、提交。
-/

/- 重复要求登记或提交的禁止。已由网络平台采集、可经共享和网络核验获得的信息，以及前序流程已收取的材料，均触发相应的禁止。 -/
def redundantFilingBarred (platformCollected obtainableBySharingAndVerification
    priorStepReceived : Bool) : Bool :=
  platformCollected || obtainableBySharingAndVerification || priorStepReceived

theorem priorReceiptBarsResubmission (platformCollected obtainable : Bool) :
    redundantFilingBarred platformCollected obtainable true = true := by
  cases platformCollected <;> cases obtainable <;> decide

example : redundantFilingBarred false true false = true := by decide
example : redundantFilingBarred false false false = false := by decide

/- 原文
第四十条　县级以上人民政府及其有关部门对在一定时间内需由两个以上同级部门分别实施的具有关联性的行政审批等政务服务事项，可以实行由一个部门统一接收、转送申请材料，各相关部门同步审批、分别作出审批决定的并联审批方式。除法律、法规明确规定外，任何单位不得将一个行政审批事项的办理结果设置为另一个行政审批事项的前置条件。
-/

/- 政务服务事项并联审批适用条件。对一定时间内须由至少两个同级部门分别实施且具有关联性的事项，可以采用并联审批。 -/
def parallelReviewEligible (sameLevelDepartmentsImplementingSeparately : Nat)
    (related withinSpecifiedPeriod : Bool) : Prop :=
  2 ≤ sameLevelDepartmentsImplementingSeparately ∧
    related = true ∧ withinSpecifiedPeriod = true

theorem parallelReviewFromDepartmentThreshold (departments : Nat)
    (threshold : 2 ≤ departments) :
    parallelReviewEligible departments true true :=
  ⟨threshold, rfl, rfl⟩

example : parallelReviewEligible 2 true true := by
  unfold parallelReviewEligible
  decide

example : ¬ parallelReviewEligible 1 true true := by
  unfold parallelReviewEligible
  decide

example : ¬ parallelReviewEligible 3 false true := by
  unfold parallelReviewEligible
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区优化营商环境条例»
