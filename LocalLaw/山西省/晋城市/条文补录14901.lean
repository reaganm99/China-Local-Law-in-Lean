import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第三十八条（节选）　医疗保障部门应当根据养老机构设立和内设医疗机构特点，将符合条件的按规定纳入医保协议管理范围，完善协议管理规定，依法严格监督。
明示主体的整句履行义务
-/
def check_63739f6a5d7f_38 : Rule :=
  ⟨"医疗保障部门", "医疗保障部门", "", "根据养老机构设立和内设医疗机构特点，将符合条件的按规定纳入医保协议管理范围，完善协议管理规定，依法严格监督", .duty⟩
theorem rule_63739f6a5d7f_38 (e : Evidence) :
    review check_63739f6a5d7f_38 e = outcome check_63739f6a5d7f_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_63739f6a5d7f_38.context = .yes ∧ e.party check_63739f6a5d7f_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63739f6a5d7f_38.action = .yes ∧ qualification check_63739f6a5d7f_38 e = .yes :=
  review_iff check_63739f6a5d7f_38 e
example : tests check_63739f6a5d7f_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第十六条（节选）　公安机关交通管理部门可以在客流集中的公共场所周边道路设置临时停靠上下乘客专用车位，并明示临时停靠时长。
明示主体的整句选择办理
-/
def check_75f9b2eea2da_16 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "在客流集中的公共场所周边道路设置临时停靠上下乘客专用车位，并明示临时停靠时长", .choice⟩
theorem rule_75f9b2eea2da_16 (e : Evidence) :
    review check_75f9b2eea2da_16 e = outcome check_75f9b2eea2da_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_75f9b2eea2da_16.context = .yes ∧ e.party check_75f9b2eea2da_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75f9b2eea2da_16.action = .yes ∧ qualification check_75f9b2eea2da_16 e = .yes :=
  review_iff check_75f9b2eea2da_16 e
example : tests check_75f9b2eea2da_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
