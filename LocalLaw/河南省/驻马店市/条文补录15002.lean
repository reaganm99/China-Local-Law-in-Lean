import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第五条（节选）　市、县（区）人民政府教育、自然资源和规划、住房和城乡建设部门是中小学校、幼儿园规划建设主管部门，应当按照各自职责共同做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作。
适用语境与履行义务
-/
def check_2e9d104412a2_5 : Rule :=
  ⟨"市、县（区）人民政府教育、自然资源和规划、住房和城乡建设部门是中小学校、幼儿园规划建设主管部门", "市、县（区）人民政府教育、自然资源和规划、住房和城乡建设部门是中小学校、幼儿园规划建设主管部门", "", "按照各自职责共同做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作", .duty⟩
theorem rule_2e9d104412a2_5 (e : Evidence) :
    review check_2e9d104412a2_5 e = outcome check_2e9d104412a2_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e9d104412a2_5.context = .yes ∧ e.party check_2e9d104412a2_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e9d104412a2_5.action = .yes ∧ qualification check_2e9d104412a2_5 e = .yes :=
  review_iff check_2e9d104412a2_5 e
example : tests check_2e9d104412a2_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
