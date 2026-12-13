import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第二十八条（节选）　发生电梯事故、存在严重事故隐患未及时有效处置和消除事故隐患的，或者存在其他安全管理问题的，特种设备安全监督管理部门可以约谈有关单位主要负责人，要求落实电梯安全责任，采取有效措施，消除事故隐患。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9bdb0fbea7b_28 : Rule :=
  ⟨"发生电梯事故、存在严重事故隐患未及时有效处置和消除事故隐患的，或者存在其他安全管理问题的", "特种设备安全监督管理部门", "", "约谈有关单位主要负责人，要求落实电梯安全责任，采取有效措施，消除事故隐患", .choice⟩
theorem rule_f9bdb0fbea7b_28 (e : Evidence) :
    review check_f9bdb0fbea7b_28 e = outcome check_f9bdb0fbea7b_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9bdb0fbea7b_28.context = .yes ∧ e.party check_f9bdb0fbea7b_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9bdb0fbea7b_28.action = .yes ∧ qualification check_f9bdb0fbea7b_28 e = .yes :=
  review_iff check_f9bdb0fbea7b_28 e
example : tests check_f9bdb0fbea7b_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
