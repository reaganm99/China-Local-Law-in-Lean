import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市水土保持规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
原文节选
第十条（节选）　编制水土保持方案报告书的生产建设项目，生产建设单位应当自行或者委托具备水土保持监测工作相应能力和水平的单位，对生产建设项目造成的水土流失进行监测，并将监测情况每季度报送审批水土保持方案的水行政主管部门。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_75a4bf7afca4_10 : Rule :=
  ⟨"编制水土保持方案报告书的生产建设项目", "生产建设单位", "", "自行或者委托具备水土保持监测工作相应能力和水平的单位，对生产建设项目造成的水土流失进行监测，并将监测情况每季度报送审批水土保持方案的水行政主管部门", .duty⟩
theorem rule_75a4bf7afca4_10 (e : Evidence) :
    review check_75a4bf7afca4_10 e = outcome check_75a4bf7afca4_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_75a4bf7afca4_10.context = .yes ∧ e.party check_75a4bf7afca4_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75a4bf7afca4_10.action = .yes ∧ qualification check_75a4bf7afca4_10 e = .yes :=
  review_iff check_75a4bf7afca4_10 e
example : tests check_75a4bf7afca4_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
