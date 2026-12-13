import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第十一条（节选）　市人民代表大会及其常务委员会制定、修改、废止地方性法规，须报省人民代表大会常务委员会批准后发布公告予以公布。
经准许或通过后的事项时序
-/
def check_fa0e2ee84748_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定、修改、废止地方性法规，须报省人民代表大会常务委员会批准后", .positive, "发布公告予以公布"⟩
theorem rule_fa0e2ee84748_11 (e : Evidence) :
    review check_fa0e2ee84748_11 e = .inOrder ↔ e.scope check_fa0e2ee84748_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_fa0e2ee84748_11.before = .yes ∧ requiredOutcome check_fa0e2ee84748_11 e = .yes ∧
      e.secondRecorded check_fa0e2ee84748_11.next = .yes ∧ ∃ i j, e.position check_fa0e2ee84748_11.before = some i ∧
        e.position check_fa0e2ee84748_11.next = some j ∧ i < j :=
  order_iff check_fa0e2ee84748_11 e
example : tests check_fa0e2ee84748_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第五十三条（节选）　市人民代表大会常务委员会通过的地方性法规解释，报省人民代表大会常务委员会批准后发布公告予以公布。
经准许或通过后的事项时序
-/
def check_fa0e2ee84748_53 : Rule :=
  ⟨"市人民代表大会常务委员会通过的地方性法规解释，报省人民代表大会常务委员会批准后", .positive, "发布公告予以公布"⟩
theorem rule_fa0e2ee84748_53 (e : Evidence) :
    review check_fa0e2ee84748_53 e = .inOrder ↔ e.scope check_fa0e2ee84748_53.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_fa0e2ee84748_53.before = .yes ∧ requiredOutcome check_fa0e2ee84748_53 e = .yes ∧
      e.secondRecorded check_fa0e2ee84748_53.next = .yes ∧ ∃ i j, e.position check_fa0e2ee84748_53.before = some i ∧
        e.position check_fa0e2ee84748_53.next = some j ∧ i < j :=
  order_iff check_fa0e2ee84748_53 e
example : tests check_fa0e2ee84748_53 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
