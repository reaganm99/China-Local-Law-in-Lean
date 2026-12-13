import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第四十一条（节选）　省人民代表大会常务委员会附修改意见批准的法规，由市人民代表大会常务委员会法制工作机构按照省人民代表大会常务委员会所附修改意见进行修改后，由市人民代表大会常务委员会按照本条例第四十条的规定予以公布。
前一环节结束后的事项时序
-/
def check_f5c889cb55a4_41 : Rule :=
  ⟨"省人民代表大会常务委员会附修改意见批准的法规，由市人民代表大会常务委员会法制工作机构按照省人民代表大会常务委员会所附修改意见进行修改后", .done, "，由市人民代表大会常务委员会按照本条例第四十条的规定予以公布"⟩
theorem rule_f5c889cb55a4_41 (e : Evidence) :
    review check_f5c889cb55a4_41 e = .inOrder ↔ e.scope check_f5c889cb55a4_41.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f5c889cb55a4_41.before = .yes ∧ requiredOutcome check_f5c889cb55a4_41 e = .yes ∧
      e.secondRecorded check_f5c889cb55a4_41.next = .yes ∧ ∃ i j, e.position check_f5c889cb55a4_41.before = some i ∧
        e.position check_f5c889cb55a4_41.next = some j ∧ i < j :=
  order_iff check_f5c889cb55a4_41 e
example : tests check_f5c889cb55a4_41 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
