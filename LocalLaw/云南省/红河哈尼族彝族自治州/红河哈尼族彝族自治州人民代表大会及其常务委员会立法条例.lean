import Std

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
红河哈尼族彝族自治州人民代表大会 · 索引公布日 2025-04-01，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
-/

namespace LocalLaw.«云南省».«红河哈尼族彝族自治州».«红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例»

/- 原文
第二条　自治州地方性法规、自治条例和单行条例（以下统称法规）的制定、修改和废止，适用本条例。
-/

/- 适用范围。以法规类别和处理动作判断适用范围 -/
inductive Instrument where
  | localRegulation | autonomyRegulation | separateRegulation | other
inductive LegislativeAct where
  | enact | amend | repeal | explain
def coveredByArticleTwo : Instrument → LegislativeAct → Bool
  | .other, _ | _, .explain => false
  | _, _ => true
theorem autonomyRegulationRepealCovered : coveredByArticleTwo .autonomyRegulation .repeal = true := rfl
example : coveredByArticleTwo .separateRegulation .amend = true := rfl
example : coveredByArticleTwo .other .enact = false := rfl

/- 原文
第八条　自治州人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究法规案的职权。
-/

/- 有关委员会职权。自治州人大专门委员会、常委会工作委员会依法有权审议、研究法规案 -/
inductive Committee where
  | special | working | other
inductive BillReviewAct where
  | deliberate | study
def committeeMayHandleBill : Committee → BillReviewAct → Bool → Bool
  | .special, _, lawful | .working, _, lawful => lawful
  | .other, _, _ => false
theorem workingCommitteeMayStudy : committeeMayHandleBill .working .study true = true := rfl
example : committeeMayHandleBill .special .deliberate true = true := rfl
example : committeeMayHandleBill .working .deliberate false = false := rfl

/- 原文
第三十九条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。
-/

/- 三次或多次审议。常委会审议第三次及以后须由法制委员会作修改情况报告并由分组会议审议修改稿 -/
def laterReviewRequirements (reviewNumber : Nat) : Bool × Bool :=
  if 3 ≤ reviewNumber then (true, true) else (false, false)
theorem thirdReviewRequiresReportAndGroupReview : laterReviewRequirements 3 = (true, true) := by decide
example : laterReviewRequirements 4 = (true, true) := by decide
example : laterReviewRequirements 2 = (false, false) := by decide

/- 原文
第四十一条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会工作机构整理后，形成简报，发送常务委员会会议并分送法制委员会、法制工作委员会及其他有关委员会。
-/

/- 分组审议意见简报。工作人员全面准确记录，工作机构整理后发送会议并分送有关委员会 -/
def briefingProcedure (complete accurate organized toSession toLegal toLegalAffairs toOtherRelevant : Bool) : Bool :=
  complete && accurate && organized && toSession && toLegal && toLegalAffairs && toOtherRelevant
theorem missingLegalAffairsWorkingCommitteeFails :
    briefingProcedure true true true true true false true = false := rfl
example : briefingProcedure true true true true true true true = true := rfl
example : briefingProcedure true false true true true true true = false := rfl

/- 原文
第四十四条　报请批准的法规，云南省人民代表大会常务委员会审议、审查后退回修改的，由法制委员会、民族外事侨务委员会或者有关委员会根据云南省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由自治州人民代表大会或者常务委员会审议通过后，重新报请批准。
-/

/- 退回修改后重新报批。列明的委员会依省常委会修改意见审议修改并报告，经主任会议决定后由州人大或常委会审议通过再报批 -/
inductive RevisingCommittee where
  | legal | ethnicForeignOverseas | otherRelevant | unrelated
def resubmissionReady (committee : RevisingCommittee)
    (reviewedAndRevisedPerComments report directorsDecision assemblyPass standingPass : Bool) : Bool :=
  let authorized := match committee with
    | .unrelated => false
    | _ => true
  authorized && reviewedAndRevisedPerComments && report && directorsDecision && (assemblyPass || standingPass)
theorem standingCommitteePassageSuffices :
    resubmissionReady .legal true true true false true = true := rfl
example : resubmissionReady .ethnicForeignOverseas true true true true false = true := rfl
example : resubmissionReady .otherRelevant true true false true false = false := rfl

/- 原文
第四十七条　自治州人民代表大会及其常务委员会制定的法规的解释权属于常务委员会。常务委员会对法规的解释同法规具有同等效力。
-/

/- 解释机关与效力。州常委会解释州人大及其常委会制定的法规，该解释与法规同等效力 -/
inductive Organ where
  | prefecturalAssembly | prefecturalStandingCommittee | other
def interpretationHasEqualForce (enactor interpreter : Organ) : Bool :=
  match enactor, interpreter with
  | .prefecturalAssembly, .prefecturalStandingCommittee
  | .prefecturalStandingCommittee, .prefecturalStandingCommittee => true
  | _, _ => false
theorem standingCommitteeInterpretationHasEqualForce :
    interpretationHasEqualForce .prefecturalAssembly .prefecturalStandingCommittee = true := rfl
example : interpretationHasEqualForce .prefecturalStandingCommittee .prefecturalStandingCommittee = true := rfl
example : interpretationHasEqualForce .prefecturalAssembly .prefecturalAssembly = false := rfl

/- 原文
第五十四条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本州行政区域或者有关区域内实施。
-/

/- 区域协同立法。根据区域协调发展需要与有关设区市或自治州人大及其常委会协同制定地方性法规 -/
inductive Partner where
  | relevantDistrictedCity | relevantAutonomousPrefecture | other
inductive Region where
  | ownPrefecture | relevantRegion | other
def regionalLegislationPermitted (need : Bool) (partner : Partner) (region : Region) : Bool :=
  match partner, region with
  | .other, _ | _, .other => false
  | _, _ => need
theorem relevantRegionPermitted :
    regionalLegislationPermitted true .relevantAutonomousPrefecture .relevantRegion = true := rfl
example : regionalLegislationPermitted true .relevantDistrictedCity .ownPrefecture = true := rfl
example : regionalLegislationPermitted false .relevantDistrictedCity .ownPrefecture = false := rfl

/- 原文
第五十八条　本条例自公布之日起施行。
-/

/- 施行起点。法规档案所载公布日为2025年4月1日，条例自该日起施行 -/
def commencementReached (dateYYYYMMDD : Nat) : Bool :=
  decide (20250401 ≤ dateYYYYMMDD)
theorem publicationDayStartsApplication : commencementReached 20250401 = true := by decide
example : commencementReached 20250402 = true := by decide
example : commencementReached 20250331 = false := by decide

end LocalLaw.«云南省».«红河哈尼族彝族自治州».«红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例»
