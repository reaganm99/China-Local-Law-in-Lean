import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第十四条（节选）　重点保护区：\（一）外城垣两侧、内城垣两侧、御花园围墙外侧距垣墙5至20米的范围；
重点保护区垣墙范围
-/
-- 重点保护区垣墙范围。限第一项两城垣两侧或御花园围墙外侧，按厘米闭区间检查，不解决与其他分区的交界归属。
def priorityWalls_65200513a5f1_14 (designatedWallSide : Bool) (cm : Nat) : Bool :=
  designatedWallSide && decide (500 ≤ cm) && decide (cm ≤ 2000)
theorem rule_65200513a5f1_14 : priorityWalls_65200513a5f1_14 true 500 = true ∧ priorityWalls_65200513a5f1_14 true 499 = false := by decide
example : priorityWalls_65200513a5f1_14 true 500 = true := by decide
example : priorityWalls_65200513a5f1_14 true 2000 = true := by decide
example : priorityWalls_65200513a5f1_14 true 499 = false := by decide
example : priorityWalls_65200513a5f1_14 true 2001 = false := by decide
example : priorityWalls_65200513a5f1_14 false 1000 = false := by decide

end LocalLaw.Supplement
