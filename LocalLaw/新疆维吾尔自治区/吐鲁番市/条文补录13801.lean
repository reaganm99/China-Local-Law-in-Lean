import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，聚焦社会稳定和长治久安总目标，为本市各项事业高质量发展提供法治保障。
适用语境与履行义务
-/
def check_6a70113aa015_3 : Rule :=
  ⟨"地方立法", "地方立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，聚焦社会稳定和长治久安总目标，为本市各项事业高质量发展提供法治保障", .duty⟩
theorem rule_6a70113aa015_3 (e : Evidence) :
    review check_6a70113aa015_3 e = outcome check_6a70113aa015_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a70113aa015_3.context = .yes ∧ e.party check_6a70113aa015_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a70113aa015_3.action = .yes ∧ qualification check_6a70113aa015_3 e = .yes :=
  review_iff check_6a70113aa015_3 e
example : tests check_6a70113aa015_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吐鲁番市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64
原文节选
第十一条（节选）　管制区域内人员和车辆应当服从管理和指挥。
适用语境与履行义务
-/
def check_7881e297d18d_11 : Rule :=
  ⟨"管制区域内人员和车辆", "管制区域内人员和车辆", "", "服从管理和指挥", .duty⟩
theorem rule_7881e297d18d_11 (e : Evidence) :
    review check_7881e297d18d_11 e = outcome check_7881e297d18d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7881e297d18d_11.context = .yes ∧ e.party check_7881e297d18d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7881e297d18d_11.action = .yes ∧ qualification check_7881e297d18d_11 e = .yes :=
  review_iff check_7881e297d18d_11 e
example : tests check_7881e297d18d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
