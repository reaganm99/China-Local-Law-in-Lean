import Std

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
楚雄彝族自治州人民代表大会 · 索引公布日 2025-04-10，施行日 2025-04-10
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
-/

namespace LocalLaw.«云南省».«楚雄彝族自治州».«楚雄彝族自治州人民代表大会及其常务委员会立法条例»

/- 原文
第二条　自治州地方性法规、自治条例和单行条例（以下统称法规）的制定、修改和废止，适用本条例。
-/

/- 法规制定、修改和废止。三类自治州法规的制定、修改和废止适用本条例 -/
inductive Instrument where
  | localRegulation | autonomyOrdinance | separateOrdinance | other
inductive Action where
  | enact | amend | repeal | interpret
def ordinanceApplies : Instrument → Action → Bool
  | .other, _ => false
  | _, .interpret => false
  | _, _ => true
theorem scopeOfLegislativeOrdinance (kind : Instrument) :
    ordinanceApplies kind .interpret = false := by cases kind <;> rfl
example : ordinanceApplies .autonomyOrdinance .amend = true := rfl
example : ordinanceApplies .other .repeal = false := rfl

/- 原文
第八条　自治州人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议和研究法规案的职权。
自治州自治条例、单行条例草案由自治州人民代表大会民族与外事侨务委员会（以下简称民族与外事侨务委员会）负责审议。地方性法规草案由自治州人民代表大会法制委员会（以下简称法制委员会）负责统一审议。
-/

/- 有关委员会审议职责。按法规草案类型确定负责审议的委员会 -/
inductive DraftKind where
  | localRegulation | autonomyOrdinance | separateOrdinance
inductive Committee where
  | legalAffairs | ethnicForeignOverseasAffairs
def draftReviewer : DraftKind → Committee
  | .localRegulation => .legalAffairs
  | _ => .ethnicForeignOverseasAffairs
theorem localDraftReviewedByLegalCommittee :
    draftReviewer .localRegulation = .legalAffairs := rfl
example : draftReviewer .separateOrdinance = .ethnicForeignOverseasAffairs := rfl
example : draftReviewer .autonomyOrdinance ≠ .legalAffairs := by intro h; cases h

/- 原文
第九条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排。未列入立法规划的法规项目一般不列入年度立法计划，未列入年度立法计划的法规项目一般不列入常务委员会会议议程。
-/

/- 立法项目的一般安排。规划和年度计划构成通常的安排层级 -/
def normalLegislativeArrangement (inProgram inAnnualPlan onAgenda : Bool) : Bool :=
  (!inAnnualPlan || inProgram) && (!onAgenda || inAnnualPlan)
theorem agendaNormallyRequiresAnnualPlan (inProgram : Bool) :
    normalLegislativeArrangement inProgram false true = false := by cases inProgram <;> rfl
example : normalLegislativeArrangement true true true = true := rfl
example : normalLegislativeArrangement false true false = false := rfl

/- 原文
第四十一条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。
-/

/- 地方性法规案第三次及以后审议。法制委员会作修改情况报告，分组会议审议修改稿 -/
def laterReadingMeetsProcedure (reading : Nat) (legalReport groupReview : Bool) : Bool :=
  if reading ≥ 3 then legalReport && groupReview else true
theorem thirdReadingRequiresReportAndGroupReview (report review : Bool) :
    laterReadingMeetsProcedure 3 report review = (report && review) := rfl
example : laterReadingMeetsProcedure 3 true true = true := rfl
example : laterReadingMeetsProcedure 4 true false = false := rfl

/- 原文
第四十六条　报请批准的法规，省人民代表大会常务委员会审议、审查后退回修改的，由民族与外事侨务委员会、法制委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由自治州人民代表大会或者常务委员会审议通过后，重新报请批准。
-/

/- 退回修改后重新报批。退回修改的法规须完成有关委员会审议修改并报告、主任会议决定及州人大或其常委会审议通过 -/
def returnedRegulationReady (committeesRevisedAndReported directorsDecided
    assemblyPassed standingCommitteePassed : Bool) : Bool :=
  committeesRevisedAndReported && directorsDecided && (assemblyPassed || standingCommitteePassed)
theorem resubmissionRequiresPrefecturePassage (revised decided : Bool) :
    returnedRegulationReady revised decided false false = false := by
  cases revised <;> cases decided <;> rfl
example : returnedRegulationReady true true false true = true := rfl
example : returnedRegulationReady true false true false = false := rfl

/- 原文
第五十五条　自治州人民代表大会及其常务委员会制定的法规解释权属于常务委员会。常务委员会对法规的解释同法规具有同等效力。
-/

/- 法规解释权及解释效力。州人大及其常委会制定的法规由常委会解释，解释效力等同于法规 -/
inductive Interpreter where
  | standingCommittee | other
def interpretationHasRegulationEffect (coveredRegulation : Bool) : Interpreter → Bool
  | .standingCommittee => coveredRegulation
  | .other => false
theorem standingInterpretationHasEqualEffect :
    interpretationHasRegulationEffect true .standingCommittee = true := rfl
example : interpretationHasRegulationEffect true .standingCommittee = true := rfl
example : interpretationHasRegulationEffect true .other = false := rfl

/- 原文
第五十七条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本州行政区域或者有关区域内实施。
-/

/- 区域协同立法的地域范围。按区域协调发展需要开展协同立法，地方性法规可在本州行政区域或有关区域实施 -/
def coordinatedRegulationAllowed (regionalNeed relevantPartner inPrefecture inRelevantRegion : Bool) : Bool :=
  regionalNeed && relevantPartner && (inPrefecture || inRelevantRegion)
theorem coordinationRequiresRegionalNeed (partner localArea relatedArea : Bool) :
    coordinatedRegulationAllowed false partner localArea relatedArea = false := rfl
example : coordinatedRegulationAllowed true true false true = true := rfl
example : coordinatedRegulationAllowed true true false false = false := rfl

/- 原文
第六十二条　本条例自公布之日起施行。
-/

/- 施行日期。以档案所载公布日2025年4月10日为施行起点 -/
def reachesCommencement (yyyymmdd : Nat) : Bool :=
  decide (20250410 ≤ yyyymmdd)
theorem publicationDayBeginsOperation : reachesCommencement 20250410 = true := rfl
example : reachesCommencement 20250409 = false := rfl
example : reachesCommencement 20250411 = true := rfl

end LocalLaw.«云南省».«楚雄彝族自治州».«楚雄彝族自治州人民代表大会及其常务委员会立法条例»
