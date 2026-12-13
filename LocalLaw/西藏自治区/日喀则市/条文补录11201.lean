import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第二十一条（节选）　市人民代表大会主席团交付常务委员会审议的议案，由专门委员会审议、提出报告后，再由主任会议提请常务委员会会议审议。
前一环节结束后的事项时序
-/
def check_f515d6b96ae2_21 : Rule :=
  ⟨"市人民代表大会主席团交付常务委员会审议的议案，由专门委员会审议、提出报告后", .done, "，再由主任会议提请常务委员会会议审议"⟩
theorem rule_f515d6b96ae2_21 (e : Evidence) :
    review check_f515d6b96ae2_21 e = .inOrder ↔ e.scope check_f515d6b96ae2_21.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f515d6b96ae2_21.before = .yes ∧ requiredOutcome check_f515d6b96ae2_21 e = .yes ∧
      e.secondRecorded check_f515d6b96ae2_21.next = .yes ∧ ∃ i j, e.position check_f515d6b96ae2_21.before = some i ∧
        e.position check_f515d6b96ae2_21.next = some j ∧ i < j :=
  order_iff check_f515d6b96ae2_21 e
example : tests check_f515d6b96ae2_21 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
