import Std

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
迪庆藏族自治州人民代表大会 · 索引公布日 2025-04-01，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
-/

namespace LocalLaw.«云南省».«迪庆藏族自治州».«迪庆藏族自治州人民代表大会及其常务委员会立法条例»

/- 原文
第二条　自治州地方性法规、自治条例和单行条例（以下统称法规）的制定、修改和废止，适用本条例。
-/

/- 法规及立法行为。三种法规的制定、修改和废止均适用条例 -/
inductive Instrument where
  | localRegulation | autonomyRegulation | separateRegulation | other
inductive LegislativeAct where
  | enact | amend | repeal | interpret
def inScope : Instrument → LegislativeAct → Bool
  | .other, _ | _, .interpret => false
  | _, _ => true
theorem amendmentInScope : inScope .autonomyRegulation .amend = true := rfl
example : inScope .separateRegulation .repeal = true := rfl
example : inScope .other .enact = false := rfl

/- 原文
第八条　自治州人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究法规案的职权。
地方性法规草案由自治州人民代表大会法制委员会（以下简称法制委员会）负责统一审议，自治条例、单行条例草案由自治州人民代表大会民族宗教与外事华侨委员会（以下简称民宗与外侨委员会）负责审议。
-/

/- 草案分工。地方性法规草案由法制委员会统一审议，自治条例和单行条例由民宗与外侨委员会审议 -/
inductive DraftKind where
  | localRegulation | autonomyRegulation | separateRegulation
inductive Committee where
  | legalAffairs | ethnicReligiousForeignAndOverseasAffairs
def reviewingCommittee : DraftKind → Committee
  | .localRegulation => .legalAffairs
  | .autonomyRegulation | .separateRegulation => .ethnicReligiousForeignAndOverseasAffairs
theorem autonomyAndSeparateSameCommittee :
    reviewingCommittee .autonomyRegulation = reviewingCommittee .separateRegulation := rfl
example : reviewingCommittee .localRegulation = .legalAffairs := rfl
example : reviewingCommittee .separateRegulation ≠ .legalAffairs := by intro h; cases h

/- 原文
第九条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的法规项目，一般不列入常务委员会会议议程。
-/

/- 常务委员会会议议程。项目未列入年度计划时通常不列入议程 -/
inductive AgendaDefault where
  | normallyExcluded | noExclusionOnThisGround
def agendaDefault (inAnnualPlan : Bool) : AgendaDefault :=
  if inAnnualPlan then .noExclusionOnThisGround else .normallyExcluded
theorem unplannedProjectNormallyExcluded :
    agendaDefault false = .normallyExcluded := rfl
example : agendaDefault true = .noExclusionOnThisGround := rfl
example : agendaDefault false ≠ .noExclusionOnThisGround := by intro h; cases h

/- 原文
第三十七条　常务委员会会议对地方性法规案进行第三次审议和多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。
-/

/- 地方性法规案第三次及之后审议。达到第三次审议时，法制委员会报告修改情况，分组会议审议修改稿 -/
def laterReviewSteps (localDraft : Bool) (reading : Nat) : Bool × Bool :=
  if localDraft && decide (3 ≤ reading) then (true, true) else (false, false)
theorem thirdOrLaterRequiresBoth (reading : Nat) (h : 3 ≤ reading) :
    laterReviewSteps true reading = (true, true) := by
  simp [laterReviewSteps, h]
example : laterReviewSteps true 4 = (true, true) := rfl
example : laterReviewSteps true 2 = (false, false) := rfl

/- 原文
第四十六条　报请批准的法规，省人民代表大会常务委员会审议、审查后退回修改的，由有关委员会根据省人民代表大会常务委员会提出的修改意见，进行审议、修改，提出报告，经主任会议决定，由自治州人民代表大会或者常务委员会审议通过后，重新报请批准。
-/

/- 省级退回修改后的重新报批。有关委员会按退修意见审议修改并报告，经主任会议决定、州人大或其常委会审议通过后重新报批 -/
def readyForResubmission (returnedForRevision revisionAndReport directorsDecided
    congressPassed standingCommitteePassed : Bool) : Bool :=
  returnedForRevision && revisionAndReport && directorsDecided &&
    (congressPassed || standingCommitteePassed)
theorem directorsDecisionRequired (returned revision congress standing : Bool) :
    readyForResubmission returned revision false congress standing = false := by
  simp [readyForResubmission]
example : readyForResubmission true true true false true = true := rfl
example : readyForResubmission true true true false false = false := rfl

/- 原文
第五十一条　自治州人民代表大会及其常务委员会通过的法规解释权属于常务委员会。常务委员会对法规的解释同法规具有同等效力。
-/

/- 法规解释权限与效力。州人大及其常委会通过的法规由常委会解释，解释与法规效力相同 -/
inductive AdoptingBody where
  | congress | standingCommittee | other
def interpretationRule : AdoptingBody → Option (AdoptingBody × Bool)
  | .congress | .standingCommittee => some (.standingCommittee, true)
  | .other => none
theorem congressRegulationInterpretation :
    interpretationRule .congress = some (.standingCommittee, true) := rfl
example : interpretationRule .standingCommittee = some (.standingCommittee, true) := rfl
example : interpretationRule .other = none := rfl

/- 原文
第五十六条　本条例自公布之日起施行。
-/

/- 施行日期。条例从索引载明的公布日 2025 年 4 月 1 日起施行 -/
def effectiveStartingPublication (dateCode : Nat) : Bool :=
  decide (20250401 ≤ dateCode)
theorem appliesOnPublicationDay : effectiveStartingPublication 20250401 = true := rfl
example : effectiveStartingPublication 20250402 = true := rfl
example : effectiveStartingPublication 20250331 = false := rfl

end LocalLaw.«云南省».«迪庆藏族自治州».«迪庆藏族自治州人民代表大会及其常务委员会立法条例»
