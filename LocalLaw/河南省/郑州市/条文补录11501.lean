import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第二十三条（节选）　已建造的坟墓，除国家和省另有规定的外，应当迁出或者平毁。
义务分支的明文例外
-/
def check_4793a41b5594_23 : Rule :=
  ⟨"已建造的坟墓，除国家和省另有规定的外，应当迁出或者平毁。", "应当迁出或者平毁", "国家和省另有规定的", .duty⟩
theorem rule_4793a41b5594_23 (e : Evidence) :
    (review check_4793a41b5594_23 e = .setAside ↔ e.generalCase check_4793a41b5594_23.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_4793a41b5594_23.exception = .yes) ∧
    (e.generalCase check_4793a41b5594_23.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_4793a41b5594_23.exception = .no → review check_4793a41b5594_23 e = active check_4793a41b5594_23 e) :=
  ⟨exception_iff check_4793a41b5594_23 e, ordinary check_4793a41b5594_23 e⟩
example : tests check_4793a41b5594_23 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
