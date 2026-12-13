import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第三十一条（节选）　环境保护主管部门和有关部门应当公布违反扬尘污染防治法律法规受到处罚的企业事业单位及其负责人名单，录入市场主体信用信息公示系统。
适用语境与履行义务
-/
def check_ad7f44e6dc70_31 : Rule :=
  ⟨"环境保护主管部门和有关部门", "环境保护主管部门和有关部门", "", "公布违反扬尘污染防治法律法规受到处罚的企业事业单位及其负责人名单，录入市场主体信用信息公示系统", .duty⟩
theorem rule_ad7f44e6dc70_31 (e : Evidence) :
    review check_ad7f44e6dc70_31 e = outcome check_ad7f44e6dc70_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad7f44e6dc70_31.context = .yes ∧ e.party check_ad7f44e6dc70_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad7f44e6dc70_31.action = .yes ∧ qualification check_ad7f44e6dc70_31 e = .yes :=
  review_iff check_ad7f44e6dc70_31 e
example : tests check_ad7f44e6dc70_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
