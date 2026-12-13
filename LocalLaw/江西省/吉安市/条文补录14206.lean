import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
原文节选
第四条（节选）　“井冈山”农产品区域公用品牌的建设、保护和发展应当遵循政府引导、市场主导、行业自律、协同联动、品质支撑的原则。
适用语境与履行义务
-/
def check_f1694e5fcd24_4 : Rule :=
  ⟨"“井冈山”农产品区域公用品牌的建设、保护和发展", "“井冈山”农产品区域公用品牌的建设、保护和发展", "", "遵循政府引导、市场主导、行业自律、协同联动、品质支撑的原则", .duty⟩
theorem rule_f1694e5fcd24_4 (e : Evidence) :
    review check_f1694e5fcd24_4 e = outcome check_f1694e5fcd24_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1694e5fcd24_4.context = .yes ∧ e.party check_f1694e5fcd24_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1694e5fcd24_4.action = .yes ∧ qualification check_f1694e5fcd24_4 e = .yes :=
  review_iff check_f1694e5fcd24_4 e
example : tests check_f1694e5fcd24_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
原文节选
第十五条（节选）　“井冈山”农产品区域公用品牌的建设、保护和发展应当融入生态文化、红色文化、优秀传统文化等元素，丰富品牌文化内涵，促进品牌文化与乡村振兴融合发展。
适用语境与履行义务
-/
def check_f1694e5fcd24_15 : Rule :=
  ⟨"“井冈山”农产品区域公用品牌的建设、保护和发展", "“井冈山”农产品区域公用品牌的建设、保护和发展", "", "融入生态文化、红色文化、优秀传统文化等元素，丰富品牌文化内涵，促进品牌文化与乡村振兴融合发展", .duty⟩
theorem rule_f1694e5fcd24_15 (e : Evidence) :
    review check_f1694e5fcd24_15 e = outcome check_f1694e5fcd24_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1694e5fcd24_15.context = .yes ∧ e.party check_f1694e5fcd24_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1694e5fcd24_15.action = .yes ∧ qualification check_f1694e5fcd24_15 e = .yes :=
  review_iff check_f1694e5fcd24_15 e
example : tests check_f1694e5fcd24_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
