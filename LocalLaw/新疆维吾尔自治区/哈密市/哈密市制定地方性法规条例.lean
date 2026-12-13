import Std

/- 《哈密市制定地方性法规条例》
哈密市人民代表大会 · 索引公布日 2025-06-23，施行日 2025-06-23
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
-/

namespace LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密市制定地方性法规条例»

/- 原文
第二条　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规及其相关活动，适用本条例。
-/

/- 适用主体和活动。条例适用于市人大或其常委会开展地方性法规制定、修改、废止、解释及相关活动。 -/
def localLegislationScope (isCongressOrCommittee concernsLocalLegislation : Bool) : Bool :=
  isCongressOrCommittee && concernsLocalLegislation

theorem localLegislationScope_requires_both (isCongressOrCommittee concernsLocalLegislation : Bool) :
    localLegislationScope isCongressOrCommittee concernsLocalLegislation = true ↔ isCongressOrCommittee = true ∧ concernsLocalLegislation = true := by
  cases isCongressOrCommittee <;> cases concernsLocalLegislation <;> decide

example : localLegislationScope true true = true := by decide
example : localLegislationScope true false = false := by decide
example : localLegislationScope false true = false := by decide

/- 原文
第十二条　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该地方性法规的基本原则相抵触。
-/

/- 闭会期间部分补充和修改。常委会可在市人大闭会期间部分补充或者修改市人大制定的地方性法规，且不得同其基本原则相抵触。 -/
def amendmentPermitted (inRecess isPartial conflictsWithPrinciples : Bool) : Bool :=
  inRecess && isPartial && !conflictsWithPrinciples

theorem amendment_conflict_precludes_permission (inRecess isPartial : Bool) : amendmentPermitted inRecess isPartial true = false := by
  cases inRecess <;> cases isPartial <;> decide

example : amendmentPermitted true true false = true := by decide
example : amendmentPermitted true true true = false := by decide
example : amendmentPermitted false true false = false := by decide

/- 原文
第十三条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与其他设区的市、自治州协同制定地方性法规，在本行政区域或者有关区域内实施。
-/

/- 跨区域协同制定条件。区域协调发展有需要时可与其他设区的市或自治州协同制定地方性法规。 -/
def coordinatedLegislationAvailable (neededForRegionalCoordination partnerIsQualified : Bool) : Bool :=
  neededForRegionalCoordination && partnerIsQualified

theorem coordinatedLegislationAvailable_requires_both (neededForRegionalCoordination partnerIsQualified : Bool) :
    coordinatedLegislationAvailable neededForRegionalCoordination partnerIsQualified = true ↔ neededForRegionalCoordination = true ∧ partnerIsQualified = true := by
  cases neededForRegionalCoordination <;> cases partnerIsQualified <;> decide

example : coordinatedLegislationAvailable true true = true := by decide
example : coordinatedLegislationAvailable true false = false := by decide
example : coordinatedLegislationAvailable false true = false := by decide

/- 原文
第十四条　常务委员会通过立法规划和年度立法计划等方式，加强对本市立法工作的统筹安排，提高立法的及时性、针对性、系统性。
-/

/- 两类明示的统筹方式。立法规划和年度立法计划均属于常委会统筹立法工作的明示方式。 -/
inductive PlanningMethod where
  | legislativeProgram
  | annualPlan
  | other

def listedPlanningMethod : PlanningMethod → Bool
  | .legislativeProgram | .annualPlan => true
  | .other => false

theorem annual_plan_is_listed : listedPlanningMethod .annualPlan = true := rfl

example : listedPlanningMethod .legislativeProgram = true := by decide
example : listedPlanningMethod .other = false := by decide

/- 原文
第十五条　常务委员会每届任期的第一年编制本届立法规划；每年的九月编制下一年度立法计划。
-/

/- 编制时点。届任期首年编制本届立法规划，每年九月编制下一年度立法计划。 -/
def legislativeProgramDue (termYear : Nat) : Bool := termYear == 1

def nextAnnualPlanDue (month : Nat) : Bool := month == 9

theorem september_requires_annual_plan : nextAnnualPlanDue 9 = true := rfl

example : legislativeProgramDue 1 = true := by decide
example : legislativeProgramDue 2 = false := by decide
example : nextAnnualPlanDue 8 = false := by decide

/- 原文
第五十一条　市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
-/

/- 解释效力。市人大常委会的地方性法规解释与该类法规具有同等效力。 -/
inductive LocalInstrument where
  | regulation
  | committeeInterpretation
  | draft

def hasRegulationEffect : LocalInstrument → Bool
  | .regulation | .committeeInterpretation => true
  | .draft => false

theorem committee_interpretation_has_same_effect : hasRegulationEffect .committeeInterpretation = hasRegulationEffect .regulation := rfl

example : hasRegulationEffect .committeeInterpretation = true := by decide
example : hasRegulationEffect .draft = false := by decide

/- 原文
第五十九条　交付市人民代表大会或者常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团决定是否列入会议议程，或者由主任会议决定是否提请常务委员会会议审议；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。
-/

/- 未通过法规案的重新提出及审议机关。法规案经全体会议表决未通过且提案人认为必须制定时，可按规定程序重新提出。市人大未通过的法规案须提请市人大审议决定。 -/
def mayReintroduceBill (failedPlenaryVote proponentDeemsNecessary : Bool) : Bool :=
  failedPlenaryVote && proponentDeemsNecessary

def mustSubmitAgainToCongress (congressRejected proponentDeemsNecessary : Bool) : Bool :=
  mayReintroduceBill congressRejected proponentDeemsNecessary

theorem reintroduced_congress_bill_returns_to_congress (proponentDeemsNecessary : Bool) :
    mustSubmitAgainToCongress true proponentDeemsNecessary = true ↔
      proponentDeemsNecessary = true := by
  cases proponentDeemsNecessary <;> decide

example : mayReintroduceBill true true = true := by decide
example : mayReintroduceBill true false = false := by decide
example : mustSubmitAgainToCongress false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密市制定地方性法规条例»
