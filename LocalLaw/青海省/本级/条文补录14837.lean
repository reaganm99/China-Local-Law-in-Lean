import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第四十八条（节选）　在草原上开展经营性旅游活动，应当符合有关草原保护、建设、利用规划，经县级以上人民政府林业草原主管部门批准后，方可办理有关手续。
经准许或通过后的事项时序
-/
def check_d4ff5d87c899_48 : Rule :=
  ⟨"在草原上开展经营性旅游活动，应当符合有关草原保护、建设、利用规划，经县级以上人民政府林业草原主管部门批准后", .positive, "，方可办理有关手续"⟩
theorem rule_d4ff5d87c899_48 (e : Evidence) :
    review check_d4ff5d87c899_48 e = .inOrder ↔ e.scope check_d4ff5d87c899_48.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d4ff5d87c899_48.before = .yes ∧ requiredOutcome check_d4ff5d87c899_48 e = .yes ∧
      e.secondRecorded check_d4ff5d87c899_48.next = .yes ∧ ∃ i j, e.position check_d4ff5d87c899_48.before = some i ∧
        e.position check_d4ff5d87c899_48.next = some j ∧ i < j :=
  order_iff check_d4ff5d87c899_48 e
example : tests check_d4ff5d87c899_48 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
