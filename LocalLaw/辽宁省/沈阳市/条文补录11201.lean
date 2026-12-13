import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第十七条（节选）　立法规划和年度立法计划由市人民代表大会常务委员会主任会议（以下简称主任会议）通过，按照程序报请批准后向社会公布。
经准许或通过后的事项时序
-/
def check_cbc36c1f145c_17 : Rule :=
  ⟨"立法规划和年度立法计划由市人民代表大会常务委员会主任会议（以下简称主任会议）通过，按照程序报请批准后", .positive, "向社会公布"⟩
theorem rule_cbc36c1f145c_17 (e : Evidence) :
    review check_cbc36c1f145c_17 e = .inOrder ↔ e.scope check_cbc36c1f145c_17.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_cbc36c1f145c_17.before = .yes ∧ requiredOutcome check_cbc36c1f145c_17 e = .yes ∧
      e.secondRecorded check_cbc36c1f145c_17.next = .yes ∧ ∃ i j, e.position check_cbc36c1f145c_17.before = some i ∧
        e.position check_cbc36c1f145c_17.next = some j ∧ i < j :=
  order_iff check_cbc36c1f145c_17 e
example : tests check_cbc36c1f145c_17 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
