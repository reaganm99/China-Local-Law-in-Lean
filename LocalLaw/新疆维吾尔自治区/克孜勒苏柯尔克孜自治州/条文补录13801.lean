import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第三条（节选）　自治州立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，聚焦社会稳定和长治久安总目标，倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识，推进经济社会高质量发展。
适用语境与履行义务
-/
def check_f8464127ec6a_3 : Rule :=
  ⟨"自治州立法", "自治州立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，聚焦社会稳定和长治久安总目标，倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识，推进经济社会高质量发展", .duty⟩
theorem rule_f8464127ec6a_3 (e : Evidence) :
    review check_f8464127ec6a_3 e = outcome check_f8464127ec6a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8464127ec6a_3.context = .yes ∧ e.party check_f8464127ec6a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8464127ec6a_3.action = .yes ∧ qualification check_f8464127ec6a_3 e = .yes :=
  review_iff check_f8464127ec6a_3 e
example : tests check_f8464127ec6a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
