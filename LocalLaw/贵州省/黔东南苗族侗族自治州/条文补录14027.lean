import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第十五条（节选）　州人民政府相关部门和流域内县级人民政府根据国土空间规划编制㵲阳河流域保护综合规划和专项规划，报经批准后实施。
经准许或通过后的事项时序
-/
def check_5a1b3fc336a1_15 : Rule :=
  ⟨"州人民政府相关部门和流域内县级人民政府根据国土空间规划编制㵲阳河流域保护综合规划和专项规划，报经批准后", .positive, "实施"⟩
theorem rule_5a1b3fc336a1_15 (e : Evidence) :
    review check_5a1b3fc336a1_15 e = .inOrder ↔ e.scope check_5a1b3fc336a1_15.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_5a1b3fc336a1_15.before = .yes ∧ requiredOutcome check_5a1b3fc336a1_15 e = .yes ∧
      e.secondRecorded check_5a1b3fc336a1_15.next = .yes ∧ ∃ i j, e.position check_5a1b3fc336a1_15.before = some i ∧
        e.position check_5a1b3fc336a1_15.next = some j ∧ i < j :=
  order_iff check_5a1b3fc336a1_15 e
example : tests check_5a1b3fc336a1_15 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
