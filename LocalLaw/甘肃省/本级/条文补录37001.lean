import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第十三条（节选）　市（州）、县（市、区）每年从福利彩票、体育彩票公益金留成中分别提取百分之十，用于残疾人康复、教育、维权、专项救助和体育事业等。
两类彩票留成的分别提取
-/
-- 按列举的市县层级和同年金额，分别核对两类公益金留成，规定用途由外部核实。
def lotteryShares_f9605f80d088_13 (localLevel permittedUse : Bool) (welfare sports fromWelfare fromSports : Nat) : Bool :=
  localLevel && permittedUse && decide (10 * fromWelfare = welfare ∧ 10 * fromSports = sports)
theorem rule_f9605f80d088_13 : lotteryShares_f9605f80d088_13 true true 200 100 20 10 = true ∧ lotteryShares_f9605f80d088_13 true true 200 100 10 20 = false := by decide
example : lotteryShares_f9605f80d088_13 true true 200 100 20 10 = true := by decide
example : lotteryShares_f9605f80d088_13 true true 200 100 10 20 = false := by decide
example : lotteryShares_f9605f80d088_13 true false 200 100 20 10 = false := by decide
example : lotteryShares_f9605f80d088_13 false true 200 100 20 10 = false := by decide

end LocalLaw.Supplement
