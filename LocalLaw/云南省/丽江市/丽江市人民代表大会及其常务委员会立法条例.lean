import Std

/- 《丽江市人民代表大会及其常务委员会立法条例》
丽江市人民代表大会 · 索引公布日 2025-03-31，施行日 2025-03-31
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
-/

namespace LocalLaw.«云南省».«丽江市».«丽江市人民代表大会及其常务委员会立法条例»

/- 原文
第七条　市人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究地方性法规案的职权。
-/

/- 有关委员会的职权。两类委员会依法行使审议和研究职权。 -/
inductive ReviewCommittee where
  | specialCommittee | standingWorkCommittee | other

def committeeMayStudy (body : ReviewCommittee) (lawful : Bool) : Bool :=
  match body with
  | .specialCommittee | .standingWorkCommittee => lawful
  | .other => false

theorem committee_requires_legal_basis (body : ReviewCommittee) :
    committeeMayStudy body false = false := by cases body <;> rfl

example : committeeMayStudy .specialCommittee true = true := by decide
example : committeeMayStudy .other true = false := by decide

/- 原文
第八条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的地方性法规项目，一般不列入常务委员会会议议程。
-/

/- 立法统筹和议程。未列年度计划的项目一般不列入议程，以标记表示事实上的例外。 -/
def ordinaryAgendaEligibility (annualPlan exceptional : Bool) : Bool :=
  annualPlan || exceptional

theorem unscheduled_default_excluded :
    ordinaryAgendaEligibility false false = false := by decide

example : ordinaryAgendaEligibility true false = true := by decide
example : ordinaryAgendaEligibility false false = false := by decide

/- 原文
第三十四条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会工作机构整理后，形成简报，发送常务委员会会议并分送法制委员会、法制工作委员会及其他有关委员会。
-/

/- 分组审议意见简报。分别检查工作人员记录质量、常委会工作机构整理与各收件方发送。 -/
def briefComplete (completeRecord accurateRecord organizedByWorkBody sentToSession
    sentToLegalCommittee sentToLegalWorkCommittee sentToOtherRelevant : Bool) : Bool :=
  completeRecord && accurateRecord && organizedByWorkBody && sentToSession &&
    sentToLegalCommittee && sentToLegalWorkCommittee && sentToOtherRelevant

theorem brief_requires_legal_work_committee (a b c d e g : Bool) :
    briefComplete a b c d e false g = false := by simp [briefComplete]

example : briefComplete true true true true true true true = true := by decide
example : briefComplete true false true true true true true = false := by decide

/- 原文
第四十五条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。
-/

/- 第三次及后续审议。审次至少为三时，须由法制委员会报告修改情况并由分组会议审议修改稿。 -/
def laterReviewProtocol (round : Nat) (legalCommitteeReport groupReview : Bool) : Bool :=
  !(decide (3 ≤ round)) || (legalCommitteeReport && groupReview)

theorem third_review_requires_groups (reported : Bool) :
    laterReviewProtocol 3 reported false = false := by simp [laterReviewProtocol]

example : laterReviewProtocol 4 true true = true := by decide
example : laterReviewProtocol 4 false true = false := by decide

/- 原文
第四十八条　报请批准的地方性法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由市人民代表大会或者常务委员会审议通过后，重新报请批准。
-/

/- 省人大常委会退回修改后的重新报批。退回修改后的拟重新报批程序核验修改、报告、主任会议决定及市级审议通过。 -/
def returnedRegulationReady (legalOrRelevantCommittee revisedToProvincialComments report
    directorsDecision approvedByCongress approvedByStanding : Bool) : Bool :=
  legalOrRelevantCommittee && revisedToProvincialComments && report && directorsDecision &&
    (approvedByCongress || approvedByStanding)

theorem resubmission_requires_local_approval (a b c d : Bool) :
    returnedRegulationReady a b c d false false = false := by simp [returnedRegulationReady]

example : returnedRegulationReady true true true true true false = true := by decide
example : returnedRegulationReady true true true false false true = false := by decide

/- 原文
第五十二条　市人民代表大会及其常务委员会制定的地方性法规的解释权属于常务委员会。常务委员会对地方性法规的解释同地方性法规具有同等效力。
-/

/- 地方性法规解释。对市人大及其常委会制定的法规，由常委会解释，解释具有同等效力。 -/
inductive MunicipalInterpreter where
  | standingCommittee | congress | other

def interpretationEqualForce (cityEnacted : Bool) (issuer : MunicipalInterpreter) : Bool :=
  match issuer with
  | .standingCommittee => cityEnacted
  | _ => false

theorem standing_interpretation_has_equal_force :
    interpretationEqualForce true .standingCommittee = true := by decide

example : interpretationEqualForce true .standingCommittee = true := by decide
example : interpretationEqualForce true .congress = false := by decide

/- 原文
第五十九条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域或者有关区域内实施。
-/

/- 区域协同立法。协调发展需要下，可与有关设区的市或自治州开展协同立法，并在市辖区或有关区域实施。 -/
inductive RegionalPartner where
  | districtCity | autonomousPrefecture | other

def regionalLegislationPermitted (coordinationNeeded relatedDelegation : Bool)
    (partner : RegionalPartner) (inCityOrRelevantRegion : Bool) : Bool :=
  let eligiblePartner := match partner with
    | .districtCity | .autonomousPrefecture => true
    | .other => false
  coordinationNeeded && relatedDelegation && eligiblePartner && inCityOrRelevantRegion

theorem regional_legislation_requires_need (related area : Bool) (partner : RegionalPartner) :
    regionalLegislationPermitted false related partner area = false := by
  simp [regionalLegislationPermitted]

example : regionalLegislationPermitted true true .autonomousPrefecture true = true := by decide
example : regionalLegislationPermitted true true .districtCity false = false := by decide

/- 原文
第六十三条　本条例自公布之日起施行。
-/

/- 施行日。按索引公布日建模，将日期写成年月日整数。 -/
def legislationOrdinanceCommenced (yyyymmdd : Nat) : Bool :=
  decide (20250331 ≤ yyyymmdd)

theorem publication_date_boundary :
    legislationOrdinanceCommenced 20250331 = true ∧
      legislationOrdinanceCommenced 20250330 = false := by decide

example : legislationOrdinanceCommenced 20250331 = true := by decide
example : legislationOrdinanceCommenced 20250330 = false := by decide

end LocalLaw.«云南省».«丽江市».«丽江市人民代表大会及其常务委员会立法条例»
