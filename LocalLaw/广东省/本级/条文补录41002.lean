import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第八条（节选）　海盐场应划定合理的保护区。盐场防护堤临海正面一千米以内和两侧五百米以内的潮间带（含纳潮沟、运输航道）及场外排洪沟，为盐场保护区。
海盐场保护区域
-/
-- 海盐场保护区域。分开场外排洪沟和堤外潮间带的两个方向，以整米表示相应距离。
def saltArea_c7a0b5ac66f3_8 (outsideDrain intertidal inFront atSide : Bool) (meters : Nat) : Bool :=
  outsideDrain || (intertidal && ((inFront && decide (meters ≤ 1000)) || (atSide && decide (meters ≤ 500))))
theorem rule_c7a0b5ac66f3_8 : saltArea_c7a0b5ac66f3_8 true false false false 1001 = true ∧ saltArea_c7a0b5ac66f3_8 false true true false 1001 = false := by decide
example : saltArea_c7a0b5ac66f3_8 true false false false 1001 = true := by decide
example : saltArea_c7a0b5ac66f3_8 false true true false 1000 = true := by decide
example : saltArea_c7a0b5ac66f3_8 false true false true 500 = true := by decide
example : saltArea_c7a0b5ac66f3_8 false true true false 1001 = false := by decide
example : saltArea_c7a0b5ac66f3_8 false true false true 501 = false := by decide
example : saltArea_c7a0b5ac66f3_8 false false true false 100 = false := by decide

end LocalLaw.Supplement
