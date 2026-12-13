import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第二十五条（节选）　计划烧除方案经同级人民政府批准后组织实施。
经准许或通过后的事项时序
-/
def check_16a9b8ecc40f_25 : Rule :=
  ⟨"计划烧除方案经同级人民政府批准后", .positive, "组织实施"⟩
theorem rule_16a9b8ecc40f_25 (e : Evidence) :
    review check_16a9b8ecc40f_25 e = .inOrder ↔ e.scope check_16a9b8ecc40f_25.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_16a9b8ecc40f_25.before = .yes ∧ requiredOutcome check_16a9b8ecc40f_25 e = .yes ∧
      e.secondRecorded check_16a9b8ecc40f_25.next = .yes ∧ ∃ i j, e.position check_16a9b8ecc40f_25.before = some i ∧
        e.position check_16a9b8ecc40f_25.next = some j ∧ i < j :=
  order_iff check_16a9b8ecc40f_25 e
example : tests check_16a9b8ecc40f_25 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
