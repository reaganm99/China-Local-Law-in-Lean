import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第三十三条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，自治区人民代表大会常务委员会办公厅应当在常务委员会会议举行七日前，将法规草案及说明发给常务委员会组成人员。
义务分支的明文例外
-/
def check_0c4bde179be1_33 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，除特殊情况外，自治区人民代表大会常务委员会办公厅应当在常务委员会会议举行七日前，将法规草案及说明发给常务委员会组成人员。", "自治区人民代表大会常务委员会办公厅应当在常务委员会会议举行七日前，将法规草案及说明发给常务委员会组成人员", "特殊情况", .duty⟩
theorem rule_0c4bde179be1_33 (e : Evidence) :
    (review check_0c4bde179be1_33 e = .setAside ↔ e.generalCase check_0c4bde179be1_33.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_0c4bde179be1_33.exception = .yes) ∧
    (e.generalCase check_0c4bde179be1_33.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_0c4bde179be1_33.exception = .no → review check_0c4bde179be1_33 e = active check_0c4bde179be1_33 e) :=
  ⟨exception_iff check_0c4bde179be1_33 e, ordinary check_0c4bde179be1_33 e⟩
example : tests check_0c4bde179be1_33 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
