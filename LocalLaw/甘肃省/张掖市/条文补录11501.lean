import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第二十四条（节选）　除依法从事教学、科研或者其他法律、法规允许的活动外，城市管理区域内禁止饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜。
禁止分支的明文例外
-/
def check_bdbdb847ecdf_24 : Rule :=
  ⟨"除依法从事教学、科研或者其他法律、法规允许的活动外，城市管理区域内禁止饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜。", "城市管理区域内禁止饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜", "依法从事教学、科研或者其他法律、法规允许的活动", .ban⟩
theorem rule_bdbdb847ecdf_24 (e : Evidence) :
    (review check_bdbdb847ecdf_24 e = .setAside ↔ e.generalCase check_bdbdb847ecdf_24.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_bdbdb847ecdf_24.exception = .yes) ∧
    (e.generalCase check_bdbdb847ecdf_24.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_bdbdb847ecdf_24.exception = .no → review check_bdbdb847ecdf_24 e = active check_bdbdb847ecdf_24 e) :=
  ⟨exception_iff check_bdbdb847ecdf_24 e, ordinary check_bdbdb847ecdf_24 e⟩
example : tests check_bdbdb847ecdf_24 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
