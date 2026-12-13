import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第五十六条（节选）　地上建筑物附属的地下建筑物、构筑物建设范围不得超出其用地界线，并依法退让各类规划控制线，但人防工程有特殊要求的除外。
禁止分支的明文例外
-/
def check_e171b07aa5df_56 : Rule :=
  ⟨"地上建筑物附属的地下建筑物、构筑物建设范围不得超出其用地界线，并依法退让各类规划控制线，但人防工程有特殊要求的除外。", "地上建筑物附属的地下建筑物、构筑物建设范围不得超出其用地界线，并依法退让各类规划控制线", "人防工程有特殊要求的", .ban⟩
theorem rule_e171b07aa5df_56 (e : Evidence) :
    (review check_e171b07aa5df_56 e = .setAside ↔ e.generalCase check_e171b07aa5df_56.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_e171b07aa5df_56.exception = .yes) ∧
    (e.generalCase check_e171b07aa5df_56.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_e171b07aa5df_56.exception = .no → review check_e171b07aa5df_56 e = active check_e171b07aa5df_56 e) :=
  ⟨exception_iff check_e171b07aa5df_56 e, ordinary check_e171b07aa5df_56 e⟩
example : tests check_e171b07aa5df_56 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
