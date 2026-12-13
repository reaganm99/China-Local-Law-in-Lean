import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第九条（节选）　机动车更换发动机只能更换同型号或者同功率、同排量的，更换车身或者车架只能更换同型号的。
更换机动车发动机的参数限制
-/
-- 仅核对发动机更换的两种替代条件，车身及车架未纳入。
def appliesTo_01492ff1935c_9 (sameModel samePower sameDisplacement : Bool) : Bool :=
  sameModel || (samePower && sameDisplacement)
theorem rule_01492ff1935c_9 : appliesTo_01492ff1935c_9 false true true = true ∧ appliesTo_01492ff1935c_9 false false false = false := by decide
example : appliesTo_01492ff1935c_9 false true true = true := by decide
example : appliesTo_01492ff1935c_9 true false false = true := by decide
example : appliesTo_01492ff1935c_9 false false false = false := by decide
example : appliesTo_01492ff1935c_9 false false true = false := by decide
example : appliesTo_01492ff1935c_9 false true false = false := by decide

end LocalLaw.Supplement
