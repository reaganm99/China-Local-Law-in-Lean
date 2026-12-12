import Std

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
齐齐哈尔市人民代表大会常务委员会 · 施行日 1998-08-18
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市梅里斯达斡尔族区条例»

/- 原文
第九条　梅里斯达斡尔族区人民代表大会代表中，各民族都应当有适当的名额，其中达斡尔族代表应占百分之二十以上。
-/

/- 区人大代表民族名额。代表总数须为正，达斡尔族代表占比至少为五分之一，且各民族名额适当。各民族名额是否适当作为输入。 -/
def congressComposition (total daur : Nat) (appropriateSeats : Bool) : Prop :=
  0 < total ∧ daur ≤ total ∧ total ≤ 5 * daur ∧ appropriateSeats = true

theorem congressDaurMinimum {total daur : Nat} {seats : Bool}
    (h : congressComposition total daur seats) : total ≤ 5 * daur :=
  h.2.2.1

example : congressComposition 20 4 true := by
  unfold congressComposition
  decide

example : ¬ congressComposition 21 4 true := by
  unfold congressComposition
  decide

/- 原文
第十条　梅里斯达斡尔族区人民代表大会常务委员会组成人员中，达斡尔族公民应当占百分之二十以上，其他少数民族也应有适当名额。区人大常务委员会中应当有达斡尔族公民担任主任或副主任。
-/

/- 区人大常委会组成人员及领导职务。达斡尔族组成人员须占至少五分之一，其他少数民族名额须适当，且主任与副主任至少有一个职务由达斡尔族公民担任。副主任输入表示是否至少有一位达斡尔族公民。 -/
def standingCommitteeComposition (total daur : Nat)
    (otherSeatsAppropriate chairDaur anyDeputyDaur : Bool) : Prop :=
  0 < total ∧ daur ≤ total ∧ total ≤ 5 * daur ∧
    otherSeatsAppropriate = true ∧ (chairDaur = true ∨ anyDeputyDaur = true)

theorem deputyRequiredIfChairNonDaur {total daur : Nat}
    {seats deputy : Bool} (h : standingCommitteeComposition total daur seats false deputy) :
    deputy = true := by
  rcases h.2.2.2.2 with hChair | hDeputy
  · cases hChair
  · exact hDeputy

example : standingCommitteeComposition 15 3 true false true := by
  unfold standingCommitteeComposition
  decide

example : ¬ standingCommitteeComposition 15 3 true false false := by
  unfold standingCommitteeComposition
  decide

/- 原文
第十一条　梅里斯达斡尔族区人民政府区长由达斡尔族公民担任，副区长中至少有一名达斡尔族公民。政府组成人员应配备一定比例的达斡尔族和其他少数民族干部。
-/

/- 区人民政府领导职务及组成人员。区长须为达斡尔族，且至少有一名达斡尔族副区长。达斡尔族干部及其他少数民族干部所占比例是否符合规定分别作为输入。 -/
def governmentComposition (headDaur : Bool) (daurDeputyCount : Nat)
    (daurRatioMet otherMinorityRatioMet : Bool) : Prop :=
  headDaur = true ∧ 1 ≤ daurDeputyCount ∧
    daurRatioMet = true ∧ otherMinorityRatioMet = true

theorem noDaurDistrictDeputyFails : ¬ governmentComposition true 0 true true := by
  unfold governmentComposition
  decide

example : governmentComposition true 1 true true := by
  unfold governmentComposition
  decide

example : ¬ governmentComposition true 1 true false := by
  unfold governmentComposition
  decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市梅里斯达斡尔族区条例»
