import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第九条（节选）　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向市人民代表大会常务委员会提出，经常务委员会会议依照本规定第四章的规定审议后，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_16dfab14d359_9 : Rule :=
  ⟨"向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向市人民代表大会常务委员会提出，经常务委员会会议依照本规定第四章的规定审议后", .done, "，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明"⟩
theorem rule_16dfab14d359_9 (e : Evidence) :
    review check_16dfab14d359_9 e = .inOrder ↔ e.scope check_16dfab14d359_9.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_16dfab14d359_9.before = .yes ∧ requiredOutcome check_16dfab14d359_9 e = .yes ∧
      e.secondRecorded check_16dfab14d359_9.next = .yes ∧ ∃ i j, e.position check_16dfab14d359_9.before = some i ∧
        e.position check_16dfab14d359_9.next = some j ∧ i < j :=
  order_iff check_16dfab14d359_9 e
example : tests check_16dfab14d359_9 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第二十四条（节选）　列入常务委员会会议议程的地方性法规案，一般应经两次常务委员会会议审议后再交付表决。
前一环节结束后的事项时序
-/
def check_16dfab14d359_24 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规案，一般应经两次常务委员会会议审议后", .done, "再交付表决"⟩
theorem rule_16dfab14d359_24 (e : Evidence) :
    review check_16dfab14d359_24 e = .inOrder ↔ e.scope check_16dfab14d359_24.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_16dfab14d359_24.before = .yes ∧ requiredOutcome check_16dfab14d359_24 e = .yes ∧
      e.secondRecorded check_16dfab14d359_24.next = .yes ∧ ∃ i j, e.position check_16dfab14d359_24.before = some i ∧
        e.position check_16dfab14d359_24.next = some j ∧ i < j :=
  order_iff check_16dfab14d359_24 e
example : tests check_16dfab14d359_24 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第十条（节选）　龙门管委会负责编制龙门石窟保护规划和龙门景区规划，经相关行政部门审核并报批准后组织实施。
经准许或通过后的事项时序
-/
def check_6b80aebe99ad_10 : Rule :=
  ⟨"龙门管委会负责编制龙门石窟保护规划和龙门景区规划，经相关行政部门审核并报批准后", .positive, "组织实施"⟩
theorem rule_6b80aebe99ad_10 (e : Evidence) :
    review check_6b80aebe99ad_10 e = .inOrder ↔ e.scope check_6b80aebe99ad_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_6b80aebe99ad_10.before = .yes ∧ requiredOutcome check_6b80aebe99ad_10 e = .yes ∧
      e.secondRecorded check_6b80aebe99ad_10.next = .yes ∧ ∃ i j, e.position check_6b80aebe99ad_10.before = some i ∧
        e.position check_6b80aebe99ad_10.next = some j ∧ i < j :=
  order_iff check_6b80aebe99ad_10 e
example : tests check_6b80aebe99ad_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
