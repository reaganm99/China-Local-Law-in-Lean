import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第十七条（节选）　严格保护区是神农架国家公园内自然生态系统最完整、核心资源集中分布以及自然环境脆弱的区域，采取封禁和自然恢复的方式保护，除科学研究需要外，禁止任何人进入。
禁止分支的明文例外
-/
def check_c51764d30e3d_17 : Rule :=
  ⟨"严格保护区是神农架国家公园内自然生态系统最完整、核心资源集中分布以及自然环境脆弱的区域，采取封禁和自然恢复的方式保护，除科学研究需要外，禁止任何人进入。", "禁止任何人进入", "科学研究需要", .ban⟩
theorem rule_c51764d30e3d_17 (e : Evidence) :
    (review check_c51764d30e3d_17 e = .setAside ↔ e.generalCase check_c51764d30e3d_17.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_c51764d30e3d_17.exception = .yes) ∧
    (e.generalCase check_c51764d30e3d_17.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_c51764d30e3d_17.exception = .no → review check_c51764d30e3d_17 e = active check_c51764d30e3d_17 e) :=
  ⟨exception_iff check_c51764d30e3d_17 e, ordinary check_c51764d30e3d_17 e⟩
example : tests check_c51764d30e3d_17 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
