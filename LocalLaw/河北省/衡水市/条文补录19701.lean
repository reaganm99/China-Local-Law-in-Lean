import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第二十九条（节选）　犬只收留场所可以进行犬只的收留、领养工作，不得开展犬只经营活动。
分句前提与独立选择许可核查
-/
def check_12861f829f4b_29 : Rule :=
  ⟨"本条适用范围与共同条件", "犬只收留场所", "", "进行犬只的收留、领养工作", .choice⟩
theorem rule_12861f829f4b_29 (e : Evidence) :
    review check_12861f829f4b_29 e = outcome check_12861f829f4b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_12861f829f4b_29.context = .yes ∧ e.party check_12861f829f4b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12861f829f4b_29.action = .yes ∧ qualification check_12861f829f4b_29 e = .yes :=
  review_iff check_12861f829f4b_29 e
example : tests check_12861f829f4b_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第二十四条（节选）　因生态环境违法行为被处罚的企业事业单位，其负责人以及相关责任人员，应当接受生态环境主管部门或者其他行政处罚决定部门组织的不少于8学时的生态环境警示教育培训。
分句前提与独立义务核查
-/
def check_64c2593cbcf4_24 : Rule :=
  ⟨"因生态环境违法行为被处罚的企业事业单位，其负责人以及相关责任人员，", "本分句依上下文确定的适用主体", "", "接受生态环境主管部门或者其他行政处罚决定部门组织的不少于8学时的生态环境警示教育培训", .duty⟩
theorem rule_64c2593cbcf4_24 (e : Evidence) :
    review check_64c2593cbcf4_24 e = outcome check_64c2593cbcf4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_64c2593cbcf4_24.context = .yes ∧ e.party check_64c2593cbcf4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64c2593cbcf4_24.action = .yes ∧ qualification check_64c2593cbcf4_24 e = .yes :=
  review_iff check_64c2593cbcf4_24 e
example : tests check_64c2593cbcf4_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
