import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第十七条（节选）　灌区工程的管理和保护范围，由韶灌局根据相关法律法规和技术标准划定，经受益县（市、区）水行政、自然资源、生态环境等主管部门审核后，报县（市、区）人民政府批准实施。
前一环节结束后的事项时序
-/
def check_21aae30947d7_17 : Rule :=
  ⟨"灌区工程的管理和保护范围，由韶灌局根据相关法律法规和技术标准划定，经受益县（市、区）水行政、自然资源、生态环境等主管部门审核后", .done, "，报县（市、区）人民政府批准实施"⟩
theorem rule_21aae30947d7_17 (e : Evidence) :
    review check_21aae30947d7_17 e = .inOrder ↔ e.scope check_21aae30947d7_17.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_21aae30947d7_17.before = .yes ∧ requiredOutcome check_21aae30947d7_17 e = .yes ∧
      e.secondRecorded check_21aae30947d7_17.next = .yes ∧ ∃ i j, e.position check_21aae30947d7_17.before = some i ∧
        e.position check_21aae30947d7_17.next = some j ∧ i < j :=
  order_iff check_21aae30947d7_17 e
example : tests check_21aae30947d7_17 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
