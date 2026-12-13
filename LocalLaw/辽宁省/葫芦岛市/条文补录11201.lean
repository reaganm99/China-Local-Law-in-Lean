import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第六十三条（节选）　省人民代表大会常务委员会批准地方性法规并附修改意见的，市人民代表大会常务委员会按照所附修改意见修改后公布地方性法规。
前一环节结束后的事项时序
-/
def check_5d22049e413e_63 : Rule :=
  ⟨"省人民代表大会常务委员会批准地方性法规并附修改意见的，市人民代表大会常务委员会按照所附修改意见修改后", .done, "公布地方性法规"⟩
theorem rule_5d22049e413e_63 (e : Evidence) :
    review check_5d22049e413e_63 e = .inOrder ↔ e.scope check_5d22049e413e_63.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_5d22049e413e_63.before = .yes ∧ requiredOutcome check_5d22049e413e_63 e = .yes ∧
      e.secondRecorded check_5d22049e413e_63.next = .yes ∧ ∃ i j, e.position check_5d22049e413e_63.before = some i ∧
        e.position check_5d22049e413e_63.next = some j ∧ i < j :=
  order_iff check_5d22049e413e_63 e
example : tests check_5d22049e413e_63 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
