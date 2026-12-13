import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第七条（节选）　市人民政府设立历史文化名城保护专家咨询委员会，编制历史文化名城保护相关规划和保护名录、开发、建设等重大事项应当听取专家咨询委员会的意见。
适用语境与履行义务
-/
def check_25f57fdafde8_7 : Rule :=
  ⟨"市人民政府设立历史文化名城保护专家咨询委员会", "编制历史文化名城保护相关规划和保护名录、开发、建设等重大事项", "", "听取专家咨询委员会的意见", .duty⟩
theorem rule_25f57fdafde8_7 (e : Evidence) :
    review check_25f57fdafde8_7 e = outcome check_25f57fdafde8_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_25f57fdafde8_7.context = .yes ∧ e.party check_25f57fdafde8_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25f57fdafde8_7.action = .yes ∧ qualification check_25f57fdafde8_7 e = .yes :=
  review_iff check_25f57fdafde8_7 e
example : tests check_25f57fdafde8_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市寿山石资源保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33
原文节选
第三条（节选）　从事寿山石资源勘查、开采和保护管理活动必须遵守本办法。
适用语境与履行义务
-/
def check_48bfa20e89df_3 : Rule :=
  ⟨"从事寿山石资源勘查、开采和保护管理活动", "从事寿山石资源勘查、开采和保护管理活动", "", "遵守本办法", .duty⟩
theorem rule_48bfa20e89df_3 (e : Evidence) :
    review check_48bfa20e89df_3 e = outcome check_48bfa20e89df_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_48bfa20e89df_3.context = .yes ∧ e.party check_48bfa20e89df_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48bfa20e89df_3.action = .yes ∧ qualification check_48bfa20e89df_3 e = .yes :=
  review_iff check_48bfa20e89df_3 e
example : tests check_48bfa20e89df_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市寿山石资源保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33
原文节选
第九条（节选）　探矿权人、采矿权人应当遵守土地、环境保护、林业、水土保持、安全生产等相关法律法规。
适用语境与履行义务
-/
def check_48bfa20e89df_9 : Rule :=
  ⟨"探矿权人、采矿权人", "探矿权人、采矿权人", "", "遵守土地、环境保护、林业、水土保持、安全生产等相关法律法规", .duty⟩
theorem rule_48bfa20e89df_9 (e : Evidence) :
    review check_48bfa20e89df_9 e = outcome check_48bfa20e89df_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_48bfa20e89df_9.context = .yes ∧ e.party check_48bfa20e89df_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48bfa20e89df_9.action = .yes ∧ qualification check_48bfa20e89df_9 e = .yes :=
  review_iff check_48bfa20e89df_9 e
example : tests check_48bfa20e89df_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
