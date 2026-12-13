import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第八条（节选）　市、县（市、区）住房城乡建设部门应当根据国土空间总体规划和综合交通规划，结合城乡建设发展需要，会同自然资源、公安机关交通管理等部门，编制机动车停车设施专项规划。
明示主体的整句履行义务
-/
def check_32af51031136_8 : Rule :=
  ⟨"市、县（市、区）住房城乡建设部门", "市、县（市、区）住房城乡建设部门", "", "根据国土空间总体规划和综合交通规划，结合城乡建设发展需要，会同自然资源、公安机关交通管理等部门，编制机动车停车设施专项规划", .duty⟩
theorem rule_32af51031136_8 (e : Evidence) :
    review check_32af51031136_8 e = outcome check_32af51031136_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_32af51031136_8.context = .yes ∧ e.party check_32af51031136_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32af51031136_8.action = .yes ∧ qualification check_32af51031136_8 e = .yes :=
  review_iff check_32af51031136_8 e
example : tests check_32af51031136_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第十五条（节选）　市、县（市、区）公安机关交通管理部门应当会同住房城乡建设、城市管理部门定期对道路停车泊位设置的合理性、使用效率等情况进行评估，评估工作每年至少开展一次，并根据评估结果及时进行调整。
明示主体的整句履行义务
-/
def check_32af51031136_15 : Rule :=
  ⟨"市、县（市、区）公安机关交通管理部门", "市、县（市、区）公安机关交通管理部门", "", "会同住房城乡建设、城市管理部门定期对道路停车泊位设置的合理性、使用效率等情况进行评估，评估工作每年至少开展一次，并根据评估结果及时进行调整", .duty⟩
theorem rule_32af51031136_15 (e : Evidence) :
    review check_32af51031136_15 e = outcome check_32af51031136_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_32af51031136_15.context = .yes ∧ e.party check_32af51031136_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32af51031136_15.action = .yes ∧ qualification check_32af51031136_15 e = .yes :=
  review_iff check_32af51031136_15 e
example : tests check_32af51031136_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
