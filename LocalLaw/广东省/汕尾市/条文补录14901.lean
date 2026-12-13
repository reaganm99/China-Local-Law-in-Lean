import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第三十七条（节选）　市人民政府可以依照省人民政府的决定，在实行综合行政执法的领域，将本条例规定的由县级行政执法部门行使的行政处罚权以及与之相关的行政检查权、行政强制措施权确定由符合条件的镇人民政府、街道办事处行使。
明示主体的整句选择办理
-/
def check_6e496d53be81_37 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "依照省人民政府的决定，在实行综合行政执法的领域，将本条例规定的由县级行政执法部门行使的行政处罚权以及与之相关的行政检查权、行政强制措施权确定由符合条件的镇人民政府、街道办事处行使", .choice⟩
theorem rule_6e496d53be81_37 (e : Evidence) :
    review check_6e496d53be81_37 e = outcome check_6e496d53be81_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e496d53be81_37.context = .yes ∧ e.party check_6e496d53be81_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e496d53be81_37.action = .yes ∧ qualification check_6e496d53be81_37 e = .yes :=
  review_iff check_6e496d53be81_37 e
example : tests check_6e496d53be81_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
