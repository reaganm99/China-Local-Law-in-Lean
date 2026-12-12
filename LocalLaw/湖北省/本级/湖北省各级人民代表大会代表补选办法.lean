import Std

/- 《湖北省各级人民代表大会代表补选办法》
湖北省人民代表大会常务委员会 · 索引公布日 2015-09-23
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286395e5229c
-/

namespace LocalLaw.«湖北省».«本级».«湖北省各级人民代表大会代表补选办法»

/- 原文
第四条　补选代表的代表候选人，可以由各政党、各人民团体联合或者单独提名推荐；也可以由选民或代表十人以上联名推荐。
县级以上地方各级人民代表大会常务委员会补选上一级人民代表大会的代表时，各政党、各人民团体可以联合或者单独推荐代表候选人；省、自治州、设区的市人民代表大会常务委员会组成人员五人以上，县级人民代表大会常务委员会组成人员三人以上，也可以联名推荐代表候选人。
推荐者应当向选民、代表或常务委员会组成人员介绍代表候选人的情况。
-/

/- 补选代表候选人的联名推荐。选民或代表联名的最低人数为十人；常委会补选上一级代表时，县级常委会组成人员最低三人，省、自治州、设区的市常委会组成人员最低五人。 -/
def voterOrDelegateJointNomination (signers : Nat) : Bool :=
  decide (10 ≤ signers)

inductive StandingCommitteeLevel where
  | county | province | autonomousPrefecture | cityWithDistricts

def committeeJointNomination (level : StandingCommitteeLevel) (signers : Nat) : Bool :=
  match level with
  | .county => decide (3 ≤ signers)
  | .province | .autonomousPrefecture | .cityWithDistricts => decide (5 ≤ signers)

theorem jointNominationThresholds (signers : Nat) :
    (committeeJointNomination .county signers = true ↔ 3 ≤ signers) ∧
    (committeeJointNomination .province signers = true ↔ 5 ≤ signers) ∧
    (committeeJointNomination .autonomousPrefecture signers = true ↔ 5 ≤ signers) ∧
    (committeeJointNomination .cityWithDistricts signers = true ↔ 5 ≤ signers) := by
  simp [committeeJointNomination]

example : voterOrDelegateJointNomination 10 = true ∧
    committeeJointNomination .county 3 = true := by decide
example : voterOrDelegateJointNomination 9 = false ∧
    committeeJointNomination .cityWithDistricts 4 = false := by decide

/- 原文
第六条　补选县、乡两级人民代表大会代表时，原选区应当重新核对选民名单，对选民变动情况进行补正，在选举日的十五日前予以公告。
代表候选人名单在选举日的十日以前公布。经民主协商后，在选举日三日前公布正式代表候选人名单。如果所提名的代表候选人数与应选代表名额相等的，也可以在选举日的三日前一次公布正式代表候选人名单。
-/

/- 县、乡两级人大补选的名单公告。选民名单核对补正后的公告提前至少十五日；通常提前至少十日公布候选人名单，民主协商后提前至少三日公布正式名单。提名人数与应选名额相等时，可以提前至少三日一次公布正式名单。 -/
def voterListTimely (daysBeforeElection : Nat) : Bool :=
  decide (15 ≤ daysBeforeElection)

def regularCandidatePublication
    (initialDays finalDays : Nat) (consultationCompletedBeforeFinal : Bool) : Bool :=
  decide (10 ≤ initialDays ∧ 3 ≤ finalDays) && consultationCompletedBeforeFinal

def singleCandidatePublication (nominated seats finalDays : Nat) : Bool :=
  decide (nominated = seats ∧ 3 ≤ finalDays)

theorem singlePublicationConditions (nominated seats finalDays : Nat) :
    singleCandidatePublication nominated seats finalDays = true ↔
      nominated = seats ∧ 3 ≤ finalDays := by
  simp [singleCandidatePublication]

example : voterListTimely 15 = true ∧ regularCandidatePublication 10 3 true = true ∧
    singleCandidatePublication 2 2 3 = true := by decide
example : voterListTimely 14 = false ∧ regularCandidatePublication 10 3 false = false ∧
    singleCandidatePublication 3 2 3 = false ∧ singleCandidatePublication 2 2 2 = false := by decide

end LocalLaw.«湖北省».«本级».«湖北省各级人民代表大会代表补选办法»
