import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第七条（节选）　市管水利工程为本市行政区域内重要的区域性骨干河道、跨县河道和市中心城区河道，以及由市本级建设的涵闸、抽水站等水利工程，工程名录由市水行政主管部门拟订，报市人民政府批准后公布。
经准许或通过后的事项时序
-/
def check_39f3af7ad3ce_7 : Rule :=
  ⟨"市管水利工程为本市行政区域内重要的区域性骨干河道、跨县河道和市中心城区河道，以及由市本级建设的涵闸、抽水站等水利工程，工程名录由市水行政主管部门拟订，报市人民政府批准后", .positive, "公布"⟩
theorem rule_39f3af7ad3ce_7 (e : Evidence) :
    review check_39f3af7ad3ce_7 e = .inOrder ↔ e.scope check_39f3af7ad3ce_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_39f3af7ad3ce_7.before = .yes ∧ requiredOutcome check_39f3af7ad3ce_7 e = .yes ∧
      e.secondRecorded check_39f3af7ad3ce_7.next = .yes ∧ ∃ i j, e.position check_39f3af7ad3ce_7.before = some i ∧
        e.position check_39f3af7ad3ce_7.next = some j ∧ i < j :=
  order_iff check_39f3af7ad3ce_7 e
example : tests check_39f3af7ad3ce_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
