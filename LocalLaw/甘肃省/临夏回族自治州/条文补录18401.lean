import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第四十一条（节选）　业主或者物业使用人装饰装修房屋时，应当事先告知物业服务人，
首项明确行为的履行义务
-/
def check_964f80f2700f_41 : Rule :=
  ⟨"业主或者物业使用人装饰装修房屋时，", "本分句依上下文确定的适用主体", "事先", "告知物业服务人", .duty⟩
theorem rule_964f80f2700f_41 (e : Evidence) :
    review check_964f80f2700f_41 e = outcome check_964f80f2700f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_964f80f2700f_41.context = .yes ∧ e.party check_964f80f2700f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_964f80f2700f_41.action = .yes ∧ qualification check_964f80f2700f_41 e = .yes :=
  review_iff check_964f80f2700f_41 e
example : tests check_964f80f2700f_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第四十六条（节选）　业主、物业使用人应当遵守有关法律、法规、规章和管理规约的规定，
首项明确行为的履行义务
-/
def check_964f80f2700f_46 : Rule :=
  ⟨"业主、物业使用人", "本分句依上下文确定的适用主体", "", "遵守有关法律、法规、规章和管理规约的规定", .duty⟩
theorem rule_964f80f2700f_46 (e : Evidence) :
    review check_964f80f2700f_46 e = outcome check_964f80f2700f_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_964f80f2700f_46.context = .yes ∧ e.party check_964f80f2700f_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_964f80f2700f_46.action = .yes ∧ qualification check_964f80f2700f_46 e = .yes :=
  review_iff check_964f80f2700f_46 e
example : tests check_964f80f2700f_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
