import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第二十七条（节选）　向自治州人民代表大会提出的法规案，在自治州人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议审议后，作出提请自治州人民代表大会审议的决定。
前一环节结束后的事项时序
-/
def check_f49b044c4245_27 : Rule :=
  ⟨"向自治州人民代表大会提出的法规案，在自治州人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议审议后", .done, "，作出提请自治州人民代表大会审议的决定"⟩
theorem rule_f49b044c4245_27 (e : Evidence) :
    review check_f49b044c4245_27 e = .inOrder ↔ e.scope check_f49b044c4245_27.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f49b044c4245_27.before = .yes ∧ requiredOutcome check_f49b044c4245_27 e = .yes ∧
      e.secondRecorded check_f49b044c4245_27.next = .yes ∧ ∃ i j, e.position check_f49b044c4245_27.before = some i ∧
        e.position check_f49b044c4245_27.next = some j ∧ i < j :=
  order_iff check_f49b044c4245_27 e
example : tests check_f49b044c4245_27 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
