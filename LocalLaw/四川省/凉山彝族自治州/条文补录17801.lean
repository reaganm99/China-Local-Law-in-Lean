import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第二十条（节选）　公安机关处理电动自行车交通安全违法行为，应当坚持教育与处罚相结合，教育公民、法人或者其他组织自觉守法。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_023a6a3a325c_20 : Rule :=
  ⟨"公安机关处理电动自行车交通安全违法行为，", "本分句依上下文确定的适用主体", "", "坚持教育与处罚相结合，教育公民、法人或者其他组织自觉守法", .duty⟩
theorem rule_023a6a3a325c_20 (e : Evidence) :
    review check_023a6a3a325c_20 e = outcome check_023a6a3a325c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_023a6a3a325c_20.context = .yes ∧ e.party check_023a6a3a325c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_023a6a3a325c_20.action = .yes ∧ qualification check_023a6a3a325c_20 e = .yes :=
  review_iff check_023a6a3a325c_20 e
example : tests check_023a6a3a325c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第四十二条（节选）　应当制定地方性法规，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c870e5fa9ef4_42 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "制定地方性法规", .duty⟩
theorem rule_c870e5fa9ef4_42 (e : Evidence) :
    review check_c870e5fa9ef4_42 e = outcome check_c870e5fa9ef4_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_c870e5fa9ef4_42.context = .yes ∧ e.party check_c870e5fa9ef4_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c870e5fa9ef4_42.action = .yes ∧ qualification check_c870e5fa9ef4_42 e = .yes :=
  review_iff check_c870e5fa9ef4_42 e
example : tests check_c870e5fa9ef4_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
