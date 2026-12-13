import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第十七条（节选）　犬只繁殖幼犬的，养犬人应当自幼犬出生之日起三个月内，将超过限养数量的犬只转让他人或者送交犬只留检场所。
整句前提与履行义务
-/
def check_bac08cd5f46c_17 : Rule :=
  ⟨"犬只繁殖幼犬的", "养犬人", "", "自幼犬出生之日起三个月内，将超过限养数量的犬只转让他人或者送交犬只留检场所", .duty⟩
theorem rule_bac08cd5f46c_17 (e : Evidence) :
    review check_bac08cd5f46c_17 e = outcome check_bac08cd5f46c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_bac08cd5f46c_17.context = .yes ∧ e.party check_bac08cd5f46c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bac08cd5f46c_17.action = .yes ∧ qualification check_bac08cd5f46c_17 e = .yes :=
  review_iff check_bac08cd5f46c_17 e
example : tests check_bac08cd5f46c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
