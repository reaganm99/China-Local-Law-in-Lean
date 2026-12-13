import Std

/- 《太原市农村自建房管理服务条例》
太原市人民代表大会常务委员会 · 索引公布日 2022-01-17，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
-/

namespace LocalLaw.«山西省».«太原市».«太原市农村自建房管理服务条例»

/- 原文
第十四条　村民一户只能拥有一处宅基地。新申请宅基地面积每户不得超过省规定的面积。
-/

/- 宅基地数量和新申请面积。村民一户最多拥有一处宅基地，新申请面积上限采用省规定的数值 -/
def homesteadLimits (held requested provincialLimit : Nat) : Prop :=
  held ≤ 1 ∧ requested ≤ provincialLimit

theorem homesteadLimits_iff (held requested provincialLimit : Nat) :
    homesteadLimits held requested provincialLimit ↔
      held ≤ 1 ∧ requested ≤ provincialLimit := by
  rfl

example : homesteadLimits 1 100 100 := by
  unfold homesteadLimits
  decide

example : ¬ homesteadLimits 2 100 100 := by
  unfold homesteadLimits
  decide

example : ¬ homesteadLimits 1 101 100 := by
  unfold homesteadLimits
  decide

/- 原文
第二十条　经批准用地建房的建房人，应当在开工前向乡（镇）人民政府申请划定宅基地用地范围，乡（镇）人民政府进行开工查验，实地确定建房位置。
-/

/- 开工前申请划定用地范围。已获用地建房批准的建房人，应在开工前向乡镇人民政府申请划定宅基地用地范围 -/
def preconstructionApplication (approved beforeStart toTownship : Bool) : Prop :=
  approved = true → beforeStart = true ∧ toTownship = true

theorem preconstructionApplication_iff (beforeStart toTownship : Bool) :
    preconstructionApplication true beforeStart toTownship ↔
      beforeStart = true ∧ toTownship = true := by
  simp [preconstructionApplication]

example : preconstructionApplication true true true := by
  unfold preconstructionApplication
  decide

example : ¬ preconstructionApplication true false true := by
  unfold preconstructionApplication
  decide

example : ¬ preconstructionApplication true true false := by
  unfold preconstructionApplication
  decide

end LocalLaw.«山西省».«太原市».«太原市农村自建房管理服务条例»
