import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第四十五条（节选）　住宅物业管理区域内的供水、供电、供气、供热、通信、有线电视等专业经营设施设备及相关管线，经依法组织验收合格后，移交给相关专业经营单位维护管理，专业经营单位应当接收。
经准许或通过后的事项时序
-/
def check_c3e7ee6c0924_45 : Rule :=
  ⟨"住宅物业管理区域内的供水、供电、供气、供热、通信、有线电视等专业经营设施设备及相关管线，经依法组织验收合格后", .positive, "，移交给相关专业经营单位维护管理，专业经营单位应当接收"⟩
theorem rule_c3e7ee6c0924_45 (e : Evidence) :
    review check_c3e7ee6c0924_45 e = .inOrder ↔ e.scope check_c3e7ee6c0924_45.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c3e7ee6c0924_45.before = .yes ∧ requiredOutcome check_c3e7ee6c0924_45 e = .yes ∧
      e.secondRecorded check_c3e7ee6c0924_45.next = .yes ∧ ∃ i j, e.position check_c3e7ee6c0924_45.before = some i ∧
        e.position check_c3e7ee6c0924_45.next = some j ∧ i < j :=
  order_iff check_c3e7ee6c0924_45 e
example : tests check_c3e7ee6c0924_45 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
