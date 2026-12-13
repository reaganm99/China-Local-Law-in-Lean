import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第三十一条（节选）　工资专项集体合同有效期为一至三年。
工资协商与集体合同的适用分支
-/
-- 工资专项集体合同期限的两个端点均含本数。
def wageTerm_872e9c994410_31 (months : Nat) : Bool :=
  decide (12 ≤ months ∧ months ≤ 36)
theorem rule_872e9c994410_31 : wageTerm_872e9c994410_31 12 = true ∧ wageTerm_872e9c994410_31 11 = false := by decide
example : wageTerm_872e9c994410_31 12 = true := by decide
example : wageTerm_872e9c994410_31 36 = true := by decide
example : wageTerm_872e9c994410_31 11 = false := by decide
example : wageTerm_872e9c994410_31 37 = false := by decide

end LocalLaw.Supplement
