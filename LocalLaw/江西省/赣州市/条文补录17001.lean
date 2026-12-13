import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第十八条（节选）　市、县（市、区）人民政府应当建立具有自主知识产权的脐橙新品种保护激励机制，支持选育优良单株和品种，加强赣南脐橙种质资源保护。
同一主体整组行为的履行义务
-/
def check_b5b0f644db03_18 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府", "", "建立具有自主知识产权的脐橙新品种保护激励机制，支持选育优良单株和品种，加强赣南脐橙种质资源保护", .duty⟩
theorem rule_b5b0f644db03_18 (e : Evidence) :
    review check_b5b0f644db03_18 e = outcome check_b5b0f644db03_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5b0f644db03_18.context = .yes ∧ e.party check_b5b0f644db03_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5b0f644db03_18.action = .yes ∧ qualification check_b5b0f644db03_18 e = .yes :=
  review_iff check_b5b0f644db03_18 e
example : tests check_b5b0f644db03_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第十八条（节选）　县（市、区）人民政府农业农村主管部门、公安机关应当按照方便群众、便于管理的原则，为犬只免疫、养犬登记等提供便民服务，逐步将狂犬病免疫接种和养犬登记设置在同一场所，实行一站式服务。
同一主体整组行为的履行义务
-/
def check_49e04f2055dd_18 : Rule :=
  ⟨"本条适用范围与共同条件", "县（市、区）人民政府农业农村主管部门、公安机关", "", "按照方便群众、便于管理的原则，为犬只免疫、养犬登记等提供便民服务，逐步将狂犬病免疫接种和养犬登记设置在同一场所，实行一站式服务", .duty⟩
theorem rule_49e04f2055dd_18 (e : Evidence) :
    review check_49e04f2055dd_18 e = outcome check_49e04f2055dd_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_49e04f2055dd_18.context = .yes ∧ e.party check_49e04f2055dd_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49e04f2055dd_18.action = .yes ∧ qualification check_49e04f2055dd_18 e = .yes :=
  review_iff check_49e04f2055dd_18 e
example : tests check_49e04f2055dd_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
