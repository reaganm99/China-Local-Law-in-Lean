import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第三十七条（节选）　对未实施物业管理的老旧住宅小区，可以由街道办事处、乡镇人民政府和所在居（村）民委员会指导小区业主协商组织实施基本物业服务。
适用语境与选择办理
-/
def check_9f9e3262f5df_37 : Rule :=
  ⟨"对未实施物业管理的老旧住宅小区", "对未实施物业管理的老旧住宅小区", "", "由街道办事处、乡镇人民政府和所在居（村）民委员会指导小区业主协商组织实施基本物业服务", .choice⟩
theorem rule_9f9e3262f5df_37 (e : Evidence) :
    review check_9f9e3262f5df_37 e = outcome check_9f9e3262f5df_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f9e3262f5df_37.context = .yes ∧ e.party check_9f9e3262f5df_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f9e3262f5df_37.action = .yes ∧ qualification check_9f9e3262f5df_37 e = .yes :=
  review_iff check_9f9e3262f5df_37 e
example : tests check_9f9e3262f5df_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
