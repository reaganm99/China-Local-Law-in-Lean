import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第三十五条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在会议举行的七日前，将地方性法规草案及其说明发给常务委员会组成人员。
义务分支的明文例外
-/
def check_79f67560119f_35 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在会议举行的七日前，将地方性法规草案及其说明发给常务委员会组成人员。", "常务委员会办公室应当在会议举行的七日前，将地方性法规草案及其说明发给常务委员会组成人员", "特殊情况", .duty⟩
theorem rule_79f67560119f_35 (e : Evidence) :
    (review check_79f67560119f_35 e = .setAside ↔ e.generalCase check_79f67560119f_35.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_79f67560119f_35.exception = .yes) ∧
    (e.generalCase check_79f67560119f_35.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_79f67560119f_35.exception = .no → review check_79f67560119f_35 e = active check_79f67560119f_35 e) :=
  ⟨exception_iff check_79f67560119f_35 e, ordinary check_79f67560119f_35 e⟩
example : tests check_79f67560119f_35 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
