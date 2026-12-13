import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第十八条（节选）　除防汛、道路建设、设施维护、生态修复以外，禁止改变地形地貌。
禁止分支的明文例外
-/
def check_9205a9b4e796_18 : Rule :=
  ⟨"除防汛、道路建设、设施维护、生态修复以外，禁止改变地形地貌。", "禁止改变地形地貌", "防汛、道路建设、设施维护、生态修复以", .ban⟩
theorem rule_9205a9b4e796_18 (e : Evidence) :
    (review check_9205a9b4e796_18 e = .setAside ↔ e.generalCase check_9205a9b4e796_18.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_9205a9b4e796_18.exception = .yes) ∧
    (e.generalCase check_9205a9b4e796_18.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_9205a9b4e796_18.exception = .no → review check_9205a9b4e796_18 e = active check_9205a9b4e796_18 e) :=
  ⟨exception_iff check_9205a9b4e796_18 e, ordinary check_9205a9b4e796_18 e⟩
example : tests check_9205a9b4e796_18 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
