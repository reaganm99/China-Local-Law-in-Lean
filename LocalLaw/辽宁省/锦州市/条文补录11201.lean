import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第五十八条（节选）　省人民代表大会常务委员会批准地方性法规并附修改意见的，常务委员会按照所附修改意见修改后公布地方性法规。
前一环节结束后的事项时序
-/
def check_66e50e816a9c_58 : Rule :=
  ⟨"省人民代表大会常务委员会批准地方性法规并附修改意见的，常务委员会按照所附修改意见修改后", .done, "公布地方性法规"⟩
theorem rule_66e50e816a9c_58 (e : Evidence) :
    review check_66e50e816a9c_58 e = .inOrder ↔ e.scope check_66e50e816a9c_58.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_66e50e816a9c_58.before = .yes ∧ requiredOutcome check_66e50e816a9c_58 e = .yes ∧
      e.secondRecorded check_66e50e816a9c_58.next = .yes ∧ ∃ i j, e.position check_66e50e816a9c_58.before = some i ∧
        e.position check_66e50e816a9c_58.next = some j ∧ i < j :=
  order_iff check_66e50e816a9c_58 e
example : tests check_66e50e816a9c_58 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《锦州市锦凌水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e
原文节选
第八条（节选）　根据水源保护的需要，在水源保护区外围划设一定的区域作为准保护区，具体范围经省人民政府批准后向社会公布。
经准许或通过后的事项时序
-/
def check_393c663015b8_8 : Rule :=
  ⟨"根据水源保护的需要，在水源保护区外围划设一定的区域作为准保护区，具体范围经省人民政府批准后", .positive, "向社会公布"⟩
theorem rule_393c663015b8_8 (e : Evidence) :
    review check_393c663015b8_8 e = .inOrder ↔ e.scope check_393c663015b8_8.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_393c663015b8_8.before = .yes ∧ requiredOutcome check_393c663015b8_8 e = .yes ∧
      e.secondRecorded check_393c663015b8_8.next = .yes ∧ ∃ i j, e.position check_393c663015b8_8.before = some i ∧
        e.position check_393c663015b8_8.next = some j ∧ i < j :=
  order_iff check_393c663015b8_8 e
example : tests check_393c663015b8_8 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
