import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第十九条（节选）　除法律、行政法规规定的情形外，任何单位和个人不得扣押居住证。
禁止分支的明文例外
-/
def check_a6d1dc385501_19 : Rule :=
  ⟨"除法律、行政法规规定的情形外，任何单位和个人不得扣押居住证。", "任何单位和个人不得扣押居住证", "法律、行政法规规定的情形", .ban⟩
theorem rule_a6d1dc385501_19 (e : Evidence) :
    (review check_a6d1dc385501_19 e = .setAside ↔ e.generalCase check_a6d1dc385501_19.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_a6d1dc385501_19.exception = .yes) ∧
    (e.generalCase check_a6d1dc385501_19.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_a6d1dc385501_19.exception = .no → review check_a6d1dc385501_19 e = active check_a6d1dc385501_19 e) :=
  ⟨exception_iff check_a6d1dc385501_19 e, ordinary check_a6d1dc385501_19 e⟩
example : tests check_a6d1dc385501_19 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
