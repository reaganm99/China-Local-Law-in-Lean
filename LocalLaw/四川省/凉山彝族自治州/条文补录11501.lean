import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第二十六条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，常务委员会有关办事工作机构应当在会议举行的五日前，将法规草案及起草说明送达常务委员会组成人员。
义务分支的明文例外
-/
def check_c870e5fa9ef4_26 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，除特殊情况外，常务委员会有关办事工作机构应当在会议举行的五日前，将法规草案及起草说明送达常务委员会组成人员。", "常务委员会有关办事工作机构应当在会议举行的五日前，将法规草案及起草说明送达常务委员会组成人员", "特殊情况", .duty⟩
theorem rule_c870e5fa9ef4_26 (e : Evidence) :
    (review check_c870e5fa9ef4_26 e = .setAside ↔ e.generalCase check_c870e5fa9ef4_26.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_c870e5fa9ef4_26.exception = .yes) ∧
    (e.generalCase check_c870e5fa9ef4_26.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_c870e5fa9ef4_26.exception = .no → review check_c870e5fa9ef4_26 e = active check_c870e5fa9ef4_26 e) :=
  ⟨exception_iff check_c870e5fa9ef4_26 e, ordinary check_c870e5fa9ef4_26 e⟩
example : tests check_c870e5fa9ef4_26 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
