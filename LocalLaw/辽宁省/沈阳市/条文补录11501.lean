import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第十二条（节选）　除法律、行政法规规定的特定领域外，涉企经营许可事项不得作为企业登记的前置条件。
禁止分支的明文例外
-/
def check_1374f146715e_12 : Rule :=
  ⟨"除法律、行政法规规定的特定领域外，涉企经营许可事项不得作为企业登记的前置条件。", "涉企经营许可事项不得作为企业登记的前置条件", "法律、行政法规规定的特定领域", .ban⟩
theorem rule_1374f146715e_12 (e : Evidence) :
    (review check_1374f146715e_12 e = .setAside ↔ e.generalCase check_1374f146715e_12.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_1374f146715e_12.exception = .yes) ∧
    (e.generalCase check_1374f146715e_12.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_1374f146715e_12.exception = .no → review check_1374f146715e_12 e = active check_1374f146715e_12 e) :=
  ⟨exception_iff check_1374f146715e_12 e, ordinary check_1374f146715e_12 e⟩
example : tests check_1374f146715e_12 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
