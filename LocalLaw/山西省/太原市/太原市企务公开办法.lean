import Std

/- 《太原市企务公开办法》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281d584a5e9b
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d584a5e9b
-/

namespace LocalLaw.«山西省».«太原市».«太原市企务公开办法»

/- 原文
第七条　企务公开的时间：
（一）向职工大会或职工代表大会报告的，一年不得少于一次；
（二）属于常规性工作的应当定期公开，属于阶段性工作的应当及时公开。
-/

/- 企务公开的报告频次与工作公开时点。向职工大会或职工代表大会报告的每年不少于一次，常规性工作定期公开，阶段性工作及时公开。 -/
def enterpriseDisclosureTimingMet
    (reportsThisYear : Nat) (routineWorkDisclosedPeriodically stagedWorkDisclosedPromptly : Bool) :
    Bool :=
  decide (1 ≤ reportsThisYear) && routineWorkDisclosedPeriodically && stagedWorkDisclosedPromptly

theorem annualReportAndDisclosureTiming (extraReports : Nat) :
    enterpriseDisclosureTimingMet (extraReports + 1) true true = true := by
  simp [enterpriseDisclosureTimingMet]

example : enterpriseDisclosureTimingMet 1 true true = true := rfl
example : enterpriseDisclosureTimingMet 0 true true = false := rfl
example : enterpriseDisclosureTimingMet 2 false true = false := rfl
example : enterpriseDisclosureTimingMet 2 true false = false := rfl

/- 原文
第十条　职工依照本办法对企务公开实施监督应当保护。对参与监督的职工打击报复造成后果的，依法追究其责任。
-/

/- 对参与企务公开监督的职工打击报复的责任。对参与监督的职工打击报复造成后果的，依法追究责任。 -/
def retaliationAccountabilityTriggered
    (employeeParticipatedInOversight retaliatedAgainstEmployee causedConsequences : Bool) : Bool :=
  employeeParticipatedInOversight && retaliatedAgainstEmployee && causedConsequences

theorem accountabilityForRetaliationAgainstSupervisingEmployee :
    retaliationAccountabilityTriggered true true true = true := rfl

example : retaliationAccountabilityTriggered true true false = false := rfl
example : retaliationAccountabilityTriggered true false true = false := rfl

end LocalLaw.«山西省».«太原市».«太原市企务公开办法»


/- 《太原市企务公开办法》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281d584a5e9b
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d584a5e9b
-/

namespace LocalLaw.«山西省».«太原市».«太原市企务公开办法».Extra3

/- 原文
第三条　企务公开是企业的领导人员将生产经营与改革发展的重大决策、涉及职工切身利益的有关事项等内容，通过一定形式向职工公示的行为。
-/

/- 企务公开定义。企业领导人员以一定形式向职工公示重大经营与改革决策及职工切身利益有关事项等内容。 -/
def enterpriseDisclosure (enterpriseLeadershipDiscloses formalDisclosure employeesAsAudience majorOperationsAndReformDecisionsCovered employeeInterestsCovered : Bool) : Bool :=
  enterpriseLeadershipDiscloses && formalDisclosure && employeesAsAudience && majorOperationsAndReformDecisionsCovered && employeeInterestsCovered

theorem enterpriseDisclosureIff (enterpriseLeadershipDiscloses formalDisclosure employeesAsAudience majorOperationsAndReformDecisionsCovered employeeInterestsCovered : Bool) :
    enterpriseDisclosure enterpriseLeadershipDiscloses formalDisclosure employeesAsAudience majorOperationsAndReformDecisionsCovered employeeInterestsCovered = true ↔ enterpriseLeadershipDiscloses = true ∧ formalDisclosure = true ∧ employeesAsAudience = true ∧ majorOperationsAndReformDecisionsCovered = true ∧ employeeInterestsCovered = true := by
  simp [enterpriseDisclosure, Bool.and_eq_true, and_assoc]

example : enterpriseDisclosure true true true true true = true := by decide
example : enterpriseDisclosure false true true true true = false := by decide
example : enterpriseDisclosure true false true true true = false := by decide
example : enterpriseDisclosure true true false true true = false := by decide
example : enterpriseDisclosure true true true false true = false := by decide
example : enterpriseDisclosure true true true true false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市企务公开办法».Extra3
