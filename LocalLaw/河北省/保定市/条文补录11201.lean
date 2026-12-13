import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第十二条（节选）　市、县（市）自然资源和规划主管部门按照相关标准规范，结合城市绿地系统规划，在国土空间规划中划定城市绿线，按照法定程序批准后实施。
经准许或通过后的事项时序
-/
def check_c0c1300d0bb2_12 : Rule :=
  ⟨"市、县（市）自然资源和规划主管部门按照相关标准规范，结合城市绿地系统规划，在国土空间规划中划定城市绿线，按照法定程序批准后", .positive, "实施"⟩
theorem rule_c0c1300d0bb2_12 (e : Evidence) :
    review check_c0c1300d0bb2_12 e = .inOrder ↔ e.scope check_c0c1300d0bb2_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c0c1300d0bb2_12.before = .yes ∧ requiredOutcome check_c0c1300d0bb2_12 e = .yes ∧
      e.secondRecorded check_c0c1300d0bb2_12.next = .yes ∧ ∃ i j, e.position check_c0c1300d0bb2_12.before = some i ∧
        e.position check_c0c1300d0bb2_12.next = some j ∧ i < j :=
  order_iff check_c0c1300d0bb2_12 e
example : tests check_c0c1300d0bb2_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
