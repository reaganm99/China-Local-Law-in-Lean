import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第十九条（节选）　除依法批准的公共服务设施、公共基础设施建设外，禁止在织金古城内挖掘、侵占和破坏山体。
禁止分支的明文例外
-/
def check_3ce9f09745cc_19 : Rule :=
  ⟨"除依法批准的公共服务设施、公共基础设施建设外，禁止在织金古城内挖掘、侵占和破坏山体。", "禁止在织金古城内挖掘、侵占和破坏山体", "依法批准的公共服务设施、公共基础设施建设", .ban⟩
theorem rule_3ce9f09745cc_19 (e : Evidence) :
    (review check_3ce9f09745cc_19 e = .setAside ↔ e.generalCase check_3ce9f09745cc_19.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_3ce9f09745cc_19.exception = .yes) ∧
    (e.generalCase check_3ce9f09745cc_19.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_3ce9f09745cc_19.exception = .no → review check_3ce9f09745cc_19 e = active check_3ce9f09745cc_19 e) :=
  ⟨exception_iff check_3ce9f09745cc_19 e, ordinary check_3ce9f09745cc_19 e⟩
example : tests check_3ce9f09745cc_19 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
