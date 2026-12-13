import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第三十一条（节选）　违反本条例第十七条、第十八条的规定，无证生产繁殖和冷藏蚕种，或者对无证的生产单位发放原种的，没收蚕种及其收入，并处相当于违法所得二至五倍的罚款。
无证经营相关罚款区间
-/
-- 无证经营相关罚款区间。原文所引条款和具体违法事实已经核实，罚款与违法所得同单位，没收部分另计。
def unlicensedPenalty_d25c6b33b03c_31 (citedViolation : Bool) (gain fine : Nat) : Bool :=
  citedViolation && decide (2 * gain ≤ fine) && decide (fine ≤ 5 * gain)
theorem rule_d25c6b33b03c_31 : unlicensedPenalty_d25c6b33b03c_31 true 10 20 = true ∧ unlicensedPenalty_d25c6b33b03c_31 true 10 19 = false := by decide
example : unlicensedPenalty_d25c6b33b03c_31 true 10 20 = true := by decide
example : unlicensedPenalty_d25c6b33b03c_31 true 10 50 = true := by decide
example : unlicensedPenalty_d25c6b33b03c_31 true 10 19 = false := by decide
example : unlicensedPenalty_d25c6b33b03c_31 true 10 51 = false := by decide
example : unlicensedPenalty_d25c6b33b03c_31 false 10 30 = false := by decide

end LocalLaw.Supplement
