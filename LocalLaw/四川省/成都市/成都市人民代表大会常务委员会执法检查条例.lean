import Std

/- 《成都市人民代表大会常务委员会执法检查条例》
成都市人民代表大会常务委员会 · 施行日 2014-01-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
-/

namespace LocalLaw.«四川省».«成都市».«成都市人民代表大会常务委员会执法检查条例»

/- 原文
第一条　为了增强监督工作实效，保证法律、法规在本市行政区域内的遵守和执行，根据《中华人民共和国各级人民代表大会常务委员会监督法》和《四川省\<中华人民共和国各级人民代表大会常务委员会监督法\>实施办法》的相关规定，结合成都市实际，制定本条例。
-/

/- 立法目的。依条文列举目的 -/
/- 目的编号：0 增强监督工作实效、1 保证法律和法规在本市遵守及执行。 -/
def statutoryPurpose (objective : Nat) : Bool := objective == 0 || objective == 1

theorem statutoryPurposeRule : ∀ objective : Fin 2, statutoryPurpose objective.val = true := by decide

example : statutoryPurpose 0 = true := by decide
example : statutoryPurpose 2 = false := by decide

/- 原文
第二条　市人民代表大会常务委员会（以下简称市人大常委会）每年选择若干关系本市改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，有计划地对法律、法规的实施情况，组织执法检查。
-/

/- 检查议题。从事关改革发展稳定大局和群众切身利益且社会普遍关注的重大问题中选取年度检查议题 -/
def inspectionTopic (major citywideInterest publicConcern : Bool) : Bool := major && citywideInterest && publicConcern

theorem inspectionTopicRule   : inspectionTopic true true true = true := by simp [inspectionTopic, *]

example : inspectionTopic true true true = true := by decide
example : inspectionTopic true true false = false := by decide

/- 原文
第五条　市人大常委会组织执法检查组开展执法检查工作。
市人民代表大会有关专门委员会或者市人大常委会有关工作机构（以下简称市人大专门委员会或者常委会工作机构）具体负责执法检查的组织实施工作。
本市其他国家机关和社会团体、企业事业单位、个人应当配合执法检查工作，并提供必要协助。
2.  计划
-/

/- 配合检查。本市机关、组织及个人应当配合执法检查并提供必要协助 -/
def cooperationRequired (localCoveredParty lawfulInspection : Bool) : Bool := localCoveredParty && lawfulInspection

theorem cooperationRequiredRule   : cooperationRequired true true = true := by simp [cooperationRequired, *]

example : cooperationRequired true true = true := by decide
example : cooperationRequired false true = false := by decide

/- 原文
第九条　年度执法检查计划经主任会议通过或者调整后，由市人大常委会办公厅印发常委会组成人员、有关专门委员会和常委会工作机构，以书面形式通知市人民政府及相关部门或者市人民法院、市人民检察院，通报市人大代表，并通过市人大常委会门户网站和其他新闻媒体向社会公布。
市人大常委会向市人民代表大会报告工作时，应当报告执法检查计划的执行情况。
3.  实施
-/

/- 计划印发和公布。主任会议通过或调整年度计划后，办公厅依条文印发、书面通知、通报并公布 -/
def releasePlan (annualPlan approved adjusted : Bool) : Bool := annualPlan && (approved || adjusted)

theorem releasePlanRule (adjusted : Bool)  : releasePlan true true adjusted = true := by simp [releasePlan, *]

example : releasePlan true false true = true := by decide
example : releasePlan true false false = false := by decide

/- 原文
第十六条　市人大常委会可以委托区（市）县人大常委会对相关法律、法规在其行政区域内的实施情况进行检查。
受委托的区（市）县人大常委会应当对相关法律、法规的实施情况进行检查，并提出执法检查报告，报送市人大常委会。
4.  审议
-/

/- 受托检查与报告。区（市）县人大常委会接受市人大常委会委托后应检查并提出报告报送委托机关 -/
def inspectionReportDue (districtStandingCommittee delegated : Bool) : Bool := districtStandingCommittee && delegated

theorem inspectionReportDueRule   : inspectionReportDue true true = true := by simp [inspectionReportDue, *]

example : inspectionReportDue true true = true := by decide
example : inspectionReportDue true false = false := by decide

/- 原文
第二十四条　下列文件材料，由市人大常委会办公厅向市人民代表大会代表通报并依法向社会公布：
（一）执法检查报告；
（二）审议意见书以及研究处理情况报告；
（三）市人大常委会作出的决议、决定以及执行情况报告。
-/

/- 通报及公布材料。执法检查报告、审议意见及处理报告、常委会决定及执行报告均须通报代表并依法公布 -/
inductive InspectionDocument where
  | inspection | deliberation | response | resolution | implementation | other
def publishToRepresentativesAndPublic (document : InspectionDocument) : Bool :=
  match document with
  | .inspection | .deliberation | .response | .resolution | .implementation => true
  | .other => false

theorem publishToRepresentativesAndPublicRule : publishToRepresentativesAndPublic .inspection = true := by rfl

example : publishToRepresentativesAndPublic .implementation = true := by decide
example : publishToRepresentativesAndPublic .other = false := by decide

/- 原文
第二十五条　违反本条例规定，有下列情形之一的，给予通报批评、责令限期改正；逾期不改正的，责成有关机关对责任人员给予行政处分：
（一）无正当理由未提交或者未按规定期限提交审议意见书研究处理情况报告的；
（二）未按照市人大常委会决议、决定规定的内容和时限报告决议、决定执行情况的；
（三）拒绝、阻碍或者干扰执法检查的。
违反本条例规定，拒不执行市人大常委会决议、决定的，责成责任机关及其负责人作出书面检查，责成有关机关对责任人员给予行政处分。
5.  附 则
-/

/- 逾期不改的责任。存在第一款所列违规情形且逾期不改正的，责成有关机关对责任人员给予行政处分 -/
def disciplineForUncorrectedViolation (listedViolation missedCorrectionDeadline : Bool) : Bool := listedViolation && missedCorrectionDeadline

theorem disciplineForUncorrectedViolationRule   : disciplineForUncorrectedViolation true true = true := by simp [disciplineForUncorrectedViolation, *]

example : disciplineForUncorrectedViolation true true = true := by decide
example : disciplineForUncorrectedViolation true false = false := by decide

/- 原文
第二十六条　市人大常委会受上级人大常委会委托，对相关法律、法规在本市行政区域内的实施情况进行检查的，按照本条例第三、四章的规定执行，上级人大常委会另有不同要求的除外。
-/

/- 执行程序。市人大常委会接受上级委托开展检查且上级无不同要求，按第三、四章执行 -/
def applyLocalProcedure (upperDelegation differentRequirements : Bool) : Bool := upperDelegation && !differentRequirements

theorem applyLocalProcedureRule   : applyLocalProcedure true false = true := by simp [applyLocalProcedure, *]

example : applyLocalProcedure true false = true := by decide
example : applyLocalProcedure true true = false := by decide

end LocalLaw.«四川省».«成都市».«成都市人民代表大会常务委员会执法检查条例»
