import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第十八条（节选）　公安机关应当采用设置禁行标志、调整通行路线等措施，保证本条前款规定的实施。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c728bf1fa98c_18 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "采用设置禁行标志、调整通行路线等措施，保证本条前款规定的实施", .duty⟩
theorem rule_c728bf1fa98c_18 (e : Evidence) :
    review check_c728bf1fa98c_18 e = outcome check_c728bf1fa98c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c728bf1fa98c_18.context = .yes ∧ e.party check_c728bf1fa98c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c728bf1fa98c_18.action = .yes ∧ qualification check_c728bf1fa98c_18 e = .yes :=
  review_iff check_c728bf1fa98c_18 e
example : tests check_c728bf1fa98c_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
