import Std

/- 《齐齐哈尔市城市供热管理规定》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2017-08-30，施行日 2017-08-30
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市城市供热管理规定»

/- 原文
第十二条　热用户办理供热合同更名的，原热用户应当在办理更名手续前，与供热单位结清热费。
-/

/- 供热合同更名时原用户的结费义务。更名前应由原热用户向供热单位结清热费。 -/
def heatRenameCompliant (isRename settledByFormerUserWithSupplier : Bool)
    (settlementDay renameDay : Nat) : Prop :=
  isRename = true → settledByFormerUserWithSupplier = true ∧ settlementDay < renameDay

theorem settlementMustPrecedeRename (paid : Bool) (settled renamed : Nat)
    (late : renamed ≤ settled) : ¬ heatRenameCompliant true paid settled renamed := by
  intro compliant
  exact (Nat.not_lt_of_ge late) (compliant rfl).2

example : heatRenameCompliant true true 3 4 := by
  unfold heatRenameCompliant
  decide

example : ¬ heatRenameCompliant true true 4 4 := by
  unfold heatRenameCompliant
  decide

/- 原文
第十九条　有供热设施的阁楼、地下室，顶板下表面与地面的净高在1.2米（不含1.2米）以下的，不计算建筑面积；净高在1.2米（含1.2米）以上，2.1米（不含2.1米）以下的，按照建筑面积的二分之一计算；净高在2.1米（含2.1米）以上的，全部计入建筑面积。
-/

/- 有供热设施的阁楼、地下室的面积折算。用毫米表示净高，以半单位计表示折算比例，三个区间分别取 0、1、2。 -/
def heatedSpaceAreaHalfUnits (clearanceMm : Nat) : Nat :=
  if clearanceMm < 1200 then 0 else if clearanceMm < 2100 then 1 else 2

theorem intermediateClearanceCountsHalf (clearanceMm : Nat)
    (lower : 1200 ≤ clearanceMm) (upper : clearanceMm < 2100) :
    heatedSpaceAreaHalfUnits clearanceMm = 1 := by
  simp [heatedSpaceAreaHalfUnits, Nat.not_lt_of_ge lower, upper]

example : heatedSpaceAreaHalfUnits 1200 = 1 := by decide
example : heatedSpaceAreaHalfUnits 1199 ≠ 1 := by decide
example : heatedSpaceAreaHalfUnits 2100 = 2 := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市城市供热管理规定»
