import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第二十三条（节选）　企业在停产整顿或者进入破产程序期间、职工整体或者部分待岗等特殊情况下，致使职工代表大会不能正常开展活动或者不能按时换届的，职工代表资格应予保留，继续履行职责。
特殊情形下的职工代表资格保留
-/
-- 两类不能正常履职的后果必须由同一特殊情况造成，保留资格并继续履职。
def appliesTo_b25e711425e5_23 (rectification bankruptcyProcess workerStandby otherSpecial preventsMeetings preventsElections : Bool) : Bool :=
  (rectification || bankruptcyProcess || workerStandby || otherSpecial) && (preventsMeetings || preventsElections)
theorem rule_b25e711425e5_23 : appliesTo_b25e711425e5_23 false false false true false true = true ∧ appliesTo_b25e711425e5_23 false false false false false true = false := by decide
example : appliesTo_b25e711425e5_23 false false false true false true = true := by decide
example : appliesTo_b25e711425e5_23 false false false true true false = true := by decide
example : appliesTo_b25e711425e5_23 false false true false false true = true := by decide
example : appliesTo_b25e711425e5_23 false false true false true false = true := by decide
example : appliesTo_b25e711425e5_23 false true false false false true = true := by decide
example : appliesTo_b25e711425e5_23 false true false false true false = true := by decide
example : appliesTo_b25e711425e5_23 true false false false false true = true := by decide
example : appliesTo_b25e711425e5_23 true false false false true false = true := by decide
example : appliesTo_b25e711425e5_23 false false false false false true = false := by decide
example : appliesTo_b25e711425e5_23 false false false true false false = false := by decide

end LocalLaw.Supplement
