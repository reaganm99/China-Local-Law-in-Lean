import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第八条（节选）　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会依照本条例第三章规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_a4f0c10d137c_8 : Rule :=
  ⟨"向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会依照本条例第三章规定的有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明"⟩
theorem rule_a4f0c10d137c_8 (e : Evidence) :
    review check_a4f0c10d137c_8 e = .inOrder ↔ e.scope check_a4f0c10d137c_8.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a4f0c10d137c_8.before = .yes ∧ requiredOutcome check_a4f0c10d137c_8 e = .yes ∧
      e.secondRecorded check_a4f0c10d137c_8.next = .yes ∧ ∃ i j, e.position check_a4f0c10d137c_8.before = some i ∧
        e.position check_a4f0c10d137c_8.next = some j ∧ i < j :=
  order_iff check_a4f0c10d137c_8 e
example : tests check_a4f0c10d137c_8 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第十五条（节选）　经县（市、区）人民政府确定的预保护对象，报市人民政府批准后列入保护名录。
经准许或通过后的事项时序
-/
def check_4b5aa0d8d87f_15 : Rule :=
  ⟨"经县（市、区）人民政府确定的预保护对象，报市人民政府批准后", .positive, "列入保护名录"⟩
theorem rule_4b5aa0d8d87f_15 (e : Evidence) :
    review check_4b5aa0d8d87f_15 e = .inOrder ↔ e.scope check_4b5aa0d8d87f_15.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4b5aa0d8d87f_15.before = .yes ∧ requiredOutcome check_4b5aa0d8d87f_15 e = .yes ∧
      e.secondRecorded check_4b5aa0d8d87f_15.next = .yes ∧ ∃ i j, e.position check_4b5aa0d8d87f_15.before = some i ∧
        e.position check_4b5aa0d8d87f_15.next = some j ∧ i < j :=
  order_iff check_4b5aa0d8d87f_15 e
example : tests check_4b5aa0d8d87f_15 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
