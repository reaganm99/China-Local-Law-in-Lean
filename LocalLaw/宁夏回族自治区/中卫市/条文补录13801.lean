import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识为主线，贯彻新发展理念，倡导和弘扬社会主义核心价值观，依照宪法法律赋予的职权，深入推进法治中卫建设，保障在法治轨道上推进全市高质量发展。
适用语境与履行义务
-/
def check_14fac2b78656_3 : Rule :=
  ⟨"地方立法", "地方立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识为主线，贯彻新发展理念，倡导和弘扬社会主义核心价值观，依照宪法法律赋予的职权，深入推进法治中卫建设，保障在法治轨道上推进全市高质量发展", .duty⟩
theorem rule_14fac2b78656_3 (e : Evidence) :
    review check_14fac2b78656_3 e = outcome check_14fac2b78656_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_14fac2b78656_3.context = .yes ∧ e.party check_14fac2b78656_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14fac2b78656_3.action = .yes ∧ qualification check_14fac2b78656_3 e = .yes :=
  review_iff check_14fac2b78656_3 e
example : tests check_14fac2b78656_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文节选
第二十四条（节选）　对收容、没收的犬只，符合本条例规定养犬条件的个人或者单位可以领养。
适用语境与选择办理
-/
def check_b8e19ce71264_24 : Rule :=
  ⟨"对收容、没收的犬只", "符合本条例规定养犬条件的个人或者单位", "", "领养", .choice⟩
theorem rule_b8e19ce71264_24 (e : Evidence) :
    review check_b8e19ce71264_24 e = outcome check_b8e19ce71264_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8e19ce71264_24.context = .yes ∧ e.party check_b8e19ce71264_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8e19ce71264_24.action = .yes ∧ qualification check_b8e19ce71264_24 e = .yes :=
  review_iff check_b8e19ce71264_24 e
example : tests check_b8e19ce71264_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
