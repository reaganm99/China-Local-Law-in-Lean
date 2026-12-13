import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第三十五条（节选）　建设工程造价文件应当由具有从业资格的工程造价专业人员编制，并由未参与编制工作的注册造价工程师审核。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_11269947277d_35 : Rule :=
  ⟨"建设工程造价文件", "建设工程造价文件", "", "由具有从业资格的工程造价专业人员编制，并由未参与编制工作的注册造价工程师审核", .duty⟩
theorem rule_11269947277d_35 (e : Evidence) :
    review check_11269947277d_35 e = outcome check_11269947277d_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_11269947277d_35.context = .yes ∧ e.party check_11269947277d_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11269947277d_35.action = .yes ∧ qualification check_11269947277d_35 e = .yes :=
  review_iff check_11269947277d_35 e
example : tests check_11269947277d_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
