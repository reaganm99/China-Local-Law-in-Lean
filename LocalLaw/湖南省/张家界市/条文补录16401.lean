import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文节选
第六条（节选）　自然人、企业法人注册、入股、实际控制或者管理多家旅行社的，其中一家旅行社受到停业整顿处罚或者被列入严重不良信用记录的，其关联企业应当纳入相关职能部门的重点监管对象。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a99f6600d799_6 : Rule :=
  ⟨"自然人、企业法人注册、入股、实际控制或者管理多家旅行社的，其中一家旅行社受到停业整顿处罚或者被列入严重不良信用记录的", "其关联企业", "", "纳入相关职能部门的重点监管对象", .duty⟩
theorem rule_a99f6600d799_6 (e : Evidence) :
    review check_a99f6600d799_6 e = outcome check_a99f6600d799_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a99f6600d799_6.context = .yes ∧ e.party check_a99f6600d799_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a99f6600d799_6.action = .yes ∧ qualification check_a99f6600d799_6 e = .yes :=
  review_iff check_a99f6600d799_6 e
example : tests check_a99f6600d799_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
