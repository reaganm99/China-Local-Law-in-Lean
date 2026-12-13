import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第十一条（节选）　经营者不得销售明知是本条例第七条、第八条、第九条、第十条规定禁止行为所生产的商品。
经营者明知与禁止销售商品
-/
-- 分列第七至十条禁止行为生产的商品，须明知来源。
def appliesTo_edfff2d48ad5_11 (operator sale knowsOrigin underSeven underEight underNine underTen : Bool) : Bool :=
  operator && sale && knowsOrigin && (underSeven || underEight || underNine || underTen)
theorem rule_edfff2d48ad5_11 : appliesTo_edfff2d48ad5_11 true true true false false false true = true ∧ appliesTo_edfff2d48ad5_11 false true true false false false true = false := by decide
example : appliesTo_edfff2d48ad5_11 true true true false false false true = true := by decide
example : appliesTo_edfff2d48ad5_11 true true true false false true false = true := by decide
example : appliesTo_edfff2d48ad5_11 true true true false true false false = true := by decide
example : appliesTo_edfff2d48ad5_11 true true true true false false false = true := by decide
example : appliesTo_edfff2d48ad5_11 false true true false false false true = false := by decide
example : appliesTo_edfff2d48ad5_11 true false true false false false true = false := by decide
example : appliesTo_edfff2d48ad5_11 true true false false false false true = false := by decide
example : appliesTo_edfff2d48ad5_11 true true true false false false false = false := by decide

end LocalLaw.Supplement
