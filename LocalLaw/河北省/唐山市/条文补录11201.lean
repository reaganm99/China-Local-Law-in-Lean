import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第三十三条（节选）　在文物保护单位的建设控制地带内进行工程建设，其建设工程设计方案应当根据文物保护单位的级别，经相应的文物主管部门审查同意后，报城乡规划主管部门审批。
经准许或通过后的事项时序
-/
def check_67ab0d795a1d_33 : Rule :=
  ⟨"在文物保护单位的建设控制地带内进行工程建设，其建设工程设计方案应当根据文物保护单位的级别，经相应的文物主管部门审查同意后", .positive, "，报城乡规划主管部门审批"⟩
theorem rule_67ab0d795a1d_33 (e : Evidence) :
    review check_67ab0d795a1d_33 e = .inOrder ↔ e.scope check_67ab0d795a1d_33.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_67ab0d795a1d_33.before = .yes ∧ requiredOutcome check_67ab0d795a1d_33 e = .yes ∧
      e.secondRecorded check_67ab0d795a1d_33.next = .yes ∧ ∃ i j, e.position check_67ab0d795a1d_33.before = some i ∧
        e.position check_67ab0d795a1d_33.next = some j ∧ i < j :=
  order_iff check_67ab0d795a1d_33 e
example : tests check_67ab0d795a1d_33 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第三十条（节选）　市社会信用主管部门会同其他有关部门，依法编制、更新本市失信惩戒措施补充清单，经依法审定后，向社会公布。
前一环节结束后的事项时序
-/
def check_a34b40b41280_30 : Rule :=
  ⟨"市社会信用主管部门会同其他有关部门，依法编制、更新本市失信惩戒措施补充清单，经依法审定后", .done, "，向社会公布"⟩
theorem rule_a34b40b41280_30 (e : Evidence) :
    review check_a34b40b41280_30 e = .inOrder ↔ e.scope check_a34b40b41280_30.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a34b40b41280_30.before = .yes ∧ requiredOutcome check_a34b40b41280_30 e = .yes ∧
      e.secondRecorded check_a34b40b41280_30.next = .yes ∧ ∃ i j, e.position check_a34b40b41280_30.before = some i ∧
        e.position check_a34b40b41280_30.next = some j ∧ i < j :=
  order_iff check_a34b40b41280_30 e
example : tests check_a34b40b41280_30 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
