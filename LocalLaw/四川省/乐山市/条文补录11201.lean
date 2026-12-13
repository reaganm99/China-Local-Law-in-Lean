import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第五十三条（节选）　省人民代表大会常务委员会审查认为报请批准的地方性法规需要修改的，由市人民代表大会法制委员会按照要求提出修改意见，经常务委员会主任会议提请常务委员会会议依照本条例第五章规定审议决定后，报省人民代表大会常务委员会。
前一环节结束后的事项时序
-/
def check_30daabc5cd8f_53 : Rule :=
  ⟨"省人民代表大会常务委员会审查认为报请批准的地方性法规需要修改的，由市人民代表大会法制委员会按照要求提出修改意见，经常务委员会主任会议提请常务委员会会议依照本条例第五章规定审议决定后", .done, "，报省人民代表大会常务委员会"⟩
theorem rule_30daabc5cd8f_53 (e : Evidence) :
    review check_30daabc5cd8f_53 e = .inOrder ↔ e.scope check_30daabc5cd8f_53.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_30daabc5cd8f_53.before = .yes ∧ requiredOutcome check_30daabc5cd8f_53 e = .yes ∧
      e.secondRecorded check_30daabc5cd8f_53.next = .yes ∧ ∃ i j, e.position check_30daabc5cd8f_53.before = some i ∧
        e.position check_30daabc5cd8f_53.next = some j ∧ i < j :=
  order_iff check_30daabc5cd8f_53 e
set_option maxRecDepth 4096 in
example : tests check_30daabc5cd8f_53 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
