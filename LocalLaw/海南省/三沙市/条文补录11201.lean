import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第五十条（节选）　省人大常委会审查认为报请批准的地方性法规与宪法、法律、行政法规和省级地方性法规相抵触需要修改的，由市人民代表大会法制委员会根据省人大常委会意见提出修改稿，经主任会议审议，提请市人大常委会审议决定后重新报请批准。
前一环节结束后的事项时序
-/
def check_31c058ae6067_50 : Rule :=
  ⟨"省人大常委会审查认为报请批准的地方性法规与宪法、法律、行政法规和省级地方性法规相抵触需要修改的，由市人民代表大会法制委员会根据省人大常委会意见提出修改稿，经主任会议审议，提请市人大常委会审议决定后", .done, "重新报请批准"⟩
theorem rule_31c058ae6067_50 (e : Evidence) :
    review check_31c058ae6067_50 e = .inOrder ↔ e.scope check_31c058ae6067_50.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_31c058ae6067_50.before = .yes ∧ requiredOutcome check_31c058ae6067_50 e = .yes ∧
      e.secondRecorded check_31c058ae6067_50.next = .yes ∧ ∃ i j, e.position check_31c058ae6067_50.before = some i ∧
        e.position check_31c058ae6067_50.next = some j ∧ i < j :=
  order_iff check_31c058ae6067_50 e
set_option maxRecDepth 4096 in
example : tests check_31c058ae6067_50 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
