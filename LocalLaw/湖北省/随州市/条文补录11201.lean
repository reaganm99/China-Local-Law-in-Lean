import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第十三条（节选）　拟提请市人民代表大会审议的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第三章第二节规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_fa2edce6597d_13 : Rule :=
  ⟨"拟提请市人民代表大会审议的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第三章第二节规定的有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明"⟩
theorem rule_fa2edce6597d_13 (e : Evidence) :
    review check_fa2edce6597d_13 e = .inOrder ↔ e.scope check_fa2edce6597d_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_fa2edce6597d_13.before = .yes ∧ requiredOutcome check_fa2edce6597d_13 e = .yes ∧
      e.secondRecorded check_fa2edce6597d_13.next = .yes ∧ ∃ i j, e.position check_fa2edce6597d_13.before = some i ∧
        e.position check_fa2edce6597d_13.next = some j ∧ i < j :=
  order_iff check_fa2edce6597d_13 e
example : tests check_fa2edce6597d_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第十条（节选）　县级以上人民政府住房和城乡建设部门根据本级机动车停车设施专项规划，拟定公共停车设施年度建设计划，报本级人民政府批准后实施。
经准许或通过后的事项时序
-/
def check_daadd49ada24_10 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设部门根据本级机动车停车设施专项规划，拟定公共停车设施年度建设计划，报本级人民政府批准后", .positive, "实施"⟩
theorem rule_daadd49ada24_10 (e : Evidence) :
    review check_daadd49ada24_10 e = .inOrder ↔ e.scope check_daadd49ada24_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_daadd49ada24_10.before = .yes ∧ requiredOutcome check_daadd49ada24_10 e = .yes ∧
      e.secondRecorded check_daadd49ada24_10.next = .yes ∧ ∃ i j, e.position check_daadd49ada24_10.before = some i ∧
        e.position check_daadd49ada24_10.next = some j ∧ i < j :=
  order_iff check_daadd49ada24_10 e
example : tests check_daadd49ada24_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
