import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第十九条（节选）　造地费的使用，由土地管理部门按照规定的用途，编制计划，报本级人民政府批准后实施。
经准许或通过后的事项时序
-/
def check_057d1334abd3_19 : Rule :=
  ⟨"造地费的使用，由土地管理部门按照规定的用途，编制计划，报本级人民政府批准后", .positive, "实施"⟩
theorem rule_057d1334abd3_19 (e : Evidence) :
    review check_057d1334abd3_19 e = .inOrder ↔ e.scope check_057d1334abd3_19.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_057d1334abd3_19.before = .yes ∧ requiredOutcome check_057d1334abd3_19 e = .yes ∧
      e.secondRecorded check_057d1334abd3_19.next = .yes ∧ ∃ i j, e.position check_057d1334abd3_19.before = some i ∧
        e.position check_057d1334abd3_19.next = some j ∧ i < j :=
  order_iff check_057d1334abd3_19 e
example : tests check_057d1334abd3_19 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
