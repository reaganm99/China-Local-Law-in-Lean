import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第九条（节选）　住房公积金缴存比例由管委会拟订，经市人民政府审核，报省人民政府批准，并向社会公布后执行。
前一环节结束后的事项时序
-/
def check_3bb4f3e4859a_9 : Rule :=
  ⟨"住房公积金缴存比例由管委会拟订，经市人民政府审核，报省人民政府批准，并向社会公布后", .done, "执行"⟩
theorem rule_3bb4f3e4859a_9 (e : Evidence) :
    review check_3bb4f3e4859a_9 e = .inOrder ↔ e.scope check_3bb4f3e4859a_9.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3bb4f3e4859a_9.before = .yes ∧ requiredOutcome check_3bb4f3e4859a_9 e = .yes ∧
      e.secondRecorded check_3bb4f3e4859a_9.next = .yes ∧ ∃ i j, e.position check_3bb4f3e4859a_9.before = some i ∧
        e.position check_3bb4f3e4859a_9.next = some j ∧ i < j :=
  order_iff check_3bb4f3e4859a_9 e
example : tests check_3bb4f3e4859a_9 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第二十二条（节选）　住房公积金贷款的最高额度、最长期限以及便民的贷款办法，由管理中心拟订，经管委会批准并向社会公布后执行。
前一环节结束后的事项时序
-/
def check_3bb4f3e4859a_22 : Rule :=
  ⟨"住房公积金贷款的最高额度、最长期限以及便民的贷款办法，由管理中心拟订，经管委会批准并向社会公布后", .done, "执行"⟩
theorem rule_3bb4f3e4859a_22 (e : Evidence) :
    review check_3bb4f3e4859a_22 e = .inOrder ↔ e.scope check_3bb4f3e4859a_22.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3bb4f3e4859a_22.before = .yes ∧ requiredOutcome check_3bb4f3e4859a_22 e = .yes ∧
      e.secondRecorded check_3bb4f3e4859a_22.next = .yes ∧ ∃ i j, e.position check_3bb4f3e4859a_22.before = some i ∧
        e.position check_3bb4f3e4859a_22.next = some j ∧ i < j :=
  order_iff check_3bb4f3e4859a_22 e
example : tests check_3bb4f3e4859a_22 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第四十九条（节选）　管理中心可以根据本条例制定住房公积金缴存、提取、使用等实施细则，经管委会审核，报市人民政府批准并向社会公布后执行。
前一环节结束后的事项时序
-/
def check_3bb4f3e4859a_49 : Rule :=
  ⟨"管理中心可以根据本条例制定住房公积金缴存、提取、使用等实施细则，经管委会审核，报市人民政府批准并向社会公布后", .done, "执行"⟩
theorem rule_3bb4f3e4859a_49 (e : Evidence) :
    review check_3bb4f3e4859a_49 e = .inOrder ↔ e.scope check_3bb4f3e4859a_49.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3bb4f3e4859a_49.before = .yes ∧ requiredOutcome check_3bb4f3e4859a_49 e = .yes ∧
      e.secondRecorded check_3bb4f3e4859a_49.next = .yes ∧ ∃ i j, e.position check_3bb4f3e4859a_49.before = some i ∧
        e.position check_3bb4f3e4859a_49.next = some j ∧ i < j :=
  order_iff check_3bb4f3e4859a_49 e
example : tests check_3bb4f3e4859a_49 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
