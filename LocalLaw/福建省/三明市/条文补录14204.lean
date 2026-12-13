import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第二十一条（节选）　履行养护管理职责应当按照国家和省、市城市园林绿化养护标准和技术规范，保持树木花草繁茂，园林绿化设施完好、功能完整。
适用语境与履行义务
-/
def check_44748d93c05a_21 : Rule :=
  ⟨"履行养护管理职责", "履行养护管理职责", "", "按照国家和省、市城市园林绿化养护标准和技术规范，保持树木花草繁茂，园林绿化设施完好、功能完整", .duty⟩
theorem rule_44748d93c05a_21 (e : Evidence) :
    review check_44748d93c05a_21 e = outcome check_44748d93c05a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_44748d93c05a_21.context = .yes ∧ e.party check_44748d93c05a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44748d93c05a_21.action = .yes ∧ qualification check_44748d93c05a_21 e = .yes :=
  review_iff check_44748d93c05a_21 e
example : tests check_44748d93c05a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
