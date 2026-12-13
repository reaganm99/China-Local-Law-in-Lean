import Std

/- 《大同市乡镇人民代表大会工作条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
-/

namespace LocalLaw.«山西省».«大同市».«大同市乡镇人民代表大会工作条例»

/- 原文
第六条　乡、镇人民代表大会会议每年一般应当举行两次。
经过五分之一以上代表提议，可以临时召开人民代表大会会议。
-/

/- 乡镇人民代表大会临时会议的代表联名门槛。五分之一以上代表提议时，可以临时召开会议。 -/
def temporarySessionProposalThreshold (proposing total : Nat) : Prop :=
  0 < total ∧ total ≤ 5 * proposing

theorem exactFifthQualifiesForTemporarySession (proposing : Nat)
    (positive : 0 < 5 * proposing) :
    temporarySessionProposalThreshold proposing (5 * proposing) :=
  ⟨positive, Nat.le_refl _⟩

example : temporarySessionProposalThreshold 6 30 := by
  unfold temporarySessionProposalThreshold
  decide
example : ¬ temporarySessionProposalThreshold 5 30 := by
  unfold temporarySessionProposalThreshold
  decide

/- 原文
第八条　乡、镇人民代表大会会议的会期，由主席团根据会议的议程决定，每年的第一次会议时间一般不应当少于二天，第二次会议时间一般不应当少于一天。
-/

/- 乡镇人民代表大会每年第一次及第二次会议的一般会期。每年第一次会议的一般会期下限是二天，第二次是一天。 -/
inductive AnnualSession where
  | first
  | second

def meetsOrdinarySessionMinimum (session : AnnualSession) (days : Nat) : Prop :=
  match session with
  | .first => 2 ≤ days
  | .second => 1 ≤ days

theorem firstSessionMinimumImpliesSecondSessionMinimum (days : Nat)
    (first : meetsOrdinarySessionMinimum .first days) :
    meetsOrdinarySessionMinimum .second days :=
  Nat.le_trans (by decide : 1 ≤ 2) first

example : meetsOrdinarySessionMinimum .first 2 := by
  unfold meetsOrdinarySessionMinimum
  decide
example : ¬ meetsOrdinarySessionMinimum .first 1 := by
  unfold meetsOrdinarySessionMinimum
  decide
example : meetsOrdinarySessionMinimum .second 1 := by
  unfold meetsOrdinarySessionMinimum
  decide

end LocalLaw.«山西省».«大同市».«大同市乡镇人民代表大会工作条例»
