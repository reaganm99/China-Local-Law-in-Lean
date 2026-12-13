import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第二十条（节选）　拟提请市人民代表大会审议的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第三章第二节规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_8d26e9c8970b_20 : Rule :=
  ⟨"拟提请市人民代表大会审议的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第三章第二节规定的有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明"⟩
theorem rule_8d26e9c8970b_20 (e : Evidence) :
    review check_8d26e9c8970b_20 e = .inOrder ↔ e.scope check_8d26e9c8970b_20.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8d26e9c8970b_20.before = .yes ∧ requiredOutcome check_8d26e9c8970b_20 e = .yes ∧
      e.secondRecorded check_8d26e9c8970b_20.next = .yes ∧ ∃ i j, e.position check_8d26e9c8970b_20.before = some i ∧
        e.position check_8d26e9c8970b_20.next = some j ∧ i < j :=
  order_iff check_8d26e9c8970b_20 e
example : tests check_8d26e9c8970b_20 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第十八条（节选）　在革命遗址遗迹的建设控制地带内进行建设工程，其设计方案应当根据文物保护单位的级别和建设工程对文物保护单位历史风貌的影响程度，经相应文物主管部门同意后，报规划主管部门依法取得建设工程规划许可方可实施。
经准许或通过后的事项时序
-/
def check_4b8fcd4debff_18 : Rule :=
  ⟨"在革命遗址遗迹的建设控制地带内进行建设工程，其设计方案应当根据文物保护单位的级别和建设工程对文物保护单位历史风貌的影响程度，经相应文物主管部门同意后", .positive, "，报规划主管部门依法取得建设工程规划许可方可实施"⟩
theorem rule_4b8fcd4debff_18 (e : Evidence) :
    review check_4b8fcd4debff_18 e = .inOrder ↔ e.scope check_4b8fcd4debff_18.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4b8fcd4debff_18.before = .yes ∧ requiredOutcome check_4b8fcd4debff_18 e = .yes ∧
      e.secondRecorded check_4b8fcd4debff_18.next = .yes ∧ ∃ i j, e.position check_4b8fcd4debff_18.before = some i ∧
        e.position check_4b8fcd4debff_18.next = some j ∧ i < j :=
  order_iff check_4b8fcd4debff_18 e
example : tests check_4b8fcd4debff_18 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
