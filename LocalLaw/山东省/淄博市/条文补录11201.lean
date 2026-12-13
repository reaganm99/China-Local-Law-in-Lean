import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第十六条（节选）　埋设地下管道、电缆以及工程建设确需临时使用林地的，应当经区、县以上林业行政主管部门审核同意后，依照有关土地管理的法律、行政法规办理临时建设用地审批手续。
经准许或通过后的事项时序
-/
def check_bba5986f57b5_16 : Rule :=
  ⟨"埋设地下管道、电缆以及工程建设确需临时使用林地的，应当经区、县以上林业行政主管部门审核同意后", .positive, "，依照有关土地管理的法律、行政法规办理临时建设用地审批手续"⟩
theorem rule_bba5986f57b5_16 (e : Evidence) :
    review check_bba5986f57b5_16 e = .inOrder ↔ e.scope check_bba5986f57b5_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_bba5986f57b5_16.before = .yes ∧ requiredOutcome check_bba5986f57b5_16 e = .yes ∧
      e.secondRecorded check_bba5986f57b5_16.next = .yes ∧ ∃ i j, e.position check_bba5986f57b5_16.before = some i ∧
        e.position check_bba5986f57b5_16.next = some j ∧ i < j :=
  order_iff check_bba5986f57b5_16 e
example : tests check_bba5986f57b5_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
