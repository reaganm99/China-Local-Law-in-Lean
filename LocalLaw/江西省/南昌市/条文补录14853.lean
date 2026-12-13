import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第二十条（节选）　向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_3147a4f1ca12_20 : Rule :=
  ⟨"向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章规定的有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明"⟩
theorem rule_3147a4f1ca12_20 (e : Evidence) :
    review check_3147a4f1ca12_20 e = .inOrder ↔ e.scope check_3147a4f1ca12_20.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3147a4f1ca12_20.before = .yes ∧ requiredOutcome check_3147a4f1ca12_20 e = .yes ∧
      e.secondRecorded check_3147a4f1ca12_20.next = .yes ∧ ∃ i j, e.position check_3147a4f1ca12_20.before = some i ∧
        e.position check_3147a4f1ca12_20.next = some j ∧ i < j :=
  order_iff check_3147a4f1ca12_20 e
example : tests check_3147a4f1ca12_20 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第三十二条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后再交付表决。
前一环节结束后的事项时序
-/
def check_3147a4f1ca12_32 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后", .done, "再交付表决"⟩
theorem rule_3147a4f1ca12_32 (e : Evidence) :
    review check_3147a4f1ca12_32 e = .inOrder ↔ e.scope check_3147a4f1ca12_32.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3147a4f1ca12_32.before = .yes ∧ requiredOutcome check_3147a4f1ca12_32 e = .yes ∧
      e.secondRecorded check_3147a4f1ca12_32.next = .yes ∧ ∃ i j, e.position check_3147a4f1ca12_32.before = some i ∧
        e.position check_3147a4f1ca12_32.next = some j ∧ i < j :=
  order_iff check_3147a4f1ca12_32 e
example : tests check_3147a4f1ca12_32 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第三十四条（节选）　经一次常务委员会会议审议后即交付表决的法规案，在全体会议上听取提案人的说明和有关的专门委员会的审议意见报告，由会议进行审议。
前一环节结束后的事项时序
-/
def check_3147a4f1ca12_34 : Rule :=
  ⟨"经一次常务委员会会议审议后", .done, "即交付表决的法规案，在全体会议上听取提案人的说明和有关的专门委员会的审议意见报告，由会议进行审议"⟩
theorem rule_3147a4f1ca12_34 (e : Evidence) :
    review check_3147a4f1ca12_34 e = .inOrder ↔ e.scope check_3147a4f1ca12_34.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3147a4f1ca12_34.before = .yes ∧ requiredOutcome check_3147a4f1ca12_34 e = .yes ∧
      e.secondRecorded check_3147a4f1ca12_34.next = .yes ∧ ∃ i j, e.position check_3147a4f1ca12_34.before = some i ∧
        e.position check_3147a4f1ca12_34.next = some j ∧ i < j :=
  order_iff check_3147a4f1ca12_34 e
example : tests check_3147a4f1ca12_34 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
