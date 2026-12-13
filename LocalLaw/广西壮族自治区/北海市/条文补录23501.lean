import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文节选
第十五条（节选）　（八）发现制售假冒伪劣商品等违法违规行为，应当制止并向有关部门报告。
同一事项的主体范围与履行义务
-/
def check_1ceda34ac6d6_15 : Rule :=
  ⟨"（八）发现制售假冒伪劣商品等违法违规行为", "依原条核实的行为主体或事项", "", "制止并向有关部门报告", .duty⟩
theorem rule_1ceda34ac6d6_15 (e : Evidence) :
    review check_1ceda34ac6d6_15 e = outcome check_1ceda34ac6d6_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ceda34ac6d6_15.context = .yes ∧ e.party check_1ceda34ac6d6_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ceda34ac6d6_15.action = .yes ∧ qualification check_1ceda34ac6d6_15 e = .yes :=
  review_iff check_1ceda34ac6d6_15 e
example : tests check_1ceda34ac6d6_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
