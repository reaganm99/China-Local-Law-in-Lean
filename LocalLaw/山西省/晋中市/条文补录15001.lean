import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第十四条（节选）　除为燃煤电厂、集中供热站和原料用煤单位运输煤炭的车辆外，禁止煤炭及其制品运输车辆进入禁煤区。
禁止分支的明文例外
-/
def check_dd849316cd96_14 : Rule :=
  ⟨"除为燃煤电厂、集中供热站和原料用煤单位运输煤炭的车辆外，禁止煤炭及其制品运输车辆进入禁煤区。", "禁止煤炭及其制品运输车辆进入禁煤区", "为燃煤电厂、集中供热站和原料用煤单位运输煤炭的车辆", .ban⟩
theorem rule_dd849316cd96_14 (e : Evidence) :
    (review check_dd849316cd96_14 e = .setAside ↔ e.generalCase check_dd849316cd96_14.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_dd849316cd96_14.exception = .yes) ∧
    (e.generalCase check_dd849316cd96_14.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_dd849316cd96_14.exception = .no → review check_dd849316cd96_14 e = active check_dd849316cd96_14 e) :=
  ⟨exception_iff check_dd849316cd96_14 e, ordinary check_dd849316cd96_14 e⟩
example : tests check_dd849316cd96_14 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
