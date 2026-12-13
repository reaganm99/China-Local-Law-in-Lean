import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第三十九条（节选）　州、县（市）人民政府住房和城乡建设、文化和旅游等主管部门，应当对本行政区域内传统村落保护状况、规划实施、项目建设、资金使用、环境卫生、消防安全等情况定期进行监督检查与评估，对发现的问题，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2523b0ec3d4b_39 : Rule :=
  ⟨"州、县（市）人民政府住房和城乡建设、文化和旅游等主管部门，", "本分句依上下文确定的适用主体", "", "对本行政区域内传统村落保护状况、规划实施、项目建设、资金使用、环境卫生、消防安全等情况定期进行监督检查与评估，对发现的问题", .duty⟩
theorem rule_2523b0ec3d4b_39 (e : Evidence) :
    review check_2523b0ec3d4b_39 e = outcome check_2523b0ec3d4b_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_2523b0ec3d4b_39.context = .yes ∧ e.party check_2523b0ec3d4b_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2523b0ec3d4b_39.action = .yes ∧ qualification check_2523b0ec3d4b_39 e = .yes :=
  review_iff check_2523b0ec3d4b_39 e
example : tests check_2523b0ec3d4b_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
