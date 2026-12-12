import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第十一条（节选）　市人民政府有关部门应当建立政务服务事项容缺容错受理工作机制，制定容缺容错受理事项及申请材料目录并向社会公布。
并列两项任务
-/
def check_ad6a04e1e67a_11 : Rule := ⟨"市人民政府有关部门", "建立政务服务事项容缺容错受理工作机制", "制定容缺容错受理事项及申请材料目录并向社会公布", []⟩
theorem rule_ad6a04e1e67a_11 (x : Record) :
    review check_ad6a04e1e67a_11 x = .missing ↔ gap check_ad6a04e1e67a_11 x :=
  missing_iff check_ad6a04e1e67a_11 x
example : tests check_ad6a04e1e67a_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第二十条（节选）　市人力资源社会保障部门应当建立职业技能培训体系，鼓励和支持用人单位加强技能人才培训，健全技能人才引进、培养、使用、评价、激励和保障机制。
并列三项任务
-/
def check_ad6a04e1e67a_20 : Rule := ⟨"市人力资源社会保障部门", "建立职业技能培训体系", "鼓励和支持用人单位加强技能人才培训", ["健全技能人才引进、培养、使用、评价、激励和保障机制"]⟩
theorem rule_ad6a04e1e67a_20 (x : Record) :
    review check_ad6a04e1e67a_20 x = .missing ↔ gap check_ad6a04e1e67a_20 x :=
  missing_iff check_ad6a04e1e67a_20 x
example : tests check_ad6a04e1e67a_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
