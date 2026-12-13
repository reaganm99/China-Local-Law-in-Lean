import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第二十条（节选）　私营企业不得与员工签订免除或者减轻其对员工因安全生产事故伤亡依法应当承担责任的协议。
私营企业生产事故免责协议
-/
-- 只核对涉及员工事故伤亡法定责任的禁止签订条款。
def appliesTo_7a9b32ae00ee_20 (privateEnterprise employee statutoryAccidentLiability waiver reduction : Bool) : Bool :=
  privateEnterprise && employee && statutoryAccidentLiability && (waiver || reduction)
theorem rule_7a9b32ae00ee_20 : appliesTo_7a9b32ae00ee_20 true true true false true = true ∧ appliesTo_7a9b32ae00ee_20 false true true false true = false := by decide
example : appliesTo_7a9b32ae00ee_20 true true true false true = true := by decide
example : appliesTo_7a9b32ae00ee_20 true true true true false = true := by decide
example : appliesTo_7a9b32ae00ee_20 false true true false true = false := by decide
example : appliesTo_7a9b32ae00ee_20 true false true false true = false := by decide
example : appliesTo_7a9b32ae00ee_20 true true false false true = false := by decide
example : appliesTo_7a9b32ae00ee_20 true true true false false = false := by decide

end LocalLaw.Supplement
