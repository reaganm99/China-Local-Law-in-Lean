import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第四十四条（节选）　部分修改的法规案，由提案人在常务委员会全体会议上作出说明，经常务委员会分组会议审议后，由法制委员会提出审议结果的报告和法规草案修改稿。
前一环节结束后的事项时序
-/
def check_c616770fb9e7_44 : Rule :=
  ⟨"部分修改的法规案，由提案人在常务委员会全体会议上作出说明，经常务委员会分组会议审议后", .done, "，由法制委员会提出审议结果的报告和法规草案修改稿"⟩
theorem rule_c616770fb9e7_44 (e : Evidence) :
    review check_c616770fb9e7_44 e = .inOrder ↔ e.scope check_c616770fb9e7_44.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c616770fb9e7_44.before = .yes ∧ requiredOutcome check_c616770fb9e7_44 e = .yes ∧
      e.secondRecorded check_c616770fb9e7_44.next = .yes ∧ ∃ i j, e.position check_c616770fb9e7_44.before = some i ∧
        e.position check_c616770fb9e7_44.next = some j ∧ i < j :=
  order_iff check_c616770fb9e7_44 e
example : tests check_c616770fb9e7_44 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
