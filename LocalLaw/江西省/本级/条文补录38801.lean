import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第二十三条（节选）　以代销或者联营等形式销售产品者，承担本条例规定的销售者同样的产品质量责任和义务。
代销或联营的产品质量责任
-/
-- 仅处理明列两类销售形式与一般销售者承担同样责任的情形。
def appliesTo_4fa737f7272e_23 (productSeller consignment jointOperation : Bool) : Bool :=
  productSeller && (consignment || jointOperation)
theorem rule_4fa737f7272e_23 : appliesTo_4fa737f7272e_23 true false true = true ∧ appliesTo_4fa737f7272e_23 false false true = false := by decide
example : appliesTo_4fa737f7272e_23 true false true = true := by decide
example : appliesTo_4fa737f7272e_23 true true false = true := by decide
example : appliesTo_4fa737f7272e_23 false false true = false := by decide
example : appliesTo_4fa737f7272e_23 true false false = false := by decide

end LocalLaw.Supplement
