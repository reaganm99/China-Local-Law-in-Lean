import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文节选
第十条（节选）　向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_1f3ec6511c3a_10 : Rule :=
  ⟨"向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会审议后", .done, "，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明"⟩
theorem rule_1f3ec6511c3a_10 (e : Evidence) :
    review check_1f3ec6511c3a_10 e = .inOrder ↔ e.scope check_1f3ec6511c3a_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1f3ec6511c3a_10.before = .yes ∧ requiredOutcome check_1f3ec6511c3a_10 e = .yes ∧
      e.secondRecorded check_1f3ec6511c3a_10.next = .yes ∧ ∃ i j, e.position check_1f3ec6511c3a_10.before = some i ∧
        e.position check_1f3ec6511c3a_10.next = some j ∧ i < j :=
  order_iff check_1f3ec6511c3a_10 e
example : tests check_1f3ec6511c3a_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第十五条（节选）　农村村民宅基地申请依法经农村村民集体讨论通过并在本集体范围内公示后，报乡镇人民政府审核批准。
前一环节结束后的事项时序
-/
def check_ae117bee136b_15 : Rule :=
  ⟨"农村村民宅基地申请依法经农村村民集体讨论通过并在本集体范围内公示后", .done, "，报乡镇人民政府审核批准"⟩
theorem rule_ae117bee136b_15 (e : Evidence) :
    review check_ae117bee136b_15 e = .inOrder ↔ e.scope check_ae117bee136b_15.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_ae117bee136b_15.before = .yes ∧ requiredOutcome check_ae117bee136b_15 e = .yes ∧
      e.secondRecorded check_ae117bee136b_15.next = .yes ∧ ∃ i j, e.position check_ae117bee136b_15.before = some i ∧
        e.position check_ae117bee136b_15.next = some j ∧ i < j :=
  order_iff check_ae117bee136b_15 e
example : tests check_ae117bee136b_15 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
