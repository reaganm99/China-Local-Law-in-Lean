import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第五十三条（节选）　市人民代表大会选举办法由主席团提出，经全体代表审议后，提请市人民代表大会全体会议表决。
前一环节结束后的事项时序
-/
def check_ba56b5dabdff_53 : Rule :=
  ⟨"市人民代表大会选举办法由主席团提出，经全体代表审议后", .done, "，提请市人民代表大会全体会议表决"⟩
theorem rule_ba56b5dabdff_53 (e : Evidence) :
    review check_ba56b5dabdff_53 e = .inOrder ↔ e.scope check_ba56b5dabdff_53.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_ba56b5dabdff_53.before = .yes ∧ requiredOutcome check_ba56b5dabdff_53 e = .yes ∧
      e.secondRecorded check_ba56b5dabdff_53.next = .yes ∧ ∃ i j, e.position check_ba56b5dabdff_53.before = some i ∧
        e.position check_ba56b5dabdff_53.next = some j ∧ i < j :=
  order_iff check_ba56b5dabdff_53 e
example : tests check_ba56b5dabdff_53 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第十二条（节选）　向代表大会提出的法规案，在代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照法定程序审议后，决定提请代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_3808b0159140_12 : Rule :=
  ⟨"向代表大会提出的法规案，在代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照法定程序审议后", .done, "，决定提请代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明"⟩
theorem rule_3808b0159140_12 (e : Evidence) :
    review check_3808b0159140_12 e = .inOrder ↔ e.scope check_3808b0159140_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3808b0159140_12.before = .yes ∧ requiredOutcome check_3808b0159140_12 e = .yes ∧
      e.secondRecorded check_3808b0159140_12.next = .yes ∧ ∃ i j, e.position check_3808b0159140_12.before = some i ∧
        e.position check_3808b0159140_12.next = some j ∧ i < j :=
  order_iff check_3808b0159140_12 e
example : tests check_3808b0159140_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第十六条（节选）　取水许可申请经水行政主管部门批准后，取水人方可组织具有相应资质的施工单位进行施工。
经准许或通过后的事项时序
-/
def check_16ca5008cc00_16 : Rule :=
  ⟨"取水许可申请经水行政主管部门批准后", .positive, "，取水人方可组织具有相应资质的施工单位进行施工"⟩
theorem rule_16ca5008cc00_16 (e : Evidence) :
    review check_16ca5008cc00_16 e = .inOrder ↔ e.scope check_16ca5008cc00_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_16ca5008cc00_16.before = .yes ∧ requiredOutcome check_16ca5008cc00_16 e = .yes ∧
      e.secondRecorded check_16ca5008cc00_16.next = .yes ∧ ∃ i j, e.position check_16ca5008cc00_16.before = some i ∧
        e.position check_16ca5008cc00_16.next = some j ∧ i < j :=
  order_iff check_16ca5008cc00_16 e
example : tests check_16ca5008cc00_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第十一条（节选）　高新区内高新技术企业的认定，须向高新区管委会提出申请，经高新区管委会审核后，按规定报科技行政管理部门批准。
前一环节结束后的事项时序
-/
def check_4604e8b75234_11 : Rule :=
  ⟨"高新区内高新技术企业的认定，须向高新区管委会提出申请，经高新区管委会审核后", .done, "，按规定报科技行政管理部门批准"⟩
theorem rule_4604e8b75234_11 (e : Evidence) :
    review check_4604e8b75234_11 e = .inOrder ↔ e.scope check_4604e8b75234_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4604e8b75234_11.before = .yes ∧ requiredOutcome check_4604e8b75234_11 e = .yes ∧
      e.secondRecorded check_4604e8b75234_11.next = .yes ∧ ∃ i j, e.position check_4604e8b75234_11.before = some i ∧
        e.position check_4604e8b75234_11.next = some j ∧ i < j :=
  order_iff check_4604e8b75234_11 e
example : tests check_4604e8b75234_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
