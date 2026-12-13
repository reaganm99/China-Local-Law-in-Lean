import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第四十条（节选）　市人民代表大会会议举行的十日前，市人民政府有关主管部门应当将本市上一年度国民经济和社会发展计划、预算执行情况以及本年度国民经济和社会发展计划、预算草案的主要内容，提交常务委员会财政经济工作委员会进行初步审查，提出审查意见，经主任会议审议后，交市人民政府。
同一事项的主体范围与履行义务
-/
def check_6dfd6f3d15ff_40 : Rule :=
  ⟨"市人民代表大会会议举行的十日前", "市人民政府有关主管部门", "", "将本市上一年度国民经济和社会发展计划、预算执行情况以及本年度国民经济和社会发展计划、预算草案的主要内容，提交常务委员会财政经济工作委员会进行初步审查，提出审查意见，经主任会议审议后，交市人民政府", .duty⟩
theorem rule_6dfd6f3d15ff_40 (e : Evidence) :
    review check_6dfd6f3d15ff_40 e = outcome check_6dfd6f3d15ff_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dfd6f3d15ff_40.context = .yes ∧ e.party check_6dfd6f3d15ff_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dfd6f3d15ff_40.action = .yes ∧ qualification check_6dfd6f3d15ff_40 e = .yes :=
  review_iff check_6dfd6f3d15ff_40 e
example : tests check_6dfd6f3d15ff_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
