import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第四十八条（节选）　常务委员会组成人员、列席会议的人员在常务委员会会议上的发言，由会议工作人员记录，经发言人核对签字后，编印会议简报和存档。
发言记录核对与会后处理
-/
-- 同一会议发言先记录并由发言人核对签字，再编印简报和归档。顺序由外部事实核定。
def appliesTo_b7c33371cae0_48 (member attendee staffRecorded speakerVerified speakerSigned briefPrinted archived : Bool) : Bool :=
  (member || attendee) && staffRecorded && speakerVerified && speakerSigned && briefPrinted && archived
theorem rule_b7c33371cae0_48 : appliesTo_b7c33371cae0_48 false true true true true true true = true ∧ appliesTo_b7c33371cae0_48 false false true true true true true = false := by decide
example : appliesTo_b7c33371cae0_48 false true true true true true true = true := by decide
example : appliesTo_b7c33371cae0_48 true false true true true true true = true := by decide
example : appliesTo_b7c33371cae0_48 false false true true true true true = false := by decide
example : appliesTo_b7c33371cae0_48 false true false true true true true = false := by decide
example : appliesTo_b7c33371cae0_48 false true true false true true true = false := by decide
example : appliesTo_b7c33371cae0_48 false true true true false true true = false := by decide
example : appliesTo_b7c33371cae0_48 false true true true true false true = false := by decide
example : appliesTo_b7c33371cae0_48 false true true true true true false = false := by decide

end LocalLaw.Supplement
