import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第二十八条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在会议举行的七日前，将地方性法规草案及说明印发常务委员会组成人员。
义务分支的明文例外
-/
def check_8a2adb595eb6_28 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在会议举行的七日前，将地方性法规草案及说明印发常务委员会组成人员。", "常务委员会办公室应当在会议举行的七日前，将地方性法规草案及说明印发常务委员会组成人员", "特殊情况", .duty⟩
theorem rule_8a2adb595eb6_28 (e : Evidence) :
    (review check_8a2adb595eb6_28 e = .setAside ↔ e.generalCase check_8a2adb595eb6_28.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_8a2adb595eb6_28.exception = .yes) ∧
    (e.generalCase check_8a2adb595eb6_28.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_8a2adb595eb6_28.exception = .no → review check_8a2adb595eb6_28 e = active check_8a2adb595eb6_28 e) :=
  ⟨exception_iff check_8a2adb595eb6_28 e, ordinary check_8a2adb595eb6_28 e⟩
example : tests check_8a2adb595eb6_28 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
