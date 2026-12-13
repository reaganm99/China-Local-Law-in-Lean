import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第十八条（节选）　在城市市区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽，因教学、科研以及其他特殊需要饲养的除外。
禁止分支的明文例外
-/
def check_e7fe43f9acce_18 : Rule :=
  ⟨"在城市市区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽，因教学、科研以及其他特殊需要饲养的除外。", "在城市市区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽", "因教学、科研以及其他特殊需要饲养的", .ban⟩
theorem rule_e7fe43f9acce_18 (e : Evidence) :
    (review check_e7fe43f9acce_18 e = .setAside ↔ e.generalCase check_e7fe43f9acce_18.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_e7fe43f9acce_18.exception = .yes) ∧
    (e.generalCase check_e7fe43f9acce_18.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_e7fe43f9acce_18.exception = .no → review check_e7fe43f9acce_18 e = active check_e7fe43f9acce_18 e) :=
  ⟨exception_iff check_e7fe43f9acce_18 e, ordinary check_e7fe43f9acce_18 e⟩
example : tests check_e7fe43f9acce_18 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
