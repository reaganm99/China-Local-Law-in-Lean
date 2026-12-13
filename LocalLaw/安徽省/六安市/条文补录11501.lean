import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第四十二条（节选）　大中型工程车、大中型农业机械车辆、大中型客货运输车辆等不得在住宅小区内停放，因施工等特殊需要，临时通行或者停放的除外。
禁止分支的明文例外
-/
def check_f884e4c798b8_42 : Rule :=
  ⟨"大中型工程车、大中型农业机械车辆、大中型客货运输车辆等不得在住宅小区内停放，因施工等特殊需要，临时通行或者停放的除外。", "大中型工程车、大中型农业机械车辆、大中型客货运输车辆等不得在住宅小区内停放，因施工等特殊需要", "临时通行或者停放的", .ban⟩
theorem rule_f884e4c798b8_42 (e : Evidence) :
    (review check_f884e4c798b8_42 e = .setAside ↔ e.generalCase check_f884e4c798b8_42.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_f884e4c798b8_42.exception = .yes) ∧
    (e.generalCase check_f884e4c798b8_42.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_f884e4c798b8_42.exception = .no → review check_f884e4c798b8_42 e = active check_f884e4c798b8_42 e) :=
  ⟨exception_iff check_f884e4c798b8_42 e, ordinary check_f884e4c798b8_42 e⟩
example : tests check_f884e4c798b8_42 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
