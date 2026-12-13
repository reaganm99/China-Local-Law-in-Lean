import Std

/- 《山西省实施《中华人民共和国工会法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2022-05-27，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国工会法》办法»

/- 原文
第十九条　企业职工人数二百人以上的，一般按照不低于职工总人数千分之三的比例配备工会专职工作人员，具体人数由工会与企业协商确定；不足二百人的，根据工作需要配备工会专职或者兼职工作人员。
企业职工人数二百人以上的乡镇、街道以及一百人以上的村、社区建立的基层工会，可以配备工会专职工作人员或者社会化工会工作者。
-/

/- 第二款基层工会专职人员配备门槛。乡镇、街道企业职工满二百人，村、社区满一百人，所建立的基层工会可以配备工会专职工作人员或者社会化工会工作者 -/
inductive UnionLocality where
  | townshipOrSubdistrict | villageOrCommunity

def localUnionStaffThreshold (locality : UnionLocality) : Nat :=
  match locality with
  | .townshipOrSubdistrict => 200
  | .villageOrCommunity => 100

def localUnionStaffPermitted (locality : UnionLocality) (enterpriseWorkers : Nat)
    (unionEstablished : Bool) : Prop :=
  unionEstablished = true ∧ localUnionStaffThreshold locality ≤ enterpriseWorkers

theorem oneHundredMeetsVillageThreshold :
    localUnionStaffPermitted .villageOrCommunity 100 true ∧
      ¬ localUnionStaffPermitted .townshipOrSubdistrict 100 true := by
  unfold localUnionStaffPermitted localUnionStaffThreshold
  decide

example : localUnionStaffPermitted .townshipOrSubdistrict 200 true := by
  unfold localUnionStaffPermitted localUnionStaffThreshold
  decide
example : ¬ localUnionStaffPermitted .villageOrCommunity 100 false := by
  unfold localUnionStaffPermitted localUnionStaffThreshold
  decide

/- 原文
第四十条　企业、社会组织自上级工会批准筹备建立工会的次月起，应当每月按照全部职工工资总额的百分之二向上一级工会拨缴建会筹备金，用于工会筹建工作。
筹备金中属于新建工会的留成部分，应当自批准工会成立的当月起二个月内，按照规定返还。
-/

/- 第一款建会筹备金拨缴起点和比例。企业、社会组织自上级工会批准筹备的次月起按月向上一级工会拨缴全部职工工资总额百分之二 -/
def preparationContributionDue (eligibleOrganization approved : Bool)
    (monthsSinceApproval : Nat) : Prop :=
  eligibleOrganization = true ∧ approved = true ∧ 1 ≤ monthsSinceApproval

def preparationContributionAmount (totalWages contribution : Nat) : Prop :=
  contribution * 100 = totalWages * 2

theorem nextMonthTriggersPreparationContribution (totalWages contribution : Nat)
    (atStatutoryRate : preparationContributionAmount totalWages contribution) :
    preparationContributionDue true true 1 ∧
      preparationContributionAmount totalWages contribution :=
  ⟨⟨rfl, rfl, Nat.le_refl 1⟩, atStatutoryRate⟩

example : preparationContributionDue true true 1 ∧
    preparationContributionAmount 10000 200 := by
  unfold preparationContributionDue preparationContributionAmount
  decide
example : ¬ preparationContributionDue true true 0 := by
  unfold preparationContributionDue
  decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国工会法》办法»
