import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第二十九条（节选）　对染疫、病死、死因不明的畜禽以及其他不符合涉及人体健康和生命安全的强制性标准的畜产品，必须进行无害化处理，无法进行无害化处理的应当及时销毁。
无法无害化处理时的法定后续责任
-/
-- 限条列畜禽及其他不符合有关强制性标准的畜产品，仅核对触发及时销毁责任的前提。
def appliesTo_5bf7acbd44e9_29 (coveredLivestockOrProduct cannotRenderHarmless : Bool) : Bool :=
  coveredLivestockOrProduct && cannotRenderHarmless
theorem rule_5bf7acbd44e9_29 : appliesTo_5bf7acbd44e9_29 true true = true ∧ appliesTo_5bf7acbd44e9_29 false true = false := by decide
example : appliesTo_5bf7acbd44e9_29 true true = true := by decide
example : appliesTo_5bf7acbd44e9_29 false true = false := by decide
example : appliesTo_5bf7acbd44e9_29 true false = false := by decide

end LocalLaw.Supplement
