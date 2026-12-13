import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第二十条（节选）　公安机关应当采取公开、公平的方式确定电子标识提供者。
明示主体的整句履行义务
-/
def check_36189ff49cb2_20 : Rule :=
  ⟨"公安机关", "公安机关", "", "采取公开、公平的方式确定电子标识提供者", .duty⟩
theorem rule_36189ff49cb2_20 (e : Evidence) :
    review check_36189ff49cb2_20 e = outcome check_36189ff49cb2_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_36189ff49cb2_20.context = .yes ∧ e.party check_36189ff49cb2_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36189ff49cb2_20.action = .yes ∧ qualification check_36189ff49cb2_20 e = .yes :=
  review_iff check_36189ff49cb2_20 e
example : tests check_36189ff49cb2_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第三十四条（节选）　有关单位和个人应当配合、接受火灾事故调查。
明示主体的整句履行义务
-/
def check_cf892b4be120_34 : Rule :=
  ⟨"有关单位和个人", "有关单位和个人", "", "配合、接受火灾事故调查", .duty⟩
theorem rule_cf892b4be120_34 (e : Evidence) :
    review check_cf892b4be120_34 e = outcome check_cf892b4be120_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf892b4be120_34.context = .yes ∧ e.party check_cf892b4be120_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf892b4be120_34.action = .yes ∧ qualification check_cf892b4be120_34 e = .yes :=
  review_iff check_cf892b4be120_34 e
example : tests check_cf892b4be120_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
