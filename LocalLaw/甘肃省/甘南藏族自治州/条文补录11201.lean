import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第四十条（节选）　常务委员会会议第一次审议后，法规草案由常务委员会法制工作委员会衔接征求省人民代表大会相关专门委员会和省人大常委会相关工作机构的意见。
前一环节结束后的事项时序
-/
def check_e170ceb835b4_40 : Rule :=
  ⟨"常务委员会会议第一次审议后", .done, "，法规草案由常务委员会法制工作委员会衔接征求省人民代表大会相关专门委员会和省人大常委会相关工作机构的意见"⟩
theorem rule_e170ceb835b4_40 (e : Evidence) :
    review check_e170ceb835b4_40 e = .inOrder ↔ e.scope check_e170ceb835b4_40.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e170ceb835b4_40.before = .yes ∧ requiredOutcome check_e170ceb835b4_40 e = .yes ∧
      e.secondRecorded check_e170ceb835b4_40.next = .yes ∧ ∃ i j, e.position check_e170ceb835b4_40.before = some i ∧
        e.position check_e170ceb835b4_40.next = some j ∧ i < j :=
  order_iff check_e170ceb835b4_40 e
example : tests check_e170ceb835b4_40 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
