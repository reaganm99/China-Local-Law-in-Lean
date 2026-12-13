import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，引领、推动高质量发展，保障在法治轨道上推进中国式现代化恩施实践。
适用语境与履行义务
-/
def check_e974b325f56d_3 : Rule :=
  ⟨"立法", "立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，引领、推动高质量发展，保障在法治轨道上推进中国式现代化恩施实践", .duty⟩
theorem rule_e974b325f56d_3 (e : Evidence) :
    review check_e974b325f56d_3 e = outcome check_e974b325f56d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e974b325f56d_3.context = .yes ∧ e.party check_e974b325f56d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e974b325f56d_3.action = .yes ∧ qualification check_e974b325f56d_3 e = .yes :=
  review_iff check_e974b325f56d_3 e
example : tests check_e974b325f56d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
