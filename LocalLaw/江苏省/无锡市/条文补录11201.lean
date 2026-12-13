import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第二十一条（节选）　建筑区划内的房屋等建筑物、构筑物所有权首次登记完成后，登记机构应当将登记结果在其门户网站予以公示。
前一环节结束后的事项时序
-/
def check_adf5ac18c003_21 : Rule :=
  ⟨"建筑区划内的房屋等建筑物、构筑物所有权首次登记完成后", .done, "，登记机构应当将登记结果在其门户网站予以公示"⟩
theorem rule_adf5ac18c003_21 (e : Evidence) :
    review check_adf5ac18c003_21 e = .inOrder ↔ e.scope check_adf5ac18c003_21.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_adf5ac18c003_21.before = .yes ∧ requiredOutcome check_adf5ac18c003_21 e = .yes ∧
      e.secondRecorded check_adf5ac18c003_21.next = .yes ∧ ∃ i j, e.position check_adf5ac18c003_21.before = some i ∧
        e.position check_adf5ac18c003_21.next = some j ∧ i < j :=
  order_iff check_adf5ac18c003_21 e
example : tests check_adf5ac18c003_21 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
