import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第二条（节选）　制定地方性法规必须坚持中国共产党的领导，坚持党的领导、人民当家作主、依法治国的有机统一，以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党委领导、人大主导、政府依托、各方参与的科学立法工作格局，把党的领导贯彻地方立法活动全过程。
适用语境与履行义务
-/
def check_11f709295a9f_2 : Rule :=
  ⟨"制定地方性法规", "制定地方性法规", "", "坚持中国共产党的领导，坚持党的领导、人民当家作主、依法治国的有机统一，以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党委领导、人大主导、政府依托、各方参与的科学立法工作格局，把党的领导贯彻地方立法活动全过程", .duty⟩
theorem rule_11f709295a9f_2 (e : Evidence) :
    review check_11f709295a9f_2 e = outcome check_11f709295a9f_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_11f709295a9f_2.context = .yes ∧ e.party check_11f709295a9f_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11f709295a9f_2.action = .yes ∧ qualification check_11f709295a9f_2 e = .yes :=
  review_iff check_11f709295a9f_2 e
example : tests check_11f709295a9f_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第五条（节选）　经批准的停车设施专项规划涉及空间需求的主要内容应当纳入控制性详细规划。
适用语境与履行义务
-/
def check_30470bf9a6cb_5 : Rule :=
  ⟨"经批准的停车设施专项规划涉及空间需求的主要内容", "经批准的停车设施专项规划涉及空间需求的主要内容", "", "纳入控制性详细规划", .duty⟩
theorem rule_30470bf9a6cb_5 (e : Evidence) :
    review check_30470bf9a6cb_5 e = outcome check_30470bf9a6cb_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_30470bf9a6cb_5.context = .yes ∧ e.party check_30470bf9a6cb_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30470bf9a6cb_5.action = .yes ∧ qualification check_30470bf9a6cb_5 e = .yes :=
  review_iff check_30470bf9a6cb_5 e
example : tests check_30470bf9a6cb_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
