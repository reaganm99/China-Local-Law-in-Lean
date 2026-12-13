import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第七条（节选）　居民委员会、村民委员会、社会组织、企业事业单位应当结合各自工作特点，采取措施预防和制止家庭暴力行为，配合、协助政府有关部门开展相关工作。
整句前提与履行义务
-/
def check_b285b05dbf89_7 : Rule :=
  ⟨"居民委员会、村民委员会、社会组织、企业事业单位", "居民委员会、村民委员会、社会组织、企业事业单位", "", "结合各自工作特点，采取措施预防和制止家庭暴力行为，配合、协助政府有关部门开展相关工作", .duty⟩
theorem rule_b285b05dbf89_7 (e : Evidence) :
    review check_b285b05dbf89_7 e = outcome check_b285b05dbf89_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b285b05dbf89_7.context = .yes ∧ e.party check_b285b05dbf89_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b285b05dbf89_7.action = .yes ∧ qualification check_b285b05dbf89_7 e = .yes :=
  review_iff check_b285b05dbf89_7 e
example : tests check_b285b05dbf89_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
