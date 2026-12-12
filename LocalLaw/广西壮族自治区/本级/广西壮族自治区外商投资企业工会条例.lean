import Std

/- 《广西壮族自治区外商投资企业工会条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 1994-07-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区外商投资企业工会条例»

/- 原文
第十条　外商投资企业工会有会员25人以上的，可以建立工会基层委员会；会员不足25人的，可以选举工会主席或者组织员1人，组织会员开展活动。
女职工25人以上的，应设立工会女职工委员会。
-/

/- 基层工会组织形式及女职工委员会。会员达到二十五人可以建立基层委员会，低于二十五人可选主席或组织员一人。女职工达到二十五人应设女职工委员会。 -/
def mayFormGrassrootsCommittee (members : Nat) : Prop := 25 ≤ members
def mayElectSingleRepresentative (members : Nat) : Prop := members < 25
def mustFormWomenWorkersCommittee (womenWorkers : Nat) : Prop := 25 ≤ womenWorkers

theorem unionOptions_atMemberThreshold (members : Nat) :
    mayFormGrassrootsCommittee members ↔ ¬ mayElectSingleRepresentative members := by
  unfold mayFormGrassrootsCommittee mayElectSingleRepresentative
  exact Nat.not_lt.symm

example : mayFormGrassrootsCommittee 25 ∧ mustFormWomenWorkersCommittee 25 := by
  unfold mayFormGrassrootsCommittee mustFormWomenWorkersCommittee
  decide
example : ¬ mayFormGrassrootsCommittee 24 ∧ mayElectSingleRepresentative 24 ∧
    ¬ mustFormWomenWorkersCommittee 24 := by
  unfold mayFormGrassrootsCommittee mayElectSingleRepresentative mustFormWomenWorkersCommittee
  decide

/- 原文
第十四条　外商投资企业工会主席任期未满时，不得随意调动其工作。确因工作需要调动时，应当征得本级工会委员会和上一级工会的同意。
-/

/- 主席任期未满的工作调动。任期未满时确因工作需要调动工会主席，应取得本级工会委员会和上一级工会同意。 -/
def meetsEarlyTransferConditions (workNeed localConsent higherConsent : Bool) : Bool :=
  workNeed && localConsent && higherConsent

theorem earlyTransfer_requiresNeedAndBothConsents (workNeed localConsent higherConsent : Bool) :
    meetsEarlyTransferConditions workNeed localConsent higherConsent = true ↔
      workNeed = true ∧ localConsent = true ∧ higherConsent = true := by
  simp [meetsEarlyTransferConditions, and_assoc]

example : meetsEarlyTransferConditions true true true = true := by decide
example : meetsEarlyTransferConditions true true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区外商投资企业工会条例»
