import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第二十六条（节选）　设置永久性测量标志的部门，应当在测量标志设置完成后，将永久性测量标志的位置、布点图、点之记等相关资料移交省和市、县、自治县测绘地理信息主管部门。
前一环节结束后的事项时序
-/
def check_259d9aa9d1dc_26 : Rule :=
  ⟨"设置永久性测量标志的部门，应当在测量标志设置完成后", .done, "，将永久性测量标志的位置、布点图、点之记等相关资料移交省和市、县、自治县测绘地理信息主管部门"⟩
theorem rule_259d9aa9d1dc_26 (e : Evidence) :
    review check_259d9aa9d1dc_26 e = .inOrder ↔ e.scope check_259d9aa9d1dc_26.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_259d9aa9d1dc_26.before = .yes ∧ requiredOutcome check_259d9aa9d1dc_26 e = .yes ∧
      e.secondRecorded check_259d9aa9d1dc_26.next = .yes ∧ ∃ i j, e.position check_259d9aa9d1dc_26.before = some i ∧
        e.position check_259d9aa9d1dc_26.next = some j ∧ i < j :=
  order_iff check_259d9aa9d1dc_26 e
example : tests check_259d9aa9d1dc_26 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
