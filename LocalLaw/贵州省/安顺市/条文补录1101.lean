import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文节选
第四十八条（节选）　旅游、市场监管、交通等部门应当构建旅游纠纷多元化解机制，推动旅游行业协会、消费者协会参与旅游纠纷解决。
并列两项任务
-/
def check_285f6b16bec4_48 : Rule := ⟨"旅游、市场监管、交通等部门", "构建旅游纠纷多元化解机制", "推动旅游行业协会、消费者协会参与旅游纠纷解决", []⟩
theorem rule_285f6b16bec4_48 (x : Record) :
    review check_285f6b16bec4_48 x = .missing ↔ gap check_285f6b16bec4_48 x :=
  missing_iff check_285f6b16bec4_48 x
example : tests check_285f6b16bec4_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
