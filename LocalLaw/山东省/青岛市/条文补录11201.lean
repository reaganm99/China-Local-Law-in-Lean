import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《青岛市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb006e3673cc
原文节选
第十五条（节选）　义务栽植树木的所有权确定后，依法发给林权证。
前一环节结束后的事项时序
-/
def check_b79f90264988_15 : Rule :=
  ⟨"义务栽植树木的所有权确定后", .done, "，依法发给林权证"⟩
theorem rule_b79f90264988_15 (e : Evidence) :
    review check_b79f90264988_15 e = .inOrder ↔ e.scope check_b79f90264988_15.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_b79f90264988_15.before = .yes ∧ requiredOutcome check_b79f90264988_15 e = .yes ∧
      e.secondRecorded check_b79f90264988_15.next = .yes ∧ ∃ i j, e.position check_b79f90264988_15.before = some i ∧
        e.position check_b79f90264988_15.next = some j ∧ i < j :=
  order_iff check_b79f90264988_15 e
example : tests check_b79f90264988_15 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第十五条（节选）　轨道交通周边建（构）筑物需要与轨道交通设施连通的，其所有权人应当与轨道交通经营单位商定连通方案，报轨道交通管理机构同意后依法办理相关手续。
经准许或通过后的事项时序
-/
def check_b80a31a8a63a_15 : Rule :=
  ⟨"轨道交通周边建（构）筑物需要与轨道交通设施连通的，其所有权人应当与轨道交通经营单位商定连通方案，报轨道交通管理机构同意后", .positive, "依法办理相关手续"⟩
theorem rule_b80a31a8a63a_15 (e : Evidence) :
    review check_b80a31a8a63a_15 e = .inOrder ↔ e.scope check_b80a31a8a63a_15.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_b80a31a8a63a_15.before = .yes ∧ requiredOutcome check_b80a31a8a63a_15 e = .yes ∧
      e.secondRecorded check_b80a31a8a63a_15.next = .yes ∧ ∃ i j, e.position check_b80a31a8a63a_15.before = some i ∧
        e.position check_b80a31a8a63a_15.next = some j ∧ i < j :=
  order_iff check_b80a31a8a63a_15 e
example : tests check_b80a31a8a63a_15 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第二十九条（节选）　财政、审计、监察等机关、部门按照职责分工，根据绩效评价结果以及预算绩效管理有关规定，提出问责建议，经批准后组织实施和监督。
经准许或通过后的事项时序
-/
def check_a4cb8e30f921_29 : Rule :=
  ⟨"财政、审计、监察等机关、部门按照职责分工，根据绩效评价结果以及预算绩效管理有关规定，提出问责建议，经批准后", .positive, "组织实施和监督"⟩
theorem rule_a4cb8e30f921_29 (e : Evidence) :
    review check_a4cb8e30f921_29 e = .inOrder ↔ e.scope check_a4cb8e30f921_29.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a4cb8e30f921_29.before = .yes ∧ requiredOutcome check_a4cb8e30f921_29 e = .yes ∧
      e.secondRecorded check_a4cb8e30f921_29.next = .yes ∧ ∃ i j, e.position check_a4cb8e30f921_29.before = some i ∧
        e.position check_a4cb8e30f921_29.next = some j ∧ i < j :=
  order_iff check_a4cb8e30f921_29 e
example : tests check_a4cb8e30f921_29 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
