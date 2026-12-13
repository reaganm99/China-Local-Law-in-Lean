import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第十三条（节选）　省人民政府提出的有关重大事项的议案或者报告，省监察委员会、省高级人民法院、省人民检察院提出的有关重大事项的报告，应当在省人大常委会会议举行的三十日前报送，因特殊情况需要临时报告的除外。
义务分支的明文例外
-/
def check_89b11d5aa2ba_13 : Rule :=
  ⟨"省人民政府提出的有关重大事项的议案或者报告，省监察委员会、省高级人民法院、省人民检察院提出的有关重大事项的报告，应当在省人大常委会会议举行的三十日前报送，因特殊情况需要临时报告的除外。", "省人民政府提出的有关重大事项的议案或者报告，省监察委员会、省高级人民法院、省人民检察院提出的有关重大事项的报告，应当在省人大常委会会议举行的三十日前报送", "因特殊情况需要临时报告的", .duty⟩
theorem rule_89b11d5aa2ba_13 (e : Evidence) :
    (review check_89b11d5aa2ba_13 e = .setAside ↔ e.generalCase check_89b11d5aa2ba_13.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_89b11d5aa2ba_13.exception = .yes) ∧
    (e.generalCase check_89b11d5aa2ba_13.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_89b11d5aa2ba_13.exception = .no → review check_89b11d5aa2ba_13 e = active check_89b11d5aa2ba_13 e) :=
  ⟨exception_iff check_89b11d5aa2ba_13 e, ordinary check_89b11d5aa2ba_13 e⟩
example : tests check_89b11d5aa2ba_13 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
