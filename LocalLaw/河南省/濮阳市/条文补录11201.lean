import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文节选
第七条（节选）　禁限目录的具体种类、实施时间和适用区域等内容由市人民政府发展和改革会同生态环境等有关部门拟定，报市人民政府批准后向社会公布。
经准许或通过后的事项时序
-/
def check_d798d109d404_7 : Rule :=
  ⟨"禁限目录的具体种类、实施时间和适用区域等内容由市人民政府发展和改革会同生态环境等有关部门拟定，报市人民政府批准后", .positive, "向社会公布"⟩
theorem rule_d798d109d404_7 (e : Evidence) :
    review check_d798d109d404_7 e = .inOrder ↔ e.scope check_d798d109d404_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d798d109d404_7.before = .yes ∧ requiredOutcome check_d798d109d404_7 e = .yes ∧
      e.secondRecorded check_d798d109d404_7.next = .yes ∧ ∃ i j, e.position check_d798d109d404_7.before = some i ∧
        e.position check_d798d109d404_7.next = some j ∧ i < j :=
  order_iff check_d798d109d404_7 e
example : tests check_d798d109d404_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第二十一条（节选）　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章的规定审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_8197d3d17f94_21 : Rule :=
  ⟨"向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章的规定审议后", .done, "，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明"⟩
theorem rule_8197d3d17f94_21 (e : Evidence) :
    review check_8197d3d17f94_21 e = .inOrder ↔ e.scope check_8197d3d17f94_21.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8197d3d17f94_21.before = .yes ∧ requiredOutcome check_8197d3d17f94_21 e = .yes ∧
      e.secondRecorded check_8197d3d17f94_21.next = .yes ∧ ∃ i j, e.position check_8197d3d17f94_21.before = some i ∧
        e.position check_8197d3d17f94_21.next = some j ∧ i < j :=
  order_iff check_8197d3d17f94_21 e
example : tests check_8197d3d17f94_21 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
