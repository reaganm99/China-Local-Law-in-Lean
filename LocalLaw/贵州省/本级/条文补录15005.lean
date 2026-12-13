import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第六条（节选）　除法律规定外，任何组织或者个人不得以任何理由检查、扣留邮件和汇款。
禁止分支的明文例外
-/
def check_9f258ebe6e1e_6 : Rule :=
  ⟨"除法律规定外，任何组织或者个人不得以任何理由检查、扣留邮件和汇款。", "任何组织或者个人不得以任何理由检查、扣留邮件和汇款", "法律规定", .ban⟩
theorem rule_9f258ebe6e1e_6 (e : Evidence) :
    (review check_9f258ebe6e1e_6 e = .setAside ↔ e.generalCase check_9f258ebe6e1e_6.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_9f258ebe6e1e_6.exception = .yes) ∧
    (e.generalCase check_9f258ebe6e1e_6.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_9f258ebe6e1e_6.exception = .no → review check_9f258ebe6e1e_6 e = active check_9f258ebe6e1e_6 e) :=
  ⟨exception_iff check_9f258ebe6e1e_6 e, ordinary check_9f258ebe6e1e_6 e⟩
example : tests check_9f258ebe6e1e_6 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
