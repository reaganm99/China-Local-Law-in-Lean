import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第十八条（节选）　畜禽凭检疫证明、畜禽产品凭检疫证明和验讫标志方可运输和销售，其中猪、牛、羊应当加施畜禽标识。
畜禽产品运输销售所需的凭证
-/
-- 仅检查畜禽产品运输或销售的证明和验讫标志要求，不判断活畜标识或是否最终准许运销。
def appliesTo_5bf7acbd44e9_18 (animalProduct transport sale certificate verificationMark : Bool) : Bool :=
  animalProduct && (transport || sale) && certificate && verificationMark
theorem rule_5bf7acbd44e9_18 : appliesTo_5bf7acbd44e9_18 true false true true true = true ∧ appliesTo_5bf7acbd44e9_18 false false true true true = false := by decide
example : appliesTo_5bf7acbd44e9_18 true false true true true = true := by decide
example : appliesTo_5bf7acbd44e9_18 true true false true true = true := by decide
example : appliesTo_5bf7acbd44e9_18 false false true true true = false := by decide
example : appliesTo_5bf7acbd44e9_18 true false false true true = false := by decide
example : appliesTo_5bf7acbd44e9_18 true false true false true = false := by decide
example : appliesTo_5bf7acbd44e9_18 true false true true false = false := by decide

end LocalLaw.Supplement
