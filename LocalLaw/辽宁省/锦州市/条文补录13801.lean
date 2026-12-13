import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第四条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治锦州建设，保障在法治轨道上实现锦州全面振兴。
适用语境与履行义务
-/
def check_66e50e816a9c_4 : Rule :=
  ⟨"立法", "立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治锦州建设，保障在法治轨道上实现锦州全面振兴", .duty⟩
theorem rule_66e50e816a9c_4 (e : Evidence) :
    review check_66e50e816a9c_4 e = outcome check_66e50e816a9c_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_66e50e816a9c_4.context = .yes ∧ e.party check_66e50e816a9c_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66e50e816a9c_4.action = .yes ∧ qualification check_66e50e816a9c_4 e = .yes :=
  review_iff check_66e50e816a9c_4 e
example : tests check_66e50e816a9c_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第十二条（节选）　因防治病虫鼠害、冻害等特殊情况确需野外用火的，应当经县（市、区）人民政府批准，并按照要求采取防火措施，严防失火。
适用语境与履行义务
-/
def check_05dff3cf953a_12 : Rule :=
  ⟨"因防治病虫鼠害、冻害等特殊情况确需野外用火的", "因防治病虫鼠害、冻害等特殊情况确需野外用火的", "", "经县（市、区）人民政府批准，并按照要求采取防火措施，严防失火", .duty⟩
theorem rule_05dff3cf953a_12 (e : Evidence) :
    review check_05dff3cf953a_12 e = outcome check_05dff3cf953a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_05dff3cf953a_12.context = .yes ∧ e.party check_05dff3cf953a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05dff3cf953a_12.action = .yes ∧ qualification check_05dff3cf953a_12 e = .yes :=
  review_iff check_05dff3cf953a_12 e
example : tests check_05dff3cf953a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
