import Std

/- 《普洱市人民代表大会及其常务委员会立法条例》
普洱市人民代表大会 · 索引公布日 2025-04-01，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
-/

namespace LocalLaw.«云南省».«普洱市».«普洱市人民代表大会及其常务委员会立法条例»

/- 原文
第六条　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
市人民代表大会闭会期间，市人民代表大会常务委员会（以下简称常务委员会）可以对市人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该地方性法规的基本原则相抵触。
-/

/- 法规通过与部分补充修改权。特别重大事项法规须由市人大通过。常委会在闭会期间可部分补充修改市人大制定的法规，限于不抵触基本原则。 -/
def meetsMajorMatterPassageRequirement (especiallyMajor passedByAssembly : Bool) : Bool :=
  !especiallyMajor || passedByAssembly

theorem especiallyMajorMatterRequiresAssembly :
    meetsMajorMatterPassageRequirement true false = false := by decide

example : meetsMajorMatterPassageRequirement true true = true := by decide
example : meetsMajorMatterPassageRequirement true false = false := by decide

def mayPartiallyAmendCityLaw (assemblyInRecess assemblyEnacted partialChange respectsPrinciples : Bool) : Bool :=
  assemblyInRecess && assemblyEnacted && partialChange && respectsPrinciples

theorem mayPartiallyAmendCityLawBoundary : mayPartiallyAmendCityLaw true true true true = true := by decide

example : mayPartiallyAmendCityLaw true true true true = true := by decide
example : mayPartiallyAmendCityLaw true true true false = false := by decide

/- 原文
第九条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的法规项目，一般不列入常务委员会会议议程。
-/

/- 常委会议程一般规则。一般纳入议程路径要求法规项目列入年度立法计划。 -/
def meetsOrdinaryLegislativeAgendaRule (onAnnualPlan submittedForAgenda : Bool) : Bool :=
  onAnnualPlan && submittedForAgenda

theorem meetsOrdinaryLegislativeAgendaRuleBoundary : meetsOrdinaryLegislativeAgendaRule true true = true := by decide

example : meetsOrdinaryLegislativeAgendaRule true true = true := by decide
example : meetsOrdinaryLegislativeAgendaRule false true = false := by decide

/- 原文
第十四条　立法规划和年度立法计划在执行中确需调整的，由有关委员会研究提出，法制工作委员会汇总研究后向主任会议报告，经主任会议决定，向社会重新公布，同时报送省人民代表大会常务委员会法制工作委员会。
-/

/- 计划调整程序。确需调整时须经委员会提出、法工委汇总报告、主任会议决定、重新公布及报送省级法工委。 -/
def completesLegislativePlanAdjustment (necessary committeeProposal legalCommitteeReport chairDecision publishedAgain reportedToProvince : Bool) : Bool :=
  necessary && committeeProposal && legalCommitteeReport && chairDecision && publishedAgain && reportedToProvince

theorem completesLegislativePlanAdjustmentBoundary : completesLegislativePlanAdjustment true true true true true true = true := by decide

example : completesLegislativePlanAdjustment true true true true true true = true := by decide
example : completesLegislativePlanAdjustment true true true true true false = false := by decide

/- 原文
第四十八条　向市人民代表大会及其常务委员会提出的地方性法规案，在列入会议议程前，提案人有权撤回，但是应当以书面形式提出。
-/

/- 撤回法规案。市人大或常委会法规案列入议程前，提案人可书面撤回。 -/
def mayWithdrawLocalBill (proposer beforeAgenda written : Bool) : Bool :=
  proposer && beforeAgenda && written

theorem mayWithdrawLocalBillBoundary : mayWithdrawLocalBill true true true = true := by decide

example : mayWithdrawLocalBill true true true = true := by decide
example : mayWithdrawLocalBill true false true = false := by decide

/- 原文
第五十五条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州的人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域或者有关区域内实施。
-/

/- 区域协同立法。市人大及常委会可按区域协调发展需要，与有关设区市或自治州立法机关协同制定法规，在本市或有关区域实施。 -/
def mayUseRegionalLegislationMechanism (developmentNeed cityLegislature eligiblePartner implementationInCity implementationInRelevantRegion : Bool) : Bool :=
  developmentNeed && cityLegislature && eligiblePartner && (implementationInCity || implementationInRelevantRegion)

theorem mayUseRegionalLegislationMechanismBoundary : mayUseRegionalLegislationMechanism true true true false true = true := by decide

example : mayUseRegionalLegislationMechanism true true true false true = true := by decide
example : mayUseRegionalLegislationMechanism true true true false false = false := by decide

/- 原文
第六十条　本条例自公布之日起施行。
-/

/- 施行起点。条例从公布之日施行，档案公布日为2025年4月1日。日期编码为年月日整数。 -/
def hasReachedLegislationStartDate (date : Nat) : Bool :=
  decide (20250401 ≤ date)

theorem hasReachedLegislationStartDateBoundary : hasReachedLegislationStartDate 20250401 = true := by decide

example : hasReachedLegislationStartDate 20250401 = true := by decide
example : hasReachedLegislationStartDate 20250331 = false := by decide

end LocalLaw.«云南省».«普洱市».«普洱市人民代表大会及其常务委员会立法条例»
