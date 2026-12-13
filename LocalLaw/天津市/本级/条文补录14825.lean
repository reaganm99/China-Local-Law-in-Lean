import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第三十六条（节选）　市住房公积金管理中心的管理费用，由市住房公积金管理中心按照规定的标准编制全年预算支出总额，报市财政部门批准后，从住房公积金增值收益中上交市财政，由市财政拨付。
经准许或通过后的事项时序
-/
def check_545467a8a381_36 : Rule :=
  ⟨"市住房公积金管理中心的管理费用，由市住房公积金管理中心按照规定的标准编制全年预算支出总额，报市财政部门批准后", .positive, "，从住房公积金增值收益中上交市财政，由市财政拨付"⟩
theorem rule_545467a8a381_36 (e : Evidence) :
    review check_545467a8a381_36 e = .inOrder ↔ e.scope check_545467a8a381_36.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_545467a8a381_36.before = .yes ∧ requiredOutcome check_545467a8a381_36 e = .yes ∧
      e.secondRecorded check_545467a8a381_36.next = .yes ∧ ∃ i j, e.position check_545467a8a381_36.before = some i ∧
        e.position check_545467a8a381_36.next = some j ∧ i < j :=
  order_iff check_545467a8a381_36 e
example : tests check_545467a8a381_36 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
