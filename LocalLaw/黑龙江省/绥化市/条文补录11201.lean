import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第十五条（节选）　新建及既有住宅二次供水设施建设改造完成并经验收合格后，方可移交公共供水单位管理。
经准许或通过后的事项时序
-/
def check_d8e0969f6ada_15 : Rule :=
  ⟨"新建及既有住宅二次供水设施建设改造完成并经验收合格后", .positive, "，方可移交公共供水单位管理"⟩
theorem rule_d8e0969f6ada_15 (e : Evidence) :
    review check_d8e0969f6ada_15 e = .inOrder ↔ e.scope check_d8e0969f6ada_15.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d8e0969f6ada_15.before = .yes ∧ requiredOutcome check_d8e0969f6ada_15 e = .yes ∧
      e.secondRecorded check_d8e0969f6ada_15.next = .yes ∧ ∃ i j, e.position check_d8e0969f6ada_15.before = some i ∧
        e.position check_d8e0969f6ada_15.next = some j ∧ i < j :=
  order_iff check_d8e0969f6ada_15 e
example : tests check_d8e0969f6ada_15 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
