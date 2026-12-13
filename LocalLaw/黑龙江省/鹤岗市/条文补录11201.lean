import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第四十七条（节选）　决定经一次常务委员会审议即交付表决的地方性法规案，提请常务委员会分组会议审议后，法制委员会根据常务委员会组成人员和各方面提出的意见进行审议、修改，向全体会议提出审议结果的报告和地方性法规草案表决稿。
前一环节结束后的事项时序
-/
def check_b2cfa1cf6481_47 : Rule :=
  ⟨"决定经一次常务委员会审议即交付表决的地方性法规案，提请常务委员会分组会议审议后", .done, "，法制委员会根据常务委员会组成人员和各方面提出的意见进行审议、修改，向全体会议提出审议结果的报告和地方性法规草案表决稿"⟩
theorem rule_b2cfa1cf6481_47 (e : Evidence) :
    review check_b2cfa1cf6481_47 e = .inOrder ↔ e.scope check_b2cfa1cf6481_47.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_b2cfa1cf6481_47.before = .yes ∧ requiredOutcome check_b2cfa1cf6481_47 e = .yes ∧
      e.secondRecorded check_b2cfa1cf6481_47.next = .yes ∧ ∃ i j, e.position check_b2cfa1cf6481_47.before = some i ∧
        e.position check_b2cfa1cf6481_47.next = some j ∧ i < j :=
  order_iff check_b2cfa1cf6481_47 e
example : tests check_b2cfa1cf6481_47 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
