import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第二十九条（节选）　市住房公积金管理中心的管理费用，由市住房公积金管理中心按照略高于国家规定的事业单位费用标准编制全年预算支出总额，报市财政部门审核，并经太原住房公积金管理委员会批准后，从住房公积金增值收益中上交市财政，由市财政拨付。
经准许或通过后的事项时序
-/
def check_9910a0d76cfa_29 : Rule :=
  ⟨"市住房公积金管理中心的管理费用，由市住房公积金管理中心按照略高于国家规定的事业单位费用标准编制全年预算支出总额，报市财政部门审核，并经太原住房公积金管理委员会批准后", .positive, "，从住房公积金增值收益中上交市财政，由市财政拨付"⟩
theorem rule_9910a0d76cfa_29 (e : Evidence) :
    review check_9910a0d76cfa_29 e = .inOrder ↔ e.scope check_9910a0d76cfa_29.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_9910a0d76cfa_29.before = .yes ∧ requiredOutcome check_9910a0d76cfa_29 e = .yes ∧
      e.secondRecorded check_9910a0d76cfa_29.next = .yes ∧ ∃ i j, e.position check_9910a0d76cfa_29.before = some i ∧
        e.position check_9910a0d76cfa_29.next = some j ∧ i < j :=
  order_iff check_9910a0d76cfa_29 e
example : tests check_9910a0d76cfa_29 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第二十条（节选）　生态环境承载力评价报告经市政府常务会审议后，报市人大常委会批准，作为制定经济社会发展规划及绿色转型的依据。
前一环节结束后的事项时序
-/
def check_85861e3d6f3a_20 : Rule :=
  ⟨"生态环境承载力评价报告经市政府常务会审议后", .done, "，报市人大常委会批准，作为制定经济社会发展规划及绿色转型的依据"⟩
theorem rule_85861e3d6f3a_20 (e : Evidence) :
    review check_85861e3d6f3a_20 e = .inOrder ↔ e.scope check_85861e3d6f3a_20.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_85861e3d6f3a_20.before = .yes ∧ requiredOutcome check_85861e3d6f3a_20 e = .yes ∧
      e.secondRecorded check_85861e3d6f3a_20.next = .yes ∧ ∃ i j, e.position check_85861e3d6f3a_20.before = some i ∧
        e.position check_85861e3d6f3a_20.next = some j ∧ i < j :=
  order_iff check_85861e3d6f3a_20 e
example : tests check_85861e3d6f3a_20 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
