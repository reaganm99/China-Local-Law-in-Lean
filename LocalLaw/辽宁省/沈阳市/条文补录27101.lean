import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第十条（节选）　除企业以外的用人单位可以根据需要设立相应的劳动争议调解组织或者推举人员，开展劳动争议调解工作。
整句前提与选择办理
-/
def check_e4657d5ccd5d_10 : Rule :=
  ⟨"除企业以外的用人单位", "除企业以外的用人单位", "", "根据需要设立相应的劳动争议调解组织或者推举人员，开展劳动争议调解工作", .choice⟩
theorem rule_e4657d5ccd5d_10 (e : Evidence) :
    review check_e4657d5ccd5d_10 e = outcome check_e4657d5ccd5d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4657d5ccd5d_10.context = .yes ∧ e.party check_e4657d5ccd5d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4657d5ccd5d_10.action = .yes ∧ qualification check_e4657d5ccd5d_10 e = .yes :=
  review_iff check_e4657d5ccd5d_10 e
example : tests check_e4657d5ccd5d_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第十七条（节选）　区、县(市)人民政府应当根据实际情况设立或者指定家庭暴力受害妇女的庇护场所，为其提供庇护和其他必要的临时性救助。
整句前提与履行义务
-/
def check_6c9e04c59817_17 : Rule :=
  ⟨"区、县(市)人民政府", "区、县(市)人民政府", "", "根据实际情况设立或者指定家庭暴力受害妇女的庇护场所，为其提供庇护和其他必要的临时性救助", .duty⟩
theorem rule_6c9e04c59817_17 (e : Evidence) :
    review check_6c9e04c59817_17 e = outcome check_6c9e04c59817_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c9e04c59817_17.context = .yes ∧ e.party check_6c9e04c59817_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c9e04c59817_17.action = .yes ∧ qualification check_6c9e04c59817_17 e = .yes :=
  review_iff check_6c9e04c59817_17 e
example : tests check_6c9e04c59817_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
