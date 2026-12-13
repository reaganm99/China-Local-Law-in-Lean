import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第十一条（节选）　市、县（市）自然资源和规划行政主管部门按照相关标准规范，结合城市绿地系统规划，在国土空间规划中划定城市绿线，按照法定程序批准后实施。
经准许或通过后的事项时序
-/
def check_4dd4e4997210_11 : Rule :=
  ⟨"市、县（市）自然资源和规划行政主管部门按照相关标准规范，结合城市绿地系统规划，在国土空间规划中划定城市绿线，按照法定程序批准后", .positive, "实施"⟩
theorem rule_4dd4e4997210_11 (e : Evidence) :
    review check_4dd4e4997210_11 e = .inOrder ↔ e.scope check_4dd4e4997210_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4dd4e4997210_11.before = .yes ∧ requiredOutcome check_4dd4e4997210_11 e = .yes ∧
      e.secondRecorded check_4dd4e4997210_11.next = .yes ∧ ∃ i j, e.position check_4dd4e4997210_11.before = some i ∧
        e.position check_4dd4e4997210_11.next = some j ∧ i < j :=
  order_iff check_4dd4e4997210_11 e
example : tests check_4dd4e4997210_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
