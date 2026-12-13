import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《福建省第九届人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc51df3d50
原文节选
第九条（节选）　常务委员会组成人员因事外出时间较长的，应电话或函告常务委员会办公厅，以便于联系。
常务委员会组成人员外出告知
-/
-- 核对长时间因事外出时向常务委员会办公厅告知的两种方式。
def appliesTo_8230a356aaac_9 (member lengthyAbsence notifiesOffice byTelephone byLetter : Bool) : Bool :=
  member && lengthyAbsence && notifiesOffice && (byTelephone || byLetter)
theorem rule_8230a356aaac_9 : appliesTo_8230a356aaac_9 true true true false true = true ∧ appliesTo_8230a356aaac_9 false true true false true = false := by decide
example : appliesTo_8230a356aaac_9 true true true false true = true := by decide
example : appliesTo_8230a356aaac_9 true true true true false = true := by decide
example : appliesTo_8230a356aaac_9 false true true false true = false := by decide
example : appliesTo_8230a356aaac_9 true false true false true = false := by decide
example : appliesTo_8230a356aaac_9 true true false false true = false := by decide
example : appliesTo_8230a356aaac_9 true true true false false = false := by decide

end LocalLaw.Supplement
