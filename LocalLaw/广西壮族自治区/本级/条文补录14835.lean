import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第八十八条（节选）　物业服务人先行垫付紧急维修、更新、改造费用的，可以在工程竣工验收合格后，按规定办理核销手续。
经准许或通过后的事项时序
-/
def check_d2c63f5fc350_88 : Rule :=
  ⟨"物业服务人先行垫付紧急维修、更新、改造费用的，可以在工程竣工验收合格后", .positive, "，按规定办理核销手续"⟩
theorem rule_d2c63f5fc350_88 (e : Evidence) :
    review check_d2c63f5fc350_88 e = .inOrder ↔ e.scope check_d2c63f5fc350_88.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d2c63f5fc350_88.before = .yes ∧ requiredOutcome check_d2c63f5fc350_88 e = .yes ∧
      e.secondRecorded check_d2c63f5fc350_88.next = .yes ∧ ∃ i j, e.position check_d2c63f5fc350_88.before = some i ∧
        e.position check_d2c63f5fc350_88.next = some j ∧ i < j :=
  order_iff check_d2c63f5fc350_88 e
example : tests check_d2c63f5fc350_88 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
