import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第五十九条（节选）　市人民代表大会常务委员会作出的地方性法规解释，报请省人民代表大会常务委员会批准后生效。
经准许或通过后的事项时序
-/
def check_66c67b599b06_59 : Rule :=
  ⟨"市人民代表大会常务委员会作出的地方性法规解释，报请省人民代表大会常务委员会批准后", .positive, "生效"⟩
theorem rule_66c67b599b06_59 (e : Evidence) :
    review check_66c67b599b06_59 e = .inOrder ↔ e.scope check_66c67b599b06_59.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_66c67b599b06_59.before = .yes ∧ requiredOutcome check_66c67b599b06_59 e = .yes ∧
      e.secondRecorded check_66c67b599b06_59.next = .yes ∧ ∃ i j, e.position check_66c67b599b06_59.before = some i ∧
        e.position check_66c67b599b06_59.next = some j ∧ i < j :=
  order_iff check_66c67b599b06_59 e
example : tests check_66c67b599b06_59 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
