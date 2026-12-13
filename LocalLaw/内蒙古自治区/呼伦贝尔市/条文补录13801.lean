import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第十四条（节选）　乡村人居环境建设管理基础设施根据需要可以跨区域共建共享，避免重复建设，降低成本。
适用语境与选择办理
-/
def check_23f7c63f326b_14 : Rule :=
  ⟨"乡村人居环境建设管理基础设施根据需要", "乡村人居环境建设管理基础设施根据需要", "", "跨区域共建共享，避免重复建设，降低成本", .choice⟩
theorem rule_23f7c63f326b_14 (e : Evidence) :
    review check_23f7c63f326b_14 e = outcome check_23f7c63f326b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_23f7c63f326b_14.context = .yes ∧ e.party check_23f7c63f326b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23f7c63f326b_14.action = .yes ∧ qualification check_23f7c63f326b_14 e = .yes :=
  review_iff check_23f7c63f326b_14 e
example : tests check_23f7c63f326b_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
