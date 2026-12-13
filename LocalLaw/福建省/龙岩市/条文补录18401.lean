import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第四十五条（节选）　交付常务委员会全体会议表决未获得通过的法规案，提案人修改后可以按照本条例规定的程序重新提出，
首项明确行为的选择办理
-/
def check_b974e8d83f89_45 : Rule :=
  ⟨"交付常务委员会全体会议表决未获得通过的法规案，提案人修改后", "本分句依上下文确定的适用主体", "", "按照本条例规定的程序重新提出", .choice⟩
theorem rule_b974e8d83f89_45 (e : Evidence) :
    review check_b974e8d83f89_45 e = outcome check_b974e8d83f89_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_b974e8d83f89_45.context = .yes ∧ e.party check_b974e8d83f89_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b974e8d83f89_45.action = .yes ∧ qualification check_b974e8d83f89_45 e = .yes :=
  review_iff check_b974e8d83f89_45 e
example : tests check_b974e8d83f89_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第二十七条（节选）　城市绿化主管部门应当对园林绿化绿地和树木花草严格管理、精心养护，
首项明确行为的履行义务
-/
def check_27b322dc3cb1_27 : Rule :=
  ⟨"本条适用范围与共同条件", "城市绿化主管部门", "", "对园林绿化绿地和树木花草严格管理、精心养护", .duty⟩
theorem rule_27b322dc3cb1_27 (e : Evidence) :
    review check_27b322dc3cb1_27 e = outcome check_27b322dc3cb1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_27b322dc3cb1_27.context = .yes ∧ e.party check_27b322dc3cb1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27b322dc3cb1_27.action = .yes ∧ qualification check_27b322dc3cb1_27 e = .yes :=
  review_iff check_27b322dc3cb1_27 e
example : tests check_27b322dc3cb1_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
