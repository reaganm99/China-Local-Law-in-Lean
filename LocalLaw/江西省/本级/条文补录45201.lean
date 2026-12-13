import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第二十八条（节选）　出售或者运输的动物，经检疫符合下列条件的，出具动物检疫证明：（一）来自非封锁区及未发生相关动物疫情的饲养动物的单位和个人；
出具动物检疫证明的首项来源要求
-/
-- 仅检查第一项来源要求，非封锁区和来源饲养者未发生相关疫情均以外部认定输入，不据此认定可发证。
def appliesTo_e318118f0e45_28 (forSale forTransport outsideRestrictedZone noRelatedOutbreakAtSource : Bool) : Bool :=
  (forSale || forTransport) && outsideRestrictedZone && noRelatedOutbreakAtSource
theorem rule_e318118f0e45_28 : appliesTo_e318118f0e45_28 false true true true = true ∧ appliesTo_e318118f0e45_28 false false true true = false := by decide
example : appliesTo_e318118f0e45_28 false true true true = true := by decide
example : appliesTo_e318118f0e45_28 true false true true = true := by decide
example : appliesTo_e318118f0e45_28 false false true true = false := by decide
example : appliesTo_e318118f0e45_28 false true false true = false := by decide
example : appliesTo_e318118f0e45_28 false true true false = false := by decide

end LocalLaw.Supplement
