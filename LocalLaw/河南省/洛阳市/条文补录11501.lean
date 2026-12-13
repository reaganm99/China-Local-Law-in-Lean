import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第四十一条（节选）　具有重要历史、艺术、科学价值的文物，除经国务院批准运往国外展览的以外，一律禁止出境。
禁止分支的明文例外
-/
def check_12c9344db151_41 : Rule :=
  ⟨"具有重要历史、艺术、科学价值的文物，除经国务院批准运往国外展览的以外，一律禁止出境。", "一律禁止出境", "经国务院批准运往国外展览的以", .ban⟩
theorem rule_12c9344db151_41 (e : Evidence) :
    (review check_12c9344db151_41 e = .setAside ↔ e.generalCase check_12c9344db151_41.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_12c9344db151_41.exception = .yes) ∧
    (e.generalCase check_12c9344db151_41.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_12c9344db151_41.exception = .no → review check_12c9344db151_41 e = active check_12c9344db151_41 e) :=
  ⟨exception_iff check_12c9344db151_41 e, ordinary check_12c9344db151_41 e⟩
example : tests check_12c9344db151_41 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
