import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第二十九条（节选）　对以暴力或者威胁手段阻碍城市管理综合行政执法人员依法执行职务的行为，公安部门应当依法及时制止和处理。
整句前提与履行义务
-/
def check_e0b7f11ad147_29 : Rule :=
  ⟨"对以暴力或者威胁手段阻碍城市管理综合行政执法人员依法执行职务的行为", "公安部门", "依法及时", "制止和处理", .duty⟩
theorem rule_e0b7f11ad147_29 (e : Evidence) :
    review check_e0b7f11ad147_29 e = outcome check_e0b7f11ad147_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0b7f11ad147_29.context = .yes ∧ e.party check_e0b7f11ad147_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0b7f11ad147_29.action = .yes ∧ qualification check_e0b7f11ad147_29 e = .yes :=
  review_iff check_e0b7f11ad147_29 e
example : tests check_e0b7f11ad147_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
