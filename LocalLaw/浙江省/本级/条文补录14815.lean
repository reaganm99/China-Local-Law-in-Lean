import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第四条（节选）　提请人民代表大会代表票决的民生实事候选项目，应当经本级人民代表大会常务委员会审议后，提请人民代表大会全体会议票决。
前一环节结束后的事项时序
-/
def check_3c66e5e410a9_4 : Rule :=
  ⟨"提请人民代表大会代表票决的民生实事候选项目，应当经本级人民代表大会常务委员会审议后", .done, "，提请人民代表大会全体会议票决"⟩
theorem rule_3c66e5e410a9_4 (e : Evidence) :
    review check_3c66e5e410a9_4 e = .inOrder ↔ e.scope check_3c66e5e410a9_4.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3c66e5e410a9_4.before = .yes ∧ requiredOutcome check_3c66e5e410a9_4 e = .yes ∧
      e.secondRecorded check_3c66e5e410a9_4.next = .yes ∧ ∃ i j, e.position check_3c66e5e410a9_4.before = some i ∧
        e.position check_3c66e5e410a9_4.next = some j ∧ i < j :=
  order_iff check_3c66e5e410a9_4 e
example : tests check_3c66e5e410a9_4 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
