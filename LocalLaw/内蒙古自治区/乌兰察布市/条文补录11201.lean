import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第三十五条（节选）　老旧住宅小区改造完成后，按照本条例的相关规定，筹备召开业主大会，推行物业管理。
前一环节结束后的事项时序
-/
def check_2220f4bfd8f0_35 : Rule :=
  ⟨"老旧住宅小区改造完成后", .done, "，按照本条例的相关规定，筹备召开业主大会，推行物业管理"⟩
theorem rule_2220f4bfd8f0_35 (e : Evidence) :
    review check_2220f4bfd8f0_35 e = .inOrder ↔ e.scope check_2220f4bfd8f0_35.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_2220f4bfd8f0_35.before = .yes ∧ requiredOutcome check_2220f4bfd8f0_35 e = .yes ∧
      e.secondRecorded check_2220f4bfd8f0_35.next = .yes ∧ ∃ i j, e.position check_2220f4bfd8f0_35.before = some i ∧
        e.position check_2220f4bfd8f0_35.next = some j ∧ i < j :=
  order_iff check_2220f4bfd8f0_35 e
example : tests check_2220f4bfd8f0_35 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
