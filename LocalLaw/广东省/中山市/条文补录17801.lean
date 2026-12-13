import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第三十四条（节选）　供水、供电、供气、通信等公用企事业单位应当在经营场所的显著位置和官方网站公开服务范围、标准、收费、流程、时限等信息，为市场主体提供安全、便捷、稳定和价格合理的服务，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_29b4573f3cc0_34 : Rule :=
  ⟨"本条适用范围与共同条件", "供水、供电、供气、通信等公用企事业单位", "", "在经营场所的显著位置和官方网站公开服务范围、标准、收费、流程、时限等信息，为市场主体提供安全、便捷、稳定和价格合理的服务", .duty⟩
theorem rule_29b4573f3cc0_34 (e : Evidence) :
    review check_29b4573f3cc0_34 e = outcome check_29b4573f3cc0_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_29b4573f3cc0_34.context = .yes ∧ e.party check_29b4573f3cc0_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29b4573f3cc0_34.action = .yes ∧ qualification check_29b4573f3cc0_34 e = .yes :=
  review_iff check_29b4573f3cc0_34 e
example : tests check_29b4573f3cc0_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第三十一条（节选）　供水企业应当抄表到户，向最终用户收取有关费用，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_16538e860a12_31 : Rule :=
  ⟨"本条适用范围与共同条件", "供水企业", "", "抄表到户，向最终用户收取有关费用", .duty⟩
theorem rule_16538e860a12_31 (e : Evidence) :
    review check_16538e860a12_31 e = outcome check_16538e860a12_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_16538e860a12_31.context = .yes ∧ e.party check_16538e860a12_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16538e860a12_31.action = .yes ∧ qualification check_16538e860a12_31 e = .yes :=
  review_iff check_16538e860a12_31 e
example : tests check_16538e860a12_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
