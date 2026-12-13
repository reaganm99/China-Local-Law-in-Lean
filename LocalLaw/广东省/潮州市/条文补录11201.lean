import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第十二条（节选）　发电厂、变电站等电力设施用地符合《划拨用地目录》的，由电力设施建设单位向同级国土资源部门提出申请，经有批准权的人民政府批准后，方可以划拨方式取得土地使用权。
经准许或通过后的事项时序
-/
def check_741c424fed92_12 : Rule :=
  ⟨"发电厂、变电站等电力设施用地符合《划拨用地目录》的，由电力设施建设单位向同级国土资源部门提出申请，经有批准权的人民政府批准后", .positive, "，方可以划拨方式取得土地使用权"⟩
theorem rule_741c424fed92_12 (e : Evidence) :
    review check_741c424fed92_12 e = .inOrder ↔ e.scope check_741c424fed92_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_741c424fed92_12.before = .yes ∧ requiredOutcome check_741c424fed92_12 e = .yes ∧
      e.secondRecorded check_741c424fed92_12.next = .yes ∧ ∃ i j, e.position check_741c424fed92_12.before = some i ∧
        e.position check_741c424fed92_12.next = some j ∧ i < j :=
  order_iff check_741c424fed92_12 e
example : tests check_741c424fed92_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
