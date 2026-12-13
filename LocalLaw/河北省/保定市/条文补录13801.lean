import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第十条（节选）　高新区应当在优化营商环境、推行“放管服”改革、审批制度改革、行政执法改革等相关领域先行先试,提供优质、高效、便捷的服务。
适用语境与履行义务
-/
def check_06886133f445_10 : Rule :=
  ⟨"高新区", "高新区", "", "在优化营商环境、推行“放管服”改革、审批制度改革、行政执法改革等相关领域先行先试,提供优质、高效、便捷的服务", .duty⟩
theorem rule_06886133f445_10 (e : Evidence) :
    review check_06886133f445_10 e = outcome check_06886133f445_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_06886133f445_10.context = .yes ∧ e.party check_06886133f445_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06886133f445_10.action = .yes ∧ qualification check_06886133f445_10 e = .yes :=
  review_iff check_06886133f445_10 e
example : tests check_06886133f445_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第二十条（节选）　历史文化名城保护规划、历史文化名镇保护规划中的核心内容应当纳入本级国土空间总体规划。
适用语境与履行义务
-/
def check_58cdca8ade8f_20 : Rule :=
  ⟨"历史文化名城保护规划、历史文化名镇保护规划中的核心内容", "历史文化名城保护规划、历史文化名镇保护规划中的核心内容", "", "纳入本级国土空间总体规划", .duty⟩
theorem rule_58cdca8ade8f_20 (e : Evidence) :
    review check_58cdca8ade8f_20 e = outcome check_58cdca8ade8f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_58cdca8ade8f_20.context = .yes ∧ e.party check_58cdca8ade8f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58cdca8ade8f_20.action = .yes ∧ qualification check_58cdca8ade8f_20 e = .yes :=
  review_iff check_58cdca8ade8f_20 e
example : tests check_58cdca8ade8f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第十九条（节选）　实施城中村更新改造的，应当遵循政府主导、分级负责，规划引领、连片改造，合理补偿、安置先行，依法推进、稳妥有序的原则。
适用语境与履行义务
-/
def check_37a0abc9ece6_19 : Rule :=
  ⟨"实施城中村更新改造的", "实施城中村更新改造的", "", "遵循政府主导、分级负责，规划引领、连片改造，合理补偿、安置先行，依法推进、稳妥有序的原则", .duty⟩
theorem rule_37a0abc9ece6_19 (e : Evidence) :
    review check_37a0abc9ece6_19 e = outcome check_37a0abc9ece6_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_37a0abc9ece6_19.context = .yes ∧ e.party check_37a0abc9ece6_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37a0abc9ece6_19.action = .yes ∧ qualification check_37a0abc9ece6_19 e = .yes :=
  review_iff check_37a0abc9ece6_19 e
example : tests check_37a0abc9ece6_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第四十条（节选）　市、县人民政府应当科学精准加强秸秆、落叶等焚烧的组织、指导和管理。
适用语境与履行义务
-/
def check_a1c784951de7_40 : Rule :=
  ⟨"市、县人民政府", "市、县人民政府", "", "科学精准加强秸秆、落叶等焚烧的组织、指导和管理", .duty⟩
theorem rule_a1c784951de7_40 (e : Evidence) :
    review check_a1c784951de7_40 e = outcome check_a1c784951de7_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1c784951de7_40.context = .yes ∧ e.party check_a1c784951de7_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1c784951de7_40.action = .yes ∧ qualification check_a1c784951de7_40 e = .yes :=
  review_iff check_a1c784951de7_40 e
example : tests check_a1c784951de7_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
