import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第十五条（节选）　一般保护区：\（一）除特别保护区和重点保护区的都城遗址外城垣外侧20米以内的全部区域；
一般保护区外城垣外侧
-/
-- 一般保护区外城垣外侧。按厘米核对第一项并优先排除特别和重点保护区。
def ordinaryOuter_65200513a5f1_15 (outsideCapitalWall specialZone keyZone : Bool) (cm : Nat) : Bool :=
  outsideCapitalWall && !specialZone && !keyZone && decide (cm ≤ 2000)
theorem rule_65200513a5f1_15 : ordinaryOuter_65200513a5f1_15 true false false 2000 = true ∧ ordinaryOuter_65200513a5f1_15 true false false 2001 = false := by decide
example : ordinaryOuter_65200513a5f1_15 true false false 2000 = true := by decide
example : ordinaryOuter_65200513a5f1_15 true false false 600 = true := by decide
example : ordinaryOuter_65200513a5f1_15 true false false 2001 = false := by decide
example : ordinaryOuter_65200513a5f1_15 true true false 600 = false := by decide
example : ordinaryOuter_65200513a5f1_15 true false true 600 = false := by decide
example : ordinaryOuter_65200513a5f1_15 false false false 600 = false := by decide

end LocalLaw.Supplement
