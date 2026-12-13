import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第五十三条（节选）　地方性法规解释草案经常务委员会会议审议后，由法制委员会根据常务委员会组成人员和有关方面的意见进行审议、修改，提出法规解释草案表决稿。
前一环节结束后的事项时序
-/
def check_97292c2c5e99_53 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议后", .done, "，由法制委员会根据常务委员会组成人员和有关方面的意见进行审议、修改，提出法规解释草案表决稿"⟩
theorem rule_97292c2c5e99_53 (e : Evidence) :
    review check_97292c2c5e99_53 e = .inOrder ↔ e.scope check_97292c2c5e99_53.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_97292c2c5e99_53.before = .yes ∧ requiredOutcome check_97292c2c5e99_53 e = .yes ∧
      e.secondRecorded check_97292c2c5e99_53.next = .yes ∧ ∃ i j, e.position check_97292c2c5e99_53.before = some i ∧
        e.position check_97292c2c5e99_53.next = some j ∧ i < j :=
  order_iff check_97292c2c5e99_53 e
example : tests check_97292c2c5e99_53 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
