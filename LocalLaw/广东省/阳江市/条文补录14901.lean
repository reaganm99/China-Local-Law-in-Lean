import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《阳江市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
原文节选
第二十五条（节选）　符合条件的镇人民政府、街道办事处可以依照《中华人民共和国行政处罚法》和省人民政府的决定，行使本条例规定的由县级人民政府部门行使的行政处罚权。
明示主体的整句选择办理
-/
def check_aa080c3b1eb4_25 : Rule :=
  ⟨"符合条件的镇人民政府、街道办事处", "符合条件的镇人民政府、街道办事处", "", "依照《中华人民共和国行政处罚法》和省人民政府的决定，行使本条例规定的由县级人民政府部门行使的行政处罚权", .choice⟩
theorem rule_aa080c3b1eb4_25 (e : Evidence) :
    review check_aa080c3b1eb4_25 e = outcome check_aa080c3b1eb4_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa080c3b1eb4_25.context = .yes ∧ e.party check_aa080c3b1eb4_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa080c3b1eb4_25.action = .yes ∧ qualification check_aa080c3b1eb4_25 e = .yes :=
  review_iff check_aa080c3b1eb4_25 e
example : tests check_aa080c3b1eb4_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
