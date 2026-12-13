import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第十一条（节选）　立法规划和年度立法计划草案应当由常务委员会法制工作机构征求省人大常委会有关工作机构意见，提请主任会议研究，按照程序报请批准后，向社会公布并报省人民代表大会常务委员会。
经准许或通过后的事项时序
-/
def check_76f97ed2bf2d_11 : Rule :=
  ⟨"立法规划和年度立法计划草案应当由常务委员会法制工作机构征求省人大常委会有关工作机构意见，提请主任会议研究，按照程序报请批准后", .positive, "，向社会公布并报省人民代表大会常务委员会"⟩
theorem rule_76f97ed2bf2d_11 (e : Evidence) :
    review check_76f97ed2bf2d_11 e = .inOrder ↔ e.scope check_76f97ed2bf2d_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_76f97ed2bf2d_11.before = .yes ∧ requiredOutcome check_76f97ed2bf2d_11 e = .yes ∧
      e.secondRecorded check_76f97ed2bf2d_11.next = .yes ∧ ∃ i j, e.position check_76f97ed2bf2d_11.before = some i ∧
        e.position check_76f97ed2bf2d_11.next = some j ∧ i < j :=
  order_iff check_76f97ed2bf2d_11 e
example : tests check_76f97ed2bf2d_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
