import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第十三条（节选）　特别保护区：\（一）外城垣、内城垣及其内外两侧各5米以内；
特别保护区城垣两侧
-/
-- 特别保护区城垣两侧。仅第一项内外城垣两侧，按距墙厘米数核对。
def specialWalls_65200513a5f1_13 (innerOrOuterWallSide : Bool) (cm : Nat) : Bool :=
  innerOrOuterWallSide && decide (cm ≤ 500)
theorem rule_65200513a5f1_13 : specialWalls_65200513a5f1_13 true 500 = true ∧ specialWalls_65200513a5f1_13 true 501 = false := by decide
example : specialWalls_65200513a5f1_13 true 500 = true := by decide
example : specialWalls_65200513a5f1_13 true 0 = true := by decide
example : specialWalls_65200513a5f1_13 true 501 = false := by decide
example : specialWalls_65200513a5f1_13 false 500 = false := by decide

end LocalLaw.Supplement
