import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第十三条（节选）　医院应当建立酒后、有滋事或者暴力倾向、严重精神障碍患者、吸毒人员等人群的就诊安全防范制度。
整句前提与履行义务
-/
def check_2fec6f709158_13 : Rule :=
  ⟨"医院", "医院", "", "建立酒后、有滋事或者暴力倾向、严重精神障碍患者、吸毒人员等人群的就诊安全防范制度", .duty⟩
theorem rule_2fec6f709158_13 (e : Evidence) :
    review check_2fec6f709158_13 e = outcome check_2fec6f709158_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2fec6f709158_13.context = .yes ∧ e.party check_2fec6f709158_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2fec6f709158_13.action = .yes ∧ qualification check_2fec6f709158_13 e = .yes :=
  review_iff check_2fec6f709158_13 e
example : tests check_2fec6f709158_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
