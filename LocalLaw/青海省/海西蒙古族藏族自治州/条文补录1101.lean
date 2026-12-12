import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《海西蒙古族藏族自治州移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
原文节选
第六条（节选）　工会、共青团、妇联、残联等群团组织应当发挥自身优势，组织开展移风易俗主题实践、教育培训、志愿服务、爱心公益等活动。
并列两项任务
-/
def check_23e49bfa13ee_6 : Rule := ⟨"工会、共青团、妇联、残联等群团组织", "发挥自身优势", "组织开展移风易俗主题实践、教育培训、志愿服务、爱心公益等活动", []⟩
theorem rule_23e49bfa13ee_6 (x : Record) :
    review check_23e49bfa13ee_6 x = .missing ↔ gap check_23e49bfa13ee_6 x :=
  missing_iff check_23e49bfa13ee_6 x
example : tests check_23e49bfa13ee_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
