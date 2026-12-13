import Std

/- 《鄂尔多斯市城市园林绿化条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2025-10-17，施行日 2025-10-17
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市城市园林绿化条例»

/- 原文
第十七条　规划区内生产绿地总面积应当不低于建成区总面积的百分之二。
-/

/- 规划区生产绿地。生产绿地总面积至少为建成区总面积的百分之二。 -/
def productionGreenAreaComplies (green built : Nat) : Prop :=
  2 * built ≤ 100 * green

theorem productionGreenAreaMonotone {small large built : Nat}
    (h : productionGreenAreaComplies small built) (hArea : small ≤ large) :
    productionGreenAreaComplies large built :=
  Nat.le_trans h (Nat.mul_le_mul_left 100 hArea)

example : productionGreenAreaComplies 2 100 := by
  unfold productionGreenAreaComplies
  decide

example : ¬ productionGreenAreaComplies 1 100 := by
  unfold productionGreenAreaComplies
  decide

/- 原文
第三十五条　违反本条例第二十条第三款规定，城市园林绿化工程未在主体工程竣工后的第一个绿化季节内完成的，责令限期改正，处绿化工程造价百分之五以上百分之十以下的罚款。
-/

/- 逾期完成的绿化工程。违反所引条款且逾期的，责令限期改正并处工程造价百分之五至百分之十的罚款。 -/
def landscapingRemedyComplies
    (violation late correctionOrdered : Bool) (cost fine : Nat) : Prop :=
  violation = true ∧ late = true ∧ correctionOrdered = true ∧
    5 * cost ≤ 100 * fine ∧ 100 * fine ≤ 10 * cost

theorem landscapingFineBounds {violation late correctionOrdered : Bool} {cost fine : Nat}
    (h : landscapingRemedyComplies violation late correctionOrdered cost fine) :
    5 * cost ≤ 100 * fine ∧ 100 * fine ≤ 10 * cost :=
  h.2.2.2

example : landscapingRemedyComplies true true true 100 10 := by
  unfold landscapingRemedyComplies
  decide

example : ¬ landscapingRemedyComplies true true true 100 11 := by
  unfold landscapingRemedyComplies
  decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市城市园林绿化条例»
