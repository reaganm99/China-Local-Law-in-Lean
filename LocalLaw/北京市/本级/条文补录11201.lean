import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第十二条（节选）　在开发区投资兴办企业事业项目，应当向开发区管委会提出申请，经审核批准后，依法办理土地使用、工商登记和税务登记等手续。
经准许或通过后的事项时序
-/
def check_a4db9d566f2a_12 : Rule :=
  ⟨"在开发区投资兴办企业事业项目，应当向开发区管委会提出申请，经审核批准后", .positive, "，依法办理土地使用、工商登记和税务登记等手续"⟩
theorem rule_a4db9d566f2a_12 (e : Evidence) :
    review check_a4db9d566f2a_12 e = .inOrder ↔ e.scope check_a4db9d566f2a_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a4db9d566f2a_12.before = .yes ∧ requiredOutcome check_a4db9d566f2a_12 e = .yes ∧
      e.secondRecorded check_a4db9d566f2a_12.next = .yes ∧ ∃ i j, e.position check_a4db9d566f2a_12.before = some i ∧
        e.position check_a4db9d566f2a_12.next = some j ∧ i < j :=
  order_iff check_a4db9d566f2a_12 e
example : tests check_a4db9d566f2a_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
