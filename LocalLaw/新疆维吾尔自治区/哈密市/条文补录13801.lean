import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第三条（节选）　制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，聚焦社会稳定和长治久安总目标，坚持以人民为中心，践行和发展全过程人民民主，融入社会主义核心价值观，铸牢中华民族共同体意识，为推进中国式现代化哈密实践提供法治保障。
适用语境与履行义务
-/
def check_0e16491dc8bb_3 : Rule :=
  ⟨"制定地方性法规", "制定地方性法规", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，聚焦社会稳定和长治久安总目标，坚持以人民为中心，践行和发展全过程人民民主，融入社会主义核心价值观，铸牢中华民族共同体意识，为推进中国式现代化哈密实践提供法治保障", .duty⟩
theorem rule_0e16491dc8bb_3 (e : Evidence) :
    review check_0e16491dc8bb_3 e = outcome check_0e16491dc8bb_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e16491dc8bb_3.context = .yes ∧ e.party check_0e16491dc8bb_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e16491dc8bb_3.action = .yes ∧ qualification check_0e16491dc8bb_3 e = .yes :=
  review_iff check_0e16491dc8bb_3 e
example : tests check_0e16491dc8bb_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈密市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6
原文节选
第十一条（节选）　管制区域内人员和车辆应当服从管理和指挥。
适用语境与履行义务
-/
def check_e9ba955037ec_11 : Rule :=
  ⟨"管制区域内人员和车辆", "管制区域内人员和车辆", "", "服从管理和指挥", .duty⟩
theorem rule_e9ba955037ec_11 (e : Evidence) :
    review check_e9ba955037ec_11 e = outcome check_e9ba955037ec_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9ba955037ec_11.context = .yes ∧ e.party check_e9ba955037ec_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9ba955037ec_11.action = .yes ∧ qualification check_e9ba955037ec_11 e = .yes :=
  review_iff check_e9ba955037ec_11 e
example : tests check_e9ba955037ec_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
