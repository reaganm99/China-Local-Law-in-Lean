import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第十一条（节选）　物业服务企业应当掌握物业管理区域养犬信息。
适用语境与履行义务
-/
def check_e46247ea50f9_11 : Rule :=
  ⟨"物业服务企业", "物业服务企业", "", "掌握物业管理区域养犬信息", .duty⟩
theorem rule_e46247ea50f9_11 (e : Evidence) :
    review check_e46247ea50f9_11 e = outcome check_e46247ea50f9_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e46247ea50f9_11.context = .yes ∧ e.party check_e46247ea50f9_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e46247ea50f9_11.action = .yes ∧ qualification check_e46247ea50f9_11 e = .yes :=
  review_iff check_e46247ea50f9_11 e
example : tests check_e46247ea50f9_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《株洲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f
原文节选
第三条（节选）　文明行为促进工作应当弘扬炎帝文化、红色文化、工业文化，开展“株事有礼”文明实践活动，培育文明新风，建设幸福株洲。
适用语境与履行义务
-/
def check_f4e8343e0238_3 : Rule :=
  ⟨"文明行为促进工作", "文明行为促进工作", "", "弘扬炎帝文化、红色文化、工业文化，开展“株事有礼”文明实践活动，培育文明新风，建设幸福株洲", .duty⟩
theorem rule_f4e8343e0238_3 (e : Evidence) :
    review check_f4e8343e0238_3 e = outcome check_f4e8343e0238_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4e8343e0238_3.context = .yes ∧ e.party check_f4e8343e0238_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4e8343e0238_3.action = .yes ∧ qualification check_f4e8343e0238_3 e = .yes :=
  review_iff check_f4e8343e0238_3 e
example : tests check_f4e8343e0238_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
