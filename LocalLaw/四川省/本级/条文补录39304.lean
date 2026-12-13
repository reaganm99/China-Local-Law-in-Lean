import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第五十二条（节选）　常务委员会任免的人员，由常务委员会发出任免通知，对决定任命和任命的人员颁发任命书。
任命书的颁发范围
-/
-- 只处理决定任命和任命人员的任命书，不将一般免职通知混作任命书。
def appliesTo_ccd1be703674_52 (standingCommitteeAction appointmentDecision appointment : Bool) : Bool :=
  standingCommitteeAction && (appointmentDecision || appointment)
theorem rule_ccd1be703674_52 : appliesTo_ccd1be703674_52 true false true = true ∧ appliesTo_ccd1be703674_52 false false true = false := by decide
example : appliesTo_ccd1be703674_52 true false true = true := by decide
example : appliesTo_ccd1be703674_52 true true false = true := by decide
example : appliesTo_ccd1be703674_52 false false true = false := by decide
example : appliesTo_ccd1be703674_52 true false false = false := by decide

end LocalLaw.Supplement
