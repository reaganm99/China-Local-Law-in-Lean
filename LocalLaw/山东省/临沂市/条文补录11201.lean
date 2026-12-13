import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第十八条（节选）　新建城镇居住区配套建设的社区养老服务设施应当在验收合格后，由建设单位按照房地产开发项目建设条件意见书的约定移交给所在地县（区）人民政府民政部门。
经准许或通过后的事项时序
-/
def check_dfa819ccc36d_18 : Rule :=
  ⟨"新建城镇居住区配套建设的社区养老服务设施应当在验收合格后", .positive, "，由建设单位按照房地产开发项目建设条件意见书的约定移交给所在地县（区）人民政府民政部门"⟩
theorem rule_dfa819ccc36d_18 (e : Evidence) :
    review check_dfa819ccc36d_18 e = .inOrder ↔ e.scope check_dfa819ccc36d_18.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_dfa819ccc36d_18.before = .yes ∧ requiredOutcome check_dfa819ccc36d_18 e = .yes ∧
      e.secondRecorded check_dfa819ccc36d_18.next = .yes ∧ ∃ i j, e.position check_dfa819ccc36d_18.before = some i ∧
        e.position check_dfa819ccc36d_18.next = some j ∧ i < j :=
  order_iff check_dfa819ccc36d_18 e
example : tests check_dfa819ccc36d_18 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
