import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第四条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治阜新建设，保障在法治轨道上实现阜新全面振兴。
适用语境与履行义务
-/
def check_d7aad9c26b2b_4 : Rule :=
  ⟨"立法", "立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治阜新建设，保障在法治轨道上实现阜新全面振兴", .duty⟩
theorem rule_d7aad9c26b2b_4 (e : Evidence) :
    review check_d7aad9c26b2b_4 e = outcome check_d7aad9c26b2b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7aad9c26b2b_4.context = .yes ∧ e.party check_d7aad9c26b2b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7aad9c26b2b_4.action = .yes ∧ qualification check_d7aad9c26b2b_4 e = .yes :=
  review_iff check_d7aad9c26b2b_4 e
example : tests check_d7aad9c26b2b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第十七条（节选）　市级工业遗产所有权人或者使用权人应当在工业遗产核心物项醒目位置设立标志。
适用语境与履行义务
-/
def check_4ce0517cf3b1_17 : Rule :=
  ⟨"市级工业遗产所有权人或者使用权人", "市级工业遗产所有权人或者使用权人", "", "在工业遗产核心物项醒目位置设立标志", .duty⟩
theorem rule_4ce0517cf3b1_17 (e : Evidence) :
    review check_4ce0517cf3b1_17 e = outcome check_4ce0517cf3b1_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ce0517cf3b1_17.context = .yes ∧ e.party check_4ce0517cf3b1_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ce0517cf3b1_17.action = .yes ∧ qualification check_4ce0517cf3b1_17 e = .yes :=
  review_iff check_4ce0517cf3b1_17 e
example : tests check_4ce0517cf3b1_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
