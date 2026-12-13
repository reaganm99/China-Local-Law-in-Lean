import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第十二条（节选）　暴雨蓝色预警信号发布后，预警范围内的市、县、镇级防汛指挥机构的办事机构负责人在本行政区域内组织开展防御工作。
前一环节结束后的事项时序
-/
def check_4936727d4114_12 : Rule :=
  ⟨"暴雨蓝色预警信号发布后", .done, "，预警范围内的市、县、镇级防汛指挥机构的办事机构负责人在本行政区域内组织开展防御工作"⟩
theorem rule_4936727d4114_12 (e : Evidence) :
    review check_4936727d4114_12 e = .inOrder ↔ e.scope check_4936727d4114_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4936727d4114_12.before = .yes ∧ requiredOutcome check_4936727d4114_12 e = .yes ∧
      e.secondRecorded check_4936727d4114_12.next = .yes ∧ ∃ i j, e.position check_4936727d4114_12.before = some i ∧
        e.position check_4936727d4114_12.next = some j ∧ i < j :=
  order_iff check_4936727d4114_12 e
example : tests check_4936727d4114_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
