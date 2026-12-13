import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第六条（节选）　市、县（区）人民政府民政、财政、生态环境、住房城乡建设、市场监管等部门应当按照各自职责，负责养犬管理的相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c14790ea3bc6_6 : Rule :=
  ⟨"市、县（区）人民政府民政、财政、生态环境、住房城乡建设、市场监管等部门", "市、县（区）人民政府民政、财政、生态环境、住房城乡建设、市场监管等部门", "", "按照各自职责，负责养犬管理的相关工作", .duty⟩
theorem rule_c14790ea3bc6_6 (e : Evidence) :
    review check_c14790ea3bc6_6 e = outcome check_c14790ea3bc6_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c14790ea3bc6_6.context = .yes ∧ e.party check_c14790ea3bc6_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c14790ea3bc6_6.action = .yes ∧ qualification check_c14790ea3bc6_6 e = .yes :=
  review_iff check_c14790ea3bc6_6 e
example : tests check_c14790ea3bc6_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
