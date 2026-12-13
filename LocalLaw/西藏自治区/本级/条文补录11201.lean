import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第三十八条（节选）　县（区、市）人民政府拟定本行政区域区片综合地价的具体标准，逐级上报自治区人民政府批准后公布实施。
经准许或通过后的事项时序
-/
def check_b0e19c782bc7_38 : Rule :=
  ⟨"县（区、市）人民政府拟定本行政区域区片综合地价的具体标准，逐级上报自治区人民政府批准后", .positive, "公布实施"⟩
theorem rule_b0e19c782bc7_38 (e : Evidence) :
    review check_b0e19c782bc7_38 e = .inOrder ↔ e.scope check_b0e19c782bc7_38.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_b0e19c782bc7_38.before = .yes ∧ requiredOutcome check_b0e19c782bc7_38 e = .yes ∧
      e.secondRecorded check_b0e19c782bc7_38.next = .yes ∧ ∃ i j, e.position check_b0e19c782bc7_38.before = some i ∧
        e.position check_b0e19c782bc7_38.next = some j ∧ i < j :=
  order_iff check_b0e19c782bc7_38 e
example : tests check_b0e19c782bc7_38 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第十一条（节选）　设区的市（地区）人民政府（行署）根据自治区生态环境分区管控方案和生态环境准入清单，从严制定本行政区域生态环境分区管控方案和生态环境准入清单，报自治区生态环境主管部门备案后实施。
前一环节结束后的事项时序
-/
def check_ded72bf6e466_11 : Rule :=
  ⟨"设区的市（地区）人民政府（行署）根据自治区生态环境分区管控方案和生态环境准入清单，从严制定本行政区域生态环境分区管控方案和生态环境准入清单，报自治区生态环境主管部门备案后", .done, "实施"⟩
theorem rule_ded72bf6e466_11 (e : Evidence) :
    review check_ded72bf6e466_11 e = .inOrder ↔ e.scope check_ded72bf6e466_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_ded72bf6e466_11.before = .yes ∧ requiredOutcome check_ded72bf6e466_11 e = .yes ∧
      e.secondRecorded check_ded72bf6e466_11.next = .yes ∧ ∃ i j, e.position check_ded72bf6e466_11.before = some i ∧
        e.position check_ded72bf6e466_11.next = some j ∧ i < j :=
  order_iff check_ded72bf6e466_11 e
example : tests check_ded72bf6e466_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第二十一条（节选）　向自治区人民代表大会提出的法规案，在自治区人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会依照本条例第五章规定的程序审议后，决定提请自治区人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_53969ad9ee78_21 : Rule :=
  ⟨"向自治区人民代表大会提出的法规案，在自治区人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会依照本条例第五章规定的程序审议后", .done, "，决定提请自治区人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明"⟩
theorem rule_53969ad9ee78_21 (e : Evidence) :
    review check_53969ad9ee78_21 e = .inOrder ↔ e.scope check_53969ad9ee78_21.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_53969ad9ee78_21.before = .yes ∧ requiredOutcome check_53969ad9ee78_21 e = .yes ∧
      e.secondRecorded check_53969ad9ee78_21.next = .yes ∧ ∃ i j, e.position check_53969ad9ee78_21.before = some i ∧
        e.position check_53969ad9ee78_21.next = some j ∧ i < j :=
  order_iff check_53969ad9ee78_21 e
example : tests check_53969ad9ee78_21 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第五十五条（节选）　列入自治区人民代表大会常务委员会会议议程的报请批准的设区的市的地方性法规，在常务委员会全体会议上听取提案人说明和自治区人民代表大会法制委员会的审查报告后，对法规草案进行审议。
前一环节结束后的事项时序
-/
def check_53969ad9ee78_55 : Rule :=
  ⟨"列入自治区人民代表大会常务委员会会议议程的报请批准的设区的市的地方性法规，在常务委员会全体会议上听取提案人说明和自治区人民代表大会法制委员会的审查报告后", .done, "，对法规草案进行审议"⟩
theorem rule_53969ad9ee78_55 (e : Evidence) :
    review check_53969ad9ee78_55 e = .inOrder ↔ e.scope check_53969ad9ee78_55.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_53969ad9ee78_55.before = .yes ∧ requiredOutcome check_53969ad9ee78_55 e = .yes ∧
      e.secondRecorded check_53969ad9ee78_55.next = .yes ∧ ∃ i j, e.position check_53969ad9ee78_55.before = some i ∧
        e.position check_53969ad9ee78_55.next = some j ∧ i < j :=
  order_iff check_53969ad9ee78_55 e
example : tests check_53969ad9ee78_55 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
