import Std

/- 《广西壮族自治区海上搜寻救助条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2006-12-01，施行日 2007-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区海上搜寻救助条例»

/- 原文
第二十八条　海上搜寻救助机构应当组织开展应对不同险情的海上搜寻救助演习或者演练。海上搜寻救助演习方案应当报本级人民政府批准和上一级海上搜寻救助机构备案。
-/

/- 第二句，演习方案报送。海上搜寻救助演习方案须报本级人民政府批准，并报上一级海上搜寻救助机构备案。 -/
def exercisePlanSubmitted (sameLevelApproved upperAgencyFiled : Bool) : Bool :=
  sameLevelApproved && upperAgencyFiled

theorem exercisePlanHasBothClearances {approved filed : Bool}
    (h : exercisePlanSubmitted approved filed = true) : approved = true ∧ filed = true := by
  simpa [exercisePlanSubmitted] using h

example : exercisePlanSubmitted true true = true := by decide
example : exercisePlanSubmitted true false = false := by decide

/- 原文
第二十九条　各级人民政府应当按照分级负担的原则将海上搜寻救助应急保障资金纳入本级财政预算。
各级人民政府应当对当地海上搜寻救助机构的海上搜寻救助经费给予保障，以保证海上搜寻救助工作的正常开展，并可以采取多种渠道筹集海上搜寻救助经费。
-/

/- 各级人民政府的预算和经费保障义务。应按分级负担原则将应急保障资金列入本级财政预算，并保障当地机构的搜寻救助经费。 -/
def rescueFundingDutiesMet (budgetedByLevel localAgencySupported : Bool) : Bool :=
  budgetedByLevel && localAgencySupported

theorem fundingIncludesBudgetAndAgencySupport {budgeted supported : Bool}
    (h : rescueFundingDutiesMet budgeted supported = true) :
    budgeted = true ∧ supported = true := by
  simpa [rescueFundingDutiesMet] using h

example : rescueFundingDutiesMet true true = true := by decide
example : rescueFundingDutiesMet false true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区海上搜寻救助条例»
