import Std

/- 《重庆市技术市场条例》
重庆市人民代表大会常务委员会 · 索引公布日 2012-11-29
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
-/

namespace LocalLaw.«重庆市».«本级».«重庆市技术市场条例»

/- 原文
第五条　凡有益于经济建设、社会发展和科技进步的技术、技术信息，除国家另有规定的以外，均可进入技术市场。
-/

/- 技术市场准入。有益于条文所列事项的技术及技术信息可入市，国家另有规定除外。 -/
def technologyMarketEntry (technologyOrInformation usefulToCoveredGoals nationalException : Bool) : Bool :=
  technologyOrInformation && usefulToCoveredGoals && !nationalException
theorem technologyMarketEntryIff (technologyOrInformation usefulToCoveredGoals nationalException : Bool) :
    technologyMarketEntry technologyOrInformation usefulToCoveredGoals nationalException = true ↔
    technologyOrInformation = true ∧ usefulToCoveredGoals = true ∧ nationalException = false := by
  cases technologyOrInformation <;> cases usefulToCoveredGoals <;> cases nationalException <;> decide
example : technologyMarketEntry true true false = true := by decide
example : technologyMarketEntry true true true = false := by decide

/- 原文
第十二条　技术贸易的价款、使用费或报酬，由当事人议定，也可参照资产评估机构的评估结论议定。
-/

/- 技术贸易价款协商。价款、使用费或报酬由当事人议定，也可参照评估结论议定。 -/
inductive TechTradeItem where
  | price | usageFee | remuneration
inductive TechNegotiation where
  | direct
  | withAssessment (agencyConclusion : Option Nat)

def techTradePriceComplies (item : TechTradeItem) (agreed : TechTradeItem → Option Nat)
    (target : Nat) (route : TechNegotiation) : Bool :=
  decide (agreed item = some target) &&
    match route with
    | .direct => true
    | .withAssessment conclusion => conclusion.isSome

theorem techTradeRequiresPartyAgreement (item : TechTradeItem) (agreed : TechTradeItem → Option Nat)
    (target : Nat) (route : TechNegotiation) (h : techTradePriceComplies item agreed target route = true) :
    agreed item = some target := by
  simp only [techTradePriceComplies, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

example : techTradePriceComplies .price (fun _ => some 80) 80 .direct = true := by decide
example : techTradePriceComplies .usageFee (fun _ => some 80) 80 (.withAssessment (some 90)) = true := by decide
example : techTradePriceComplies .remuneration (fun _ => none) 90 (.withAssessment (some 90)) = false := by decide
example : techTradePriceComplies .price (fun _ => some 80) 80 (.withAssessment none) = false := by decide

/- 原文
第二十四条　经备案登记的技术合同，接受技术的当事人所支付的价款和实施技术合同发生的费用，在成本费中列支。其实施成功后，可从新增利润中连续三至五年提取百分之五至百分之十的奖励费，奖励为完成该项技术转化做出重要贡献的人员。奖励费在成本费用中列支，不计入单位工资总额。
-/

/- 技术转化奖励和费用。经备案合同受让方价款和费用列成本。成功后可按新增利润的5%到10%连续提取3到5年，奖励重要贡献者，计成本不进工资总额。 -/
def techRewardAuthorized (registered successful importantContributor fromNewProfit chargedAsCost
    excludedFromPayroll : Bool) (years percent : Nat) : Bool :=
  registered && successful && importantContributor && fromNewProfit && chargedAsCost &&
  excludedFromPayroll && decide (3 ≤ years ∧ years ≤ 5 ∧ 5 ≤ percent ∧ percent ≤ 10)
def chargesTechContractToCost (registered priceAsCost expensesAsCost : Bool) : Bool :=
  !registered || (priceAsCost && expensesAsCost)
theorem techRewardsLowerLimits : techRewardAuthorized true true true true true true 3 5 = true := by decide
example : techRewardAuthorized true true true true true true 5 10 = true := by decide
example : techRewardAuthorized true true true true true true 6 5 = false := by decide
example : techRewardAuthorized true true true true true true 3 4 = false := by decide
example : chargesTechContractToCost true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市技术市场条例»
