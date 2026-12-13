import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第十一条（节选）　配建停车设施和临时停靠设施应当与主体工程同步设计、同步施工、同步验收、同步使用。
适用语境与履行义务
-/
def check_8f469c6285a3_11 : Rule :=
  ⟨"配建停车设施和临时停靠设施", "配建停车设施和临时停靠设施", "", "与主体工程同步设计、同步施工、同步验收、同步使用", .duty⟩
theorem rule_8f469c6285a3_11 (e : Evidence) :
    review check_8f469c6285a3_11 e = outcome check_8f469c6285a3_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f469c6285a3_11.context = .yes ∧ e.party check_8f469c6285a3_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f469c6285a3_11.action = .yes ∧ qualification check_8f469c6285a3_11 e = .yes :=
  review_iff check_8f469c6285a3_11 e
example : tests check_8f469c6285a3_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第十三条（节选）　道路范围以外与建筑物之间的公共区域，城市管理综合执法部门可以依法设置临时公共停车场。
限定方式与选择办理
-/
def check_8f469c6285a3_13 : Rule :=
  ⟨"道路范围以外与建筑物之间的公共区域", "城市管理综合执法部门", "依法", "设置临时公共停车场", .choice⟩
theorem rule_8f469c6285a3_13 (e : Evidence) :
    review check_8f469c6285a3_13 e = outcome check_8f469c6285a3_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f469c6285a3_13.context = .yes ∧ e.party check_8f469c6285a3_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f469c6285a3_13.action = .yes ∧ qualification check_8f469c6285a3_13 e = .yes :=
  review_iff check_8f469c6285a3_13 e
example : tests check_8f469c6285a3_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
