import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第二十五条（节选）　禁止经营下列畜产品：（一）无检疫证明、验讫标志的；
畜产品经营中缺少两项凭据的禁止分支
-/
-- 仅判定检疫证明和验讫标志均缺失的情形，对只缺一项不作结论。
def appliesTo_5bf7acbd44e9_25 (tradingAnimalProducts certificate verificationMark : Bool) : Bool :=
  tradingAnimalProducts && !certificate && !verificationMark
theorem rule_5bf7acbd44e9_25 : appliesTo_5bf7acbd44e9_25 true false false = true ∧ appliesTo_5bf7acbd44e9_25 false false false = false := by decide
example : appliesTo_5bf7acbd44e9_25 true false false = true := by decide
example : appliesTo_5bf7acbd44e9_25 false false false = false := by decide
example : appliesTo_5bf7acbd44e9_25 true true false = false := by decide
example : appliesTo_5bf7acbd44e9_25 true false true = false := by decide

end LocalLaw.Supplement
