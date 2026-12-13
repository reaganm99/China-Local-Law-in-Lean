import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第十四条（节选）　镇人民政府、街道办事处应当每年对村（居）民委员会落实市容和环境卫生责任区制度的情况进行指导;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1efbe0267573_14 : Rule :=
  ⟨"本条适用范围与共同条件", "镇人民政府、街道办事处", "", "每年对村（居）民委员会落实市容和环境卫生责任区制度的情况进行指导", .duty⟩
theorem rule_1efbe0267573_14 (e : Evidence) :
    review check_1efbe0267573_14 e = outcome check_1efbe0267573_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1efbe0267573_14.context = .yes ∧ e.party check_1efbe0267573_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1efbe0267573_14.action = .yes ∧ qualification check_1efbe0267573_14 e = .yes :=
  review_iff check_1efbe0267573_14 e
example : tests check_1efbe0267573_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
