import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第十条（节选）　五百总吨以上的非客运船舶不得在鹭江水道航行，但执行公务的船舶除外。
禁止分支的明文例外
-/
def check_476dde04e2fc_10 : Rule :=
  ⟨"五百总吨以上的非客运船舶不得在鹭江水道航行，但执行公务的船舶除外。", "五百总吨以上的非客运船舶不得在鹭江水道航行", "执行公务的船舶", .ban⟩
theorem rule_476dde04e2fc_10 (e : Evidence) :
    (review check_476dde04e2fc_10 e = .setAside ↔ e.generalCase check_476dde04e2fc_10.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_476dde04e2fc_10.exception = .yes) ∧
    (e.generalCase check_476dde04e2fc_10.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_476dde04e2fc_10.exception = .no → review check_476dde04e2fc_10 e = active check_476dde04e2fc_10 e) :=
  ⟨exception_iff check_476dde04e2fc_10 e, ordinary check_476dde04e2fc_10 e⟩
example : tests check_476dde04e2fc_10 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
