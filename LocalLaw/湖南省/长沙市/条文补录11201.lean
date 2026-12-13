import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第五十四条（节选）　个体工商户、自由职业者等缴存、提取和使用住房公积金的具体办法，由管委会另行制定，报市人民政府批准后执行。
经准许或通过后的事项时序
-/
def check_1d3b17c1168b_54 : Rule :=
  ⟨"个体工商户、自由职业者等缴存、提取和使用住房公积金的具体办法，由管委会另行制定，报市人民政府批准后", .positive, "执行"⟩
theorem rule_1d3b17c1168b_54 (e : Evidence) :
    review check_1d3b17c1168b_54 e = .inOrder ↔ e.scope check_1d3b17c1168b_54.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1d3b17c1168b_54.before = .yes ∧ requiredOutcome check_1d3b17c1168b_54 e = .yes ∧
      e.secondRecorded check_1d3b17c1168b_54.next = .yes ∧ ∃ i j, e.position check_1d3b17c1168b_54.before = some i ∧
        e.position check_1d3b17c1168b_54.next = some j ∧ i < j :=
  order_iff check_1d3b17c1168b_54 e
example : tests check_1d3b17c1168b_54 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第十六条（节选）　大型户外广告的设置，必须征得市、县（市）市容环境卫生行政管理部门同意后，按照有关规定办理审批手续。
经准许或通过后的事项时序
-/
def check_010ccf4d1ae8_16 : Rule :=
  ⟨"大型户外广告的设置，必须征得市、县（市）市容环境卫生行政管理部门同意后", .positive, "，按照有关规定办理审批手续"⟩
theorem rule_010ccf4d1ae8_16 (e : Evidence) :
    review check_010ccf4d1ae8_16 e = .inOrder ↔ e.scope check_010ccf4d1ae8_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_010ccf4d1ae8_16.before = .yes ∧ requiredOutcome check_010ccf4d1ae8_16 e = .yes ∧
      e.secondRecorded check_010ccf4d1ae8_16.next = .yes ∧ ∃ i j, e.position check_010ccf4d1ae8_16.before = some i ∧
        e.position check_010ccf4d1ae8_16.next = some j ∧ i < j :=
  order_iff check_010ccf4d1ae8_16 e
example : tests check_010ccf4d1ae8_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
