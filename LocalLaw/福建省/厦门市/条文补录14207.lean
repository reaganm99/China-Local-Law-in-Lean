import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第二十七条（节选）　市生态环境主管部门按照有关规定制定并公布应当投保环境污染强制责任保险企业名单。
适用语境与履行义务
-/
def check_993539fdd7ec_27 : Rule :=
  ⟨"市生态环境主管部门按照有关规定制定并公布", "市生态环境主管部门按照有关规定制定并公布", "", "投保环境污染强制责任保险企业名单", .duty⟩
theorem rule_993539fdd7ec_27 (e : Evidence) :
    review check_993539fdd7ec_27 e = outcome check_993539fdd7ec_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_993539fdd7ec_27.context = .yes ∧ e.party check_993539fdd7ec_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_993539fdd7ec_27.action = .yes ∧ qualification check_993539fdd7ec_27 e = .yes :=
  review_iff check_993539fdd7ec_27 e
example : tests check_993539fdd7ec_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
