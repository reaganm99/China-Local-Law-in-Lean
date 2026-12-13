import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第二十五条（节选）　在台儿庄古城内接入电力、通信、广播电视、供水、排水等设施的，应当经台儿庄古城保护管理机构以及有关部门同意后，按照要求组织施工。
经准许或通过后的事项时序
-/
def check_8da92f8a6530_25 : Rule :=
  ⟨"在台儿庄古城内接入电力、通信、广播电视、供水、排水等设施的，应当经台儿庄古城保护管理机构以及有关部门同意后", .positive, "，按照要求组织施工"⟩
theorem rule_8da92f8a6530_25 (e : Evidence) :
    review check_8da92f8a6530_25 e = .inOrder ↔ e.scope check_8da92f8a6530_25.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8da92f8a6530_25.before = .yes ∧ requiredOutcome check_8da92f8a6530_25 e = .yes ∧
      e.secondRecorded check_8da92f8a6530_25.next = .yes ∧ ∃ i j, e.position check_8da92f8a6530_25.before = some i ∧
        e.position check_8da92f8a6530_25.next = some j ∧ i < j :=
  order_iff check_8da92f8a6530_25 e
example : tests check_8da92f8a6530_25 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第四十条（节选）　房地产价格评估机构确定后，房屋征收部门与其签订房屋征收评估委托合同，并将确定的房地产价格评估机构在房屋征收范围内公布。
前一环节结束后的事项时序
-/
def check_344b89e5164a_40 : Rule :=
  ⟨"房地产价格评估机构确定后", .done, "，房屋征收部门与其签订房屋征收评估委托合同，并将确定的房地产价格评估机构在房屋征收范围内公布"⟩
theorem rule_344b89e5164a_40 (e : Evidence) :
    review check_344b89e5164a_40 e = .inOrder ↔ e.scope check_344b89e5164a_40.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_344b89e5164a_40.before = .yes ∧ requiredOutcome check_344b89e5164a_40 e = .yes ∧
      e.secondRecorded check_344b89e5164a_40.next = .yes ∧ ∃ i j, e.position check_344b89e5164a_40.before = some i ∧
        e.position check_344b89e5164a_40.next = some j ∧ i < j :=
  order_iff check_344b89e5164a_40 e
example : tests check_344b89e5164a_40 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第二十七条（节选）　国有林场为开展多种经营需要使用自己经营管理的林地进行建设时，须逐级报经省林业行政主管部门批准后，方可按国家有关规定办理用地和建设等审批手续。
经准许或通过后的事项时序
-/
def check_da28f18c756f_27 : Rule :=
  ⟨"国有林场为开展多种经营需要使用自己经营管理的林地进行建设时，须逐级报经省林业行政主管部门批准后", .positive, "，方可按国家有关规定办理用地和建设等审批手续"⟩
theorem rule_da28f18c756f_27 (e : Evidence) :
    review check_da28f18c756f_27 e = .inOrder ↔ e.scope check_da28f18c756f_27.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_da28f18c756f_27.before = .yes ∧ requiredOutcome check_da28f18c756f_27 e = .yes ∧
      e.secondRecorded check_da28f18c756f_27.next = .yes ∧ ∃ i j, e.position check_da28f18c756f_27.before = some i ∧
        e.position check_da28f18c756f_27.next = some j ∧ i < j :=
  order_iff check_da28f18c756f_27 e
example : tests check_da28f18c756f_27 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第四十九条（节选）　农用地风险管控、修复活动完成后，土壤污染责任人应当另行委托有关单位对风险管控效果、修复效果进行评估，编制效果评估报告，报所在地县（市、区）人民政府农业农村、林业部门备案。
前一环节结束后的事项时序
-/
def check_3bab600ae07f_49 : Rule :=
  ⟨"农用地风险管控、修复活动完成后", .done, "，土壤污染责任人应当另行委托有关单位对风险管控效果、修复效果进行评估，编制效果评估报告，报所在地县（市、区）人民政府农业农村、林业部门备案"⟩
theorem rule_3bab600ae07f_49 (e : Evidence) :
    review check_3bab600ae07f_49 e = .inOrder ↔ e.scope check_3bab600ae07f_49.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3bab600ae07f_49.before = .yes ∧ requiredOutcome check_3bab600ae07f_49 e = .yes ∧
      e.secondRecorded check_3bab600ae07f_49.next = .yes ∧ ∃ i j, e.position check_3bab600ae07f_49.before = some i ∧
        e.position check_3bab600ae07f_49.next = some j ∧ i < j :=
  order_iff check_3bab600ae07f_49 e
example : tests check_3bab600ae07f_49 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
