import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第三十五条（节选）　道路停车位收费标准根据不同区域、不同时段、差别收费的原则制定，按照法定程序决定后向社会公布。
前一环节结束后的事项时序
-/
def check_22daafd5699d_35 : Rule :=
  ⟨"道路停车位收费标准根据不同区域、不同时段、差别收费的原则制定，按照法定程序决定后", .done, "向社会公布"⟩
theorem rule_22daafd5699d_35 (e : Evidence) :
    review check_22daafd5699d_35 e = .inOrder ↔ e.scope check_22daafd5699d_35.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_22daafd5699d_35.before = .yes ∧ requiredOutcome check_22daafd5699d_35 e = .yes ∧
      e.secondRecorded check_22daafd5699d_35.next = .yes ∧ ∃ i j, e.position check_22daafd5699d_35.before = some i ∧
        e.position check_22daafd5699d_35.next = some j ∧ i < j :=
  order_iff check_22daafd5699d_35 e
example : tests check_22daafd5699d_35 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
