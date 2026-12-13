import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第二十一条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经过三次常务委员会会议审议后再交付表决。
前一环节结束后的事项时序
-/
def check_465b776b4f52_21 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规案，一般应当经过三次常务委员会会议审议后", .done, "再交付表决"⟩
theorem rule_465b776b4f52_21 (e : Evidence) :
    review check_465b776b4f52_21 e = .inOrder ↔ e.scope check_465b776b4f52_21.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_465b776b4f52_21.before = .yes ∧ requiredOutcome check_465b776b4f52_21 e = .yes ∧
      e.secondRecorded check_465b776b4f52_21.next = .yes ∧ ∃ i j, e.position check_465b776b4f52_21.before = some i ∧
        e.position check_465b776b4f52_21.next = some j ∧ i < j :=
  order_iff check_465b776b4f52_21 e
example : tests check_465b776b4f52_21 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
