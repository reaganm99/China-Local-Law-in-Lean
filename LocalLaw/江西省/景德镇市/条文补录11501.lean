import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第二十六条（节选）　城市建成区内禁止饲养家畜家禽，因教学、科研以及其他特殊需要饲养的除外。
禁止分支的明文例外
-/
def check_b059d200837b_26 : Rule :=
  ⟨"城市建成区内禁止饲养家畜家禽，因教学、科研以及其他特殊需要饲养的除外。", "城市建成区内禁止饲养家畜家禽", "因教学、科研以及其他特殊需要饲养的", .ban⟩
theorem rule_b059d200837b_26 (e : Evidence) :
    (review check_b059d200837b_26 e = .setAside ↔ e.generalCase check_b059d200837b_26.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_b059d200837b_26.exception = .yes) ∧
    (e.generalCase check_b059d200837b_26.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_b059d200837b_26.exception = .no → review check_b059d200837b_26 e = active check_b059d200837b_26 e) :=
  ⟨exception_iff check_b059d200837b_26 e, ordinary check_b059d200837b_26 e⟩
example : tests check_b059d200837b_26 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
