import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第十五条（节选）　为保障民生需要重点发展的商业网点，市、县（市）人民政府可以在规划用地、项目审批、资金扶持等方面制定优惠政策。
适用语境与选择办理
-/
def check_0b16ab7dc0c1_15 : Rule :=
  ⟨"为保障民生需要重点发展的商业网点", "市、县（市）人民政府", "", "在规划用地、项目审批、资金扶持等方面制定优惠政策", .choice⟩
theorem rule_0b16ab7dc0c1_15 (e : Evidence) :
    review check_0b16ab7dc0c1_15 e = outcome check_0b16ab7dc0c1_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b16ab7dc0c1_15.context = .yes ∧ e.party check_0b16ab7dc0c1_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b16ab7dc0c1_15.action = .yes ∧ qualification check_0b16ab7dc0c1_15 e = .yes :=
  review_iff check_0b16ab7dc0c1_15 e
example : tests check_0b16ab7dc0c1_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第五条（节选）　工业遗产所在地的村（居）民委员会应当协助有关部门做好工业遗产的保护工作。
适用语境与履行义务
-/
def check_50efdab57984_5 : Rule :=
  ⟨"工业遗产所在地的村（居）民委员会", "工业遗产所在地的村（居）民委员会", "", "协助有关部门做好工业遗产的保护工作", .duty⟩
theorem rule_50efdab57984_5 (e : Evidence) :
    review check_50efdab57984_5 e = outcome check_50efdab57984_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_50efdab57984_5.context = .yes ∧ e.party check_50efdab57984_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50efdab57984_5.action = .yes ∧ qualification check_50efdab57984_5 e = .yes :=
  review_iff check_50efdab57984_5 e
example : tests check_50efdab57984_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
