import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第三十二条（节选）　供水价格因运营成本等因素需要进行调整的，由供水企业提出水价调整申请，报市价格主管部门按法定程序批准后公布执行。
经准许或通过后的事项时序
-/
def check_16538e860a12_32 : Rule :=
  ⟨"供水价格因运营成本等因素需要进行调整的，由供水企业提出水价调整申请，报市价格主管部门按法定程序批准后", .positive, "公布执行"⟩
theorem rule_16538e860a12_32 (e : Evidence) :
    review check_16538e860a12_32 e = .inOrder ↔ e.scope check_16538e860a12_32.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_16538e860a12_32.before = .yes ∧ requiredOutcome check_16538e860a12_32 e = .yes ∧
      e.secondRecorded check_16538e860a12_32.next = .yes ∧ ∃ i j, e.position check_16538e860a12_32.before = some i ∧
        e.position check_16538e860a12_32.next = some j ∧ i < j :=
  order_iff check_16538e860a12_32 e
example : tests check_16538e860a12_32 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文节选
第九条（节选）　新建住宅小区应当预留公用配套电力设施用地、用房和通道，经验收合格后，建设单位应当将小区电力设施移交电力企业管理维护。
经准许或通过后的事项时序
-/
def check_67ee9cf28507_9 : Rule :=
  ⟨"新建住宅小区应当预留公用配套电力设施用地、用房和通道，经验收合格后", .positive, "，建设单位应当将小区电力设施移交电力企业管理维护"⟩
theorem rule_67ee9cf28507_9 (e : Evidence) :
    review check_67ee9cf28507_9 e = .inOrder ↔ e.scope check_67ee9cf28507_9.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_67ee9cf28507_9.before = .yes ∧ requiredOutcome check_67ee9cf28507_9 e = .yes ∧
      e.secondRecorded check_67ee9cf28507_9.next = .yes ∧ ∃ i j, e.position check_67ee9cf28507_9.before = some i ∧
        e.position check_67ee9cf28507_9.next = some j ∧ i < j :=
  order_iff check_67ee9cf28507_9 e
example : tests check_67ee9cf28507_9 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
