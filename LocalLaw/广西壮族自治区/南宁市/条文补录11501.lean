import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第三十五条（节选）　除矿泉水开采外，大明山内禁止新设采矿权、商业性探矿权。
禁止分支的明文例外
-/
def check_594d0714b7a3_35 : Rule :=
  ⟨"除矿泉水开采外，大明山内禁止新设采矿权、商业性探矿权。", "大明山内禁止新设采矿权、商业性探矿权", "矿泉水开采", .ban⟩
theorem rule_594d0714b7a3_35 (e : Evidence) :
    (review check_594d0714b7a3_35 e = .setAside ↔ e.generalCase check_594d0714b7a3_35.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_594d0714b7a3_35.exception = .yes) ∧
    (e.generalCase check_594d0714b7a3_35.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_594d0714b7a3_35.exception = .no → review check_594d0714b7a3_35 e = active check_594d0714b7a3_35 e) :=
  ⟨exception_iff check_594d0714b7a3_35 e, ordinary check_594d0714b7a3_35 e⟩
example : tests check_594d0714b7a3_35 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
