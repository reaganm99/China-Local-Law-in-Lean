import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第十七条（节选）　向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第六章规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_a97c2fdcdf8b_17 : Rule :=
  ⟨"向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第六章规定的有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明"⟩
theorem rule_a97c2fdcdf8b_17 (e : Evidence) :
    review check_a97c2fdcdf8b_17 e = .inOrder ↔ e.scope check_a97c2fdcdf8b_17.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a97c2fdcdf8b_17.before = .yes ∧ requiredOutcome check_a97c2fdcdf8b_17 e = .yes ∧
      e.secondRecorded check_a97c2fdcdf8b_17.next = .yes ∧ ∃ i j, e.position check_a97c2fdcdf8b_17.before = some i ∧
        e.position check_a97c2fdcdf8b_17.next = some j ∧ i < j :=
  order_iff check_a97c2fdcdf8b_17 e
example : tests check_a97c2fdcdf8b_17 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《漳州水仙花保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef
原文节选
第二十二条（节选）　本市其他适合种植漳州水仙花的产区，由所在地县（区）人民政府报市人民政府批准公布后，纳入漳州水仙花传统种植区范围。
前一环节结束后的事项时序
-/
def check_711183634ab7_22 : Rule :=
  ⟨"本市其他适合种植漳州水仙花的产区，由所在地县（区）人民政府报市人民政府批准公布后", .done, "，纳入漳州水仙花传统种植区范围"⟩
theorem rule_711183634ab7_22 (e : Evidence) :
    review check_711183634ab7_22 e = .inOrder ↔ e.scope check_711183634ab7_22.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_711183634ab7_22.before = .yes ∧ requiredOutcome check_711183634ab7_22 e = .yes ∧
      e.secondRecorded check_711183634ab7_22.next = .yes ∧ ∃ i j, e.position check_711183634ab7_22.before = some i ∧
        e.position check_711183634ab7_22.next = some j ∧ i < j :=
  order_iff check_711183634ab7_22 e
example : tests check_711183634ab7_22 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
