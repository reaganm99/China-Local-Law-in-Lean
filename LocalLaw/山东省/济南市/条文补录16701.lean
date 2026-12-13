import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济南市人工影响天气安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf8b3d973009
原文节选
第九条（节选）　市、区县人民政府应当组织有关部门通过政府购买服务、自建专用仓库等方式协调做好储存工作。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_db1af6d6b201_9 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区县人民政府", "", "组织有关部门通过政府购买服务、自建专用仓库等方式协调做好储存工作", .duty⟩
theorem rule_db1af6d6b201_9 (e : Evidence) :
    review check_db1af6d6b201_9 e = outcome check_db1af6d6b201_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_db1af6d6b201_9.context = .yes ∧ e.party check_db1af6d6b201_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db1af6d6b201_9.action = .yes ∧ qualification check_db1af6d6b201_9 e = .yes :=
  review_iff check_db1af6d6b201_9 e
example : tests check_db1af6d6b201_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
