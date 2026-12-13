import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《平凉市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168598177d50e57
原文节选
第十二条（节选）　居民小区、宾馆、饭店应当划定燃放区域并提供安全燃放设施。
适用语境与履行义务
-/
def check_aa4beb8c4c6f_12 : Rule :=
  ⟨"居民小区、宾馆、饭店", "居民小区、宾馆、饭店", "", "划定燃放区域并提供安全燃放设施", .duty⟩
theorem rule_aa4beb8c4c6f_12 (e : Evidence) :
    review check_aa4beb8c4c6f_12 e = outcome check_aa4beb8c4c6f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa4beb8c4c6f_12.context = .yes ∧ e.party check_aa4beb8c4c6f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa4beb8c4c6f_12.action = .yes ∧ qualification check_aa4beb8c4c6f_12 e = .yes :=
  review_iff check_aa4beb8c4c6f_12 e
example : tests check_aa4beb8c4c6f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
