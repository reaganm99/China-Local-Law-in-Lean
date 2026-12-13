import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第三十八条（节选）　各代表团应当将代表在审议各项报告中提出的意见，整理送交大会秘书处，由大会秘书处汇总向主席团报告，并对各项报告进行修改后，印发会议。
前一环节结束后的事项时序
-/
def check_c55ad1cb84af_38 : Rule :=
  ⟨"各代表团应当将代表在审议各项报告中提出的意见，整理送交大会秘书处，由大会秘书处汇总向主席团报告，并对各项报告进行修改后", .done, "，印发会议"⟩
theorem rule_c55ad1cb84af_38 (e : Evidence) :
    review check_c55ad1cb84af_38 e = .inOrder ↔ e.scope check_c55ad1cb84af_38.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c55ad1cb84af_38.before = .yes ∧ requiredOutcome check_c55ad1cb84af_38 e = .yes ∧
      e.secondRecorded check_c55ad1cb84af_38.next = .yes ∧ ∃ i j, e.position check_c55ad1cb84af_38.before = some i ∧
        e.position check_c55ad1cb84af_38.next = some j ∧ i < j :=
  order_iff check_c55ad1cb84af_38 e
example : tests check_c55ad1cb84af_38 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
