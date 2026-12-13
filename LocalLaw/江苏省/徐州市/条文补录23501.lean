import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第二十二条（节选）　用人单位违反本条例的规定，阻挠工会劳动法律监督工作、拒绝工会劳动法律监督员进行监督检查和调查、取证，或者对工会劳动法律监督员和举报人打击报复的，工会可以向有关行政部门提出《工会劳动法律监督处理建议书》，由有关行政部门依法处理。
同一事项的主体范围与选择办理
-/
def check_48f8df0f15a1_22 : Rule :=
  ⟨"用人单位违反本条例的规定，阻挠工会劳动法律监督工作、拒绝工会劳动法律监督员进行监督检查和调查、取证，或者对工会劳动法律监督员和举报人打击报复的，工会", "依原条核实的行为主体或事项", "", "向有关行政部门提出《工会劳动法律监督处理建议书》，由有关行政部门依法处理", .choice⟩
theorem rule_48f8df0f15a1_22 (e : Evidence) :
    review check_48f8df0f15a1_22 e = outcome check_48f8df0f15a1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_48f8df0f15a1_22.context = .yes ∧ e.party check_48f8df0f15a1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48f8df0f15a1_22.action = .yes ∧ qualification check_48f8df0f15a1_22 e = .yes :=
  review_iff check_48f8df0f15a1_22 e
example : tests check_48f8df0f15a1_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第二十三条（节选）　有固定生产经营场所的个体工商户应当按照国家标准、行业标准配置消防设施、器材，设置消防安全标志，并定期检验、维护，保持完好有效。
同一事项的主体范围与履行义务
-/
def check_87418de26d2b_23 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "有固定生产经营场所的个体工商户", "", "按照国家标准、行业标准配置消防设施、器材，设置消防安全标志，并定期检验、维护，保持完好有效", .duty⟩
theorem rule_87418de26d2b_23 (e : Evidence) :
    review check_87418de26d2b_23 e = outcome check_87418de26d2b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_87418de26d2b_23.context = .yes ∧ e.party check_87418de26d2b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87418de26d2b_23.action = .yes ∧ qualification check_87418de26d2b_23 e = .yes :=
  review_iff check_87418de26d2b_23 e
example : tests check_87418de26d2b_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
