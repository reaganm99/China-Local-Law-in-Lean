import Std

/- 《吉林市人民代表大会专门委员会工作条例》
吉林市人民代表大会 · 索引公布日 2023-08-08，施行日 2023-08-08
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市人民代表大会专门委员会工作条例»

/- 原文
第十九条　专门委员会实行例会制。专门委员会会议，一般每季度举行一次。必要时，可随时召集。
专门委员会二分之一以上的组成人员提议召开专门委员会会议，主任委员应当召集。
-/

/- 第二款。达到组成人员二分之一的成员提议召开会议时，主任委员应当召集 -/
def CommitteeMembersTriggerMeeting (members proposers : Nat) : Prop :=
  0 < members ∧ proposers ≤ members ∧ members ≤ 2 * proposers

theorem oddCommitteeFloorHalfFallsShort (half : Nat) :
    ¬ CommitteeMembersTriggerMeeting (2 * half + 1) half := by
  unfold CommitteeMembersTriggerMeeting
  omega

example : CommitteeMembersTriggerMeeting 6 3 := by
  unfold CommitteeMembersTriggerMeeting
  decide
example : ¬ CommitteeMembersTriggerMeeting 7 3 := by
  unfold CommitteeMembersTriggerMeeting
  decide
example : CommitteeMembersTriggerMeeting 7 4 := by
  unfold CommitteeMembersTriggerMeeting
  decide

end LocalLaw.«吉林省».«吉林市».«吉林市人民代表大会专门委员会工作条例»


/- 《吉林市人民代表大会专门委员会工作条例》
吉林市人民代表大会 · 索引公布日 2023-08-08，施行日 2023-08-08
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市人民代表大会专门委员会工作条例».Extra2

/- 原文
第二条　吉林市人民代表大会各专门委员会，是市人民代表大会的组成部分和常设的专门机构，行使市人民代表大会及其常务委员会的部分职权。
-/

/- 专门委员会性质及职权。各专门委员会作为市人大的组成部分和常设机构，行使市人大及其常委会的部分职权。 -/
def congressSpecialCommitteeStatus (partOfCityCongress standingSpecializedBody exercisesPartOfCongressPowers exercisesPartOfStandingCommitteePowers : Bool) : Bool :=
  partOfCityCongress && standingSpecializedBody && exercisesPartOfCongressPowers && exercisesPartOfStandingCommitteePowers

theorem congressSpecialCommitteeStatusIff (partOfCityCongress standingSpecializedBody exercisesPartOfCongressPowers exercisesPartOfStandingCommitteePowers : Bool) :
    congressSpecialCommitteeStatus partOfCityCongress standingSpecializedBody exercisesPartOfCongressPowers exercisesPartOfStandingCommitteePowers = true ↔ partOfCityCongress = true ∧ standingSpecializedBody = true ∧ exercisesPartOfCongressPowers = true ∧ exercisesPartOfStandingCommitteePowers = true := by
  simp [congressSpecialCommitteeStatus, Bool.and_eq_true, and_assoc]

example : congressSpecialCommitteeStatus true true true true = true := by decide
example : congressSpecialCommitteeStatus false true true true = false := by decide
example : congressSpecialCommitteeStatus true false true true = false := by decide
example : congressSpecialCommitteeStatus true true false true = false := by decide
example : congressSpecialCommitteeStatus true true true false = false := by decide

/- 原文
第五条　各专门委员会，要依据法律赋予的职责和市人民代表大会的有关决议、决定，市人民代表大会常务委员会的总体安排开展工作。
-/

/- 工作依据。各专门委员会依照法定职责、市人大有关决议决定及常委会总体安排开展工作。 -/
def specialCommitteeWorkBasis (followsStatutoryDuties followsCityCongressResolutionsAndDecisions followsStandingCommitteeArrangement : Bool) : Bool :=
  followsStatutoryDuties && followsCityCongressResolutionsAndDecisions && followsStandingCommitteeArrangement

theorem specialCommitteeWorkBasisIff (followsStatutoryDuties followsCityCongressResolutionsAndDecisions followsStandingCommitteeArrangement : Bool) :
    specialCommitteeWorkBasis followsStatutoryDuties followsCityCongressResolutionsAndDecisions followsStandingCommitteeArrangement = true ↔ followsStatutoryDuties = true ∧ followsCityCongressResolutionsAndDecisions = true ∧ followsStandingCommitteeArrangement = true := by
  simp [specialCommitteeWorkBasis, Bool.and_eq_true, and_assoc]

example : specialCommitteeWorkBasis true true true = true := by decide
example : specialCommitteeWorkBasis false true true = false := by decide
example : specialCommitteeWorkBasis true false true = false := by decide
example : specialCommitteeWorkBasis true true false = false := by decide

/- 原文
第十一条　专门委员会主任委员主持委员会的工作，副主任委员协助主任委员工作。
-/

/- 主任与副主任职责。主任委员主持委员会工作，副主任委员协助主任委员。 -/
inductive CommitteeRole where
  | chair | deputyChair | member
  deriving DecidableEq
inductive CommitteeFunction where
  | presides | assistsChair | unspecified
  deriving DecidableEq
def committeeFunction : CommitteeRole → CommitteeFunction
  | .chair => .presides
  | .deputyChair => .assistsChair
  | .member => .unspecified
theorem chairPresidesIff (role : CommitteeRole) : committeeFunction role = .presides ↔ role = .chair := by
  cases role <;> decide
example : committeeFunction .deputyChair = .assistsChair := by decide
example : committeeFunction .deputyChair ≠ .presides := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市人民代表大会专门委员会工作条例».Extra2
