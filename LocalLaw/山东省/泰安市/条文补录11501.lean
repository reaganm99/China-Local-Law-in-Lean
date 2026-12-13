import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第十六条（节选）　除防洪、航道疏浚、水工设施维护、输水河道工程外，任何单位或者个人不得在大运河文化遗产保护规划划定的保护范围内进行破坏大运河文化遗产本体的工程建设。
禁止分支的明文例外
-/
def check_ac8b46ac042b_16 : Rule :=
  ⟨"除防洪、航道疏浚、水工设施维护、输水河道工程外，任何单位或者个人不得在大运河文化遗产保护规划划定的保护范围内进行破坏大运河文化遗产本体的工程建设。", "任何单位或者个人不得在大运河文化遗产保护规划划定的保护范围内进行破坏大运河文化遗产本体的工程建设", "防洪、航道疏浚、水工设施维护、输水河道工程", .ban⟩
theorem rule_ac8b46ac042b_16 (e : Evidence) :
    (review check_ac8b46ac042b_16 e = .setAside ↔ e.generalCase check_ac8b46ac042b_16.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_ac8b46ac042b_16.exception = .yes) ∧
    (e.generalCase check_ac8b46ac042b_16.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_ac8b46ac042b_16.exception = .no → review check_ac8b46ac042b_16 e = active check_ac8b46ac042b_16 e) :=
  ⟨exception_iff check_ac8b46ac042b_16 e, ordinary check_ac8b46ac042b_16 e⟩
example : tests check_ac8b46ac042b_16 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
