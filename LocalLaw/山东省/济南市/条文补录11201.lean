import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第三十五条（节选）　房屋所有权转移登记后，房屋权利人应当向国土资源管理部门申请办理建设用地使用权变更登记。
前一环节结束后的事项时序
-/
def check_94a182d77e32_35 : Rule :=
  ⟨"房屋所有权转移登记后", .done, "，房屋权利人应当向国土资源管理部门申请办理建设用地使用权变更登记"⟩
theorem rule_94a182d77e32_35 (e : Evidence) :
    review check_94a182d77e32_35 e = .inOrder ↔ e.scope check_94a182d77e32_35.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_94a182d77e32_35.before = .yes ∧ requiredOutcome check_94a182d77e32_35 e = .yes ∧
      e.secondRecorded check_94a182d77e32_35.next = .yes ∧ ∃ i j, e.position check_94a182d77e32_35.before = some i ∧
        e.position check_94a182d77e32_35.next = some j ∧ i < j :=
  order_iff check_94a182d77e32_35 e
example : tests check_94a182d77e32_35 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第三十九条（节选）　房屋所有权变更登记后，房屋权利人应当向国土资源管理部门申请办理建设用地使用权变更登记。
前一环节结束后的事项时序
-/
def check_94a182d77e32_39 : Rule :=
  ⟨"房屋所有权变更登记后", .done, "，房屋权利人应当向国土资源管理部门申请办理建设用地使用权变更登记"⟩
theorem rule_94a182d77e32_39 (e : Evidence) :
    review check_94a182d77e32_39 e = .inOrder ↔ e.scope check_94a182d77e32_39.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_94a182d77e32_39.before = .yes ∧ requiredOutcome check_94a182d77e32_39 e = .yes ∧
      e.secondRecorded check_94a182d77e32_39.next = .yes ∧ ∃ i j, e.position check_94a182d77e32_39.before = some i ∧
        e.position check_94a182d77e32_39.next = some j ∧ i < j :=
  order_iff check_94a182d77e32_39 e
example : tests check_94a182d77e32_39 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第十六条（节选）　开办小型矿山企业、申请采矿的，必须填报水土保持方案报告表，经水行政主管部门批准后，方可申请办理有关采矿批准手续。
经准许或通过后的事项时序
-/
def check_6dd2040e348e_16 : Rule :=
  ⟨"开办小型矿山企业、申请采矿的，必须填报水土保持方案报告表，经水行政主管部门批准后", .positive, "，方可申请办理有关采矿批准手续"⟩
theorem rule_6dd2040e348e_16 (e : Evidence) :
    review check_6dd2040e348e_16 e = .inOrder ↔ e.scope check_6dd2040e348e_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_6dd2040e348e_16.before = .yes ∧ requiredOutcome check_6dd2040e348e_16 e = .yes ∧
      e.secondRecorded check_6dd2040e348e_16.next = .yes ∧ ∃ i j, e.position check_6dd2040e348e_16.before = some i ∧
        e.position check_6dd2040e348e_16.next = some j ∧ i < j :=
  order_iff check_6dd2040e348e_16 e
example : tests check_6dd2040e348e_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
