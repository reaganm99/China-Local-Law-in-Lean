import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第六条（节选）　自治州房地产主管部门、县（市）物业主管部门应当开展物业管理法律法规以及相关政策的宣传、培训，引导业主和物业服务人依法行使权利、履行义务，加强行业诚信管理，促进物业服务人依法经营、诚信服务，维护市场秩序和公平竞争，推动物业管理行业健康发展。
并列六项任务
-/
def check_964f80f2700f_6 : Rule := ⟨"自治州房地产主管部门、县（市）物业主管部门", "开展物业管理法律法规以及相关政策的宣传、培训", "引导业主和物业服务人依法行使权利、履行义务", ["加强行业诚信管理", "促进物业服务人依法经营、诚信服务", "维护市场秩序和公平竞争", "推动物业管理行业健康发展"]⟩
theorem rule_964f80f2700f_6 (x : Record) :
    review check_964f80f2700f_6 x = .missing ↔ gap check_964f80f2700f_6 x :=
  missing_iff check_964f80f2700f_6 x
example : tests check_964f80f2700f_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
