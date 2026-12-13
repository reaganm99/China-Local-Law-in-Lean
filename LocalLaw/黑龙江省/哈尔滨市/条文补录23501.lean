import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第三十四条（节选）　市人民政府和沿江区、县人民政府应当在沿江公共活动空间内按照松花江沿江旅游发展专项规划，配置防汛、治安、消防、医疗急救以及安全防护、近岸水上救助等安全保障设施，设置统一、规范的警示标识或者其他安全标识。
同一事项的主体范围与履行义务
-/
def check_f97717d27600_34 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "市人民政府和沿江区、县人民政府", "", "在沿江公共活动空间内按照松花江沿江旅游发展专项规划，配置防汛、治安、消防、医疗急救以及安全防护、近岸水上救助等安全保障设施，设置统一、规范的警示标识或者其他安全标识", .duty⟩
theorem rule_f97717d27600_34 (e : Evidence) :
    review check_f97717d27600_34 e = outcome check_f97717d27600_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f97717d27600_34.context = .yes ∧ e.party check_f97717d27600_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f97717d27600_34.action = .yes ∧ qualification check_f97717d27600_34 e = .yes :=
  review_iff check_f97717d27600_34 e
example : tests check_f97717d27600_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
