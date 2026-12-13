import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第八条（节选）　除法律、行政法规规定的特定领域外，涉企经营许可事项不得作为企业登记的前置条件。
禁止分支的明文例外
-/
def check_7cdc6358b6c6_8 : Rule :=
  ⟨"除法律、行政法规规定的特定领域外，涉企经营许可事项不得作为企业登记的前置条件。", "涉企经营许可事项不得作为企业登记的前置条件", "法律、行政法规规定的特定领域", .ban⟩
theorem rule_7cdc6358b6c6_8 (e : Evidence) :
    (review check_7cdc6358b6c6_8 e = .setAside ↔ e.generalCase check_7cdc6358b6c6_8.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_7cdc6358b6c6_8.exception = .yes) ∧
    (e.generalCase check_7cdc6358b6c6_8.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_7cdc6358b6c6_8.exception = .no → review check_7cdc6358b6c6_8 e = active check_7cdc6358b6c6_8 e) :=
  ⟨exception_iff check_7cdc6358b6c6_8 e, ordinary check_7cdc6358b6c6_8 e⟩
example : tests check_7cdc6358b6c6_8 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
