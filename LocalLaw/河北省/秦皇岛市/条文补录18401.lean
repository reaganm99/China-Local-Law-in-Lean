import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第十八条（节选）　交通客运换乘场站、商业中心、医院等公共场所的周边道路有条件的，公安机关应当会同城市管理、城乡建设、交通运输等有关主管部门，
首项明确行为的履行义务
-/
def check_3a606ca755fe_18 : Rule :=
  ⟨"交通客运换乘场站、商业中心、医院等公共场所的周边道路有条件的", "公安机关", "", "会同城市管理、城乡建设、交通运输等有关主管部门", .duty⟩
theorem rule_3a606ca755fe_18 (e : Evidence) :
    review check_3a606ca755fe_18 e = outcome check_3a606ca755fe_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a606ca755fe_18.context = .yes ∧ e.party check_3a606ca755fe_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a606ca755fe_18.action = .yes ∧ qualification check_3a606ca755fe_18 e = .yes :=
  review_iff check_3a606ca755fe_18 e
example : tests check_3a606ca755fe_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第十条（节选）　公民应当积极参与美丽秦皇岛建设，
首项明确行为的履行义务
-/
def check_c340d8a07de7_10 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "积极参与美丽秦皇岛建设", .duty⟩
theorem rule_c340d8a07de7_10 (e : Evidence) :
    review check_c340d8a07de7_10 e = outcome check_c340d8a07de7_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c340d8a07de7_10.context = .yes ∧ e.party check_c340d8a07de7_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c340d8a07de7_10.action = .yes ∧ qualification check_c340d8a07de7_10 e = .yes :=
  review_iff check_c340d8a07de7_10 e
example : tests check_c340d8a07de7_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
