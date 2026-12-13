import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第二十条（节选）　具体办法由市交通运输主管部门另行制定，报市人民政府批准后施行。
经准许或通过后的事项时序
-/
def check_80fadcb6927e_20 : Rule :=
  ⟨"具体办法由市交通运输主管部门另行制定，报市人民政府批准后", .positive, "施行"⟩
theorem rule_80fadcb6927e_20 (e : Evidence) :
    review check_80fadcb6927e_20 e = .inOrder ↔ e.scope check_80fadcb6927e_20.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_80fadcb6927e_20.before = .yes ∧ requiredOutcome check_80fadcb6927e_20 e = .yes ∧
      e.secondRecorded check_80fadcb6927e_20.next = .yes ∧ ∃ i j, e.position check_80fadcb6927e_20.before = some i ∧
        e.position check_80fadcb6927e_20.next = some j ∧ i < j :=
  order_iff check_80fadcb6927e_20 e
example : tests check_80fadcb6927e_20 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第十五条（节选）　为满足城市供水水量、管网水压，逐步提高供水水质，城市供水行政主管部门应会同规划部门编制城市供水管网改建规划，经市人民政府批准后实施。
经准许或通过后的事项时序
-/
def check_0d59ff57251f_15 : Rule :=
  ⟨"为满足城市供水水量、管网水压，逐步提高供水水质，城市供水行政主管部门应会同规划部门编制城市供水管网改建规划，经市人民政府批准后", .positive, "实施"⟩
theorem rule_0d59ff57251f_15 (e : Evidence) :
    review check_0d59ff57251f_15 e = .inOrder ↔ e.scope check_0d59ff57251f_15.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_0d59ff57251f_15.before = .yes ∧ requiredOutcome check_0d59ff57251f_15 e = .yes ∧
      e.secondRecorded check_0d59ff57251f_15.next = .yes ∧ ∃ i j, e.position check_0d59ff57251f_15.before = some i ∧
        e.position check_0d59ff57251f_15.next = some j ∧ i < j :=
  order_iff check_0d59ff57251f_15 e
example : tests check_0d59ff57251f_15 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
