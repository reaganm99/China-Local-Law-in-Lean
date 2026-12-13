import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第五十三条（节选）　省人民代表大会常务委员会附修改意见批准的法规，由市人民代表大会常务委员会法制工作机构按照省人民代表大会常务委员会所附修改意见进行修改后，由市人民代表大会常务委员会按照本条例第五十二条的规定予以公布。
前一环节结束后的事项时序
-/
def check_b2672f70f034_53 : Rule :=
  ⟨"省人民代表大会常务委员会附修改意见批准的法规，由市人民代表大会常务委员会法制工作机构按照省人民代表大会常务委员会所附修改意见进行修改后", .done, "，由市人民代表大会常务委员会按照本条例第五十二条的规定予以公布"⟩
theorem rule_b2672f70f034_53 (e : Evidence) :
    review check_b2672f70f034_53 e = .inOrder ↔ e.scope check_b2672f70f034_53.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_b2672f70f034_53.before = .yes ∧ requiredOutcome check_b2672f70f034_53 e = .yes ∧
      e.secondRecorded check_b2672f70f034_53.next = .yes ∧ ∃ i j, e.position check_b2672f70f034_53.before = some i ∧
        e.position check_b2672f70f034_53.next = some j ∧ i < j :=
  order_iff check_b2672f70f034_53 e
example : tests check_b2672f70f034_53 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
