import Std

/- 《河北省人民代表大会常务委员会议事规则》
河北省人民代表大会常务委员会 · 索引公布日 2018-05-31，施行日 2018-05-31
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
-/

namespace LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会议事规则»

/- 原文
第十一条　对初步拟定为常务委员会会议议题的法规案和具有法规性质的决议、决定案，报请批准的地方性法规、自治条例和单行条例，除特殊情况外，应当在常务委员会举行会议的七日前，由办公厅将文本和其他有关材料发给常务委员会组成人员。
-/

/- 指定拟列会议议题材料的送交期限。无特殊情况且属于本条列举的初拟会议议题时，办公厅须至少提前七日送交材料 -/
def meetsMaterialDeadline (coveredTopic specialCase : Bool) (daysAhead : Nat) : Prop :=
  coveredTopic = true → specialCase = false → 7 ≤ daysAhead

theorem ordinaryCoveredMaterialsSentSevenDaysAhead (daysAhead : Nat)
    (h : meetsMaterialDeadline true false daysAhead) : 7 ≤ daysAhead :=
  h rfl rfl

example : meetsMaterialDeadline true false 7 := by
  unfold meetsMaterialDeadline
  decide
example : ¬ meetsMaterialDeadline true false 6 := by
  unfold meetsMaterialDeadline
  decide
example : meetsMaterialDeadline true true 6 := by
  unfold meetsMaterialDeadline
  decide

/- 原文
第十八条　主任会议、专门委员会、省人民政府，或者常务委员会组成人员五人以上联名，可以向常务委员会提出属于常务委员会职权范围内的议案。
-/

/- 议案提出主体与职权范围。属于常委会职权范围的议案可由主任会议、专门委员会、省人民政府提出，或由至少五名常委会组成人员联名提出 -/
inductive MotionProposer where
  | chairsCouncil
  | specialCommittee
  | provincialGovernment
  | jointMembers (count : Nat)

def canProposeMotion (proposer : MotionProposer) (withinJurisdiction : Bool) : Prop :=
  withinJurisdiction = true ∧
    match proposer with
    | .chairsCouncil | .specialCommittee | .provincialGovernment => True
    | .jointMembers count => 5 ≤ count

theorem validJointMotionNeedsJurisdictionAndFiveMembers (count : Nat)
    (withinJurisdiction : Bool)
    (h : canProposeMotion (.jointMembers count) withinJurisdiction) :
    withinJurisdiction = true ∧ 5 ≤ count := h

example : canProposeMotion (.jointMembers 5) true := by
  unfold canProposeMotion
  decide
example : ¬ canProposeMotion (.jointMembers 4) true := by
  unfold canProposeMotion
  decide
example : ¬ canProposeMotion .provincialGovernment false := by
  unfold canProposeMotion
  decide

end LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会议事规则»
