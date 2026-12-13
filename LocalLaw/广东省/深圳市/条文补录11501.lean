import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第十五条（节选）　除靠泊作业外，拖带船舶在港区拖带航行，只能拖带一个被拖物，拖缆不得超过海事部门规定的长度。
禁止分支的明文例外
-/
def check_160e86615b3c_15 : Rule :=
  ⟨"除靠泊作业外，拖带船舶在港区拖带航行，只能拖带一个被拖物，拖缆不得超过海事部门规定的长度。", "拖带船舶在港区拖带航行，只能拖带一个被拖物，拖缆不得超过海事部门规定的长度", "靠泊作业", .ban⟩
theorem rule_160e86615b3c_15 (e : Evidence) :
    (review check_160e86615b3c_15 e = .setAside ↔ e.generalCase check_160e86615b3c_15.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_160e86615b3c_15.exception = .yes) ∧
    (e.generalCase check_160e86615b3c_15.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_160e86615b3c_15.exception = .no → review check_160e86615b3c_15 e = active check_160e86615b3c_15 e) :=
  ⟨exception_iff check_160e86615b3c_15 e, ordinary check_160e86615b3c_15 e⟩
example : tests check_160e86615b3c_15 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
