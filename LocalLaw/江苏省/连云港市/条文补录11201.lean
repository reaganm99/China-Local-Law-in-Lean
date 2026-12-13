import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第十六条（节选）　市人民代表大会常务委员会法制工作委员会（以下简称法制工作委员会）负责编制立法规划和拟订立法计划，经市人民代表大会法制委员会（以下简称法制委员会）讨论后，报常务委员会主任会议（以下简称主任会议）通过，印发常务委员会会议，并向社会公布。
前一环节结束后的事项时序
-/
def check_f3d48d5c2350_16 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会（以下简称法制工作委员会）负责编制立法规划和拟订立法计划，经市人民代表大会法制委员会（以下简称法制委员会）讨论后", .done, "，报常务委员会主任会议（以下简称主任会议）通过，印发常务委员会会议，并向社会公布"⟩
theorem rule_f3d48d5c2350_16 (e : Evidence) :
    review check_f3d48d5c2350_16 e = .inOrder ↔ e.scope check_f3d48d5c2350_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f3d48d5c2350_16.before = .yes ∧ requiredOutcome check_f3d48d5c2350_16 e = .yes ∧
      e.secondRecorded check_f3d48d5c2350_16.next = .yes ∧ ∃ i j, e.position check_f3d48d5c2350_16.before = some i ∧
        e.position check_f3d48d5c2350_16.next = some j ∧ i < j :=
  order_iff check_f3d48d5c2350_16 e
example : tests check_f3d48d5c2350_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
