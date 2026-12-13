import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第二十六条（节选）　保税区内外商投资企业的固定资产由于特殊原因需要缩短折旧年限的，由企业提出申请，税务机关审核批准后实施。
经准许或通过后的事项时序
-/
def check_de36b2fe3259_26 : Rule :=
  ⟨"保税区内外商投资企业的固定资产由于特殊原因需要缩短折旧年限的，由企业提出申请，税务机关审核批准后", .positive, "实施"⟩
theorem rule_de36b2fe3259_26 (e : Evidence) :
    review check_de36b2fe3259_26 e = .inOrder ↔ e.scope check_de36b2fe3259_26.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_de36b2fe3259_26.before = .yes ∧ requiredOutcome check_de36b2fe3259_26 e = .yes ∧
      e.secondRecorded check_de36b2fe3259_26.next = .yes ∧ ∃ i j, e.position check_de36b2fe3259_26.before = some i ∧
        e.position check_de36b2fe3259_26.next = some j ∧ i < j :=
  order_iff check_de36b2fe3259_26 e
example : tests check_de36b2fe3259_26 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第二十一条（节选）　向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第五章规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_9a18f0e06cd7_21 : Rule :=
  ⟨"向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第五章规定的有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明"⟩
theorem rule_9a18f0e06cd7_21 (e : Evidence) :
    review check_9a18f0e06cd7_21 e = .inOrder ↔ e.scope check_9a18f0e06cd7_21.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_9a18f0e06cd7_21.before = .yes ∧ requiredOutcome check_9a18f0e06cd7_21 e = .yes ∧
      e.secondRecorded check_9a18f0e06cd7_21.next = .yes ∧ ∃ i j, e.position check_9a18f0e06cd7_21.before = some i ∧
        e.position check_9a18f0e06cd7_21.next = some j ∧ i < j :=
  order_iff check_9a18f0e06cd7_21 e
example : tests check_9a18f0e06cd7_21 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第三十六条（节选）　市人民代表大会会议听取和审议各项工作报告后作出相应的决议。
前一环节结束后的事项时序
-/
def check_89354d4785b3_36 : Rule :=
  ⟨"市人民代表大会会议听取和审议各项工作报告后", .done, "作出相应的决议"⟩
theorem rule_89354d4785b3_36 (e : Evidence) :
    review check_89354d4785b3_36 e = .inOrder ↔ e.scope check_89354d4785b3_36.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_89354d4785b3_36.before = .yes ∧ requiredOutcome check_89354d4785b3_36 e = .yes ∧
      e.secondRecorded check_89354d4785b3_36.next = .yes ∧ ∃ i j, e.position check_89354d4785b3_36.before = some i ∧
        e.position check_89354d4785b3_36.next = some j ∧ i < j :=
  order_iff check_89354d4785b3_36 e
example : tests check_89354d4785b3_36 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第二十七条（节选）　修剪古树名木的，建设单位应当制定保护方案，依法报请批准后，方可实施。
经准许或通过后的事项时序
-/
def check_b3096f3b2d62_27 : Rule :=
  ⟨"修剪古树名木的，建设单位应当制定保护方案，依法报请批准后", .positive, "，方可实施"⟩
theorem rule_b3096f3b2d62_27 (e : Evidence) :
    review check_b3096f3b2d62_27 e = .inOrder ↔ e.scope check_b3096f3b2d62_27.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_b3096f3b2d62_27.before = .yes ∧ requiredOutcome check_b3096f3b2d62_27 e = .yes ∧
      e.secondRecorded check_b3096f3b2d62_27.next = .yes ∧ ∃ i j, e.position check_b3096f3b2d62_27.before = some i ∧
        e.position check_b3096f3b2d62_27.next = some j ∧ i < j :=
  order_iff check_b3096f3b2d62_27 e
example : tests check_b3096f3b2d62_27 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第六条（节选）　新建、改建、扩建供水工程应当报城市供水行政主管部门批准后，按基本建设程序组织建设。
经准许或通过后的事项时序
-/
def check_d57f67a8d2c5_6 : Rule :=
  ⟨"新建、改建、扩建供水工程应当报城市供水行政主管部门批准后", .positive, "，按基本建设程序组织建设"⟩
theorem rule_d57f67a8d2c5_6 (e : Evidence) :
    review check_d57f67a8d2c5_6 e = .inOrder ↔ e.scope check_d57f67a8d2c5_6.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d57f67a8d2c5_6.before = .yes ∧ requiredOutcome check_d57f67a8d2c5_6 e = .yes ∧
      e.secondRecorded check_d57f67a8d2c5_6.next = .yes ∧ ∃ i j, e.position check_d57f67a8d2c5_6.before = some i ∧
        e.position check_d57f67a8d2c5_6.next = some j ∧ i < j :=
  order_iff check_d57f67a8d2c5_6 e
example : tests check_d57f67a8d2c5_6 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第十三条（节选）　市文物行政主管部门应当根据摩崖石刻信息数据库，制定摩崖石刻保护名录，保护名录应当包含普查登记情况、保护管理责任人等内容，报市人民政府批准后对外公布。
经准许或通过后的事项时序
-/
def check_f727615c6232_13 : Rule :=
  ⟨"市文物行政主管部门应当根据摩崖石刻信息数据库，制定摩崖石刻保护名录，保护名录应当包含普查登记情况、保护管理责任人等内容，报市人民政府批准后", .positive, "对外公布"⟩
theorem rule_f727615c6232_13 (e : Evidence) :
    review check_f727615c6232_13 e = .inOrder ↔ e.scope check_f727615c6232_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f727615c6232_13.before = .yes ∧ requiredOutcome check_f727615c6232_13 e = .yes ∧
      e.secondRecorded check_f727615c6232_13.next = .yes ∧ ∃ i j, e.position check_f727615c6232_13.before = some i ∧
        e.position check_f727615c6232_13.next = some j ∧ i < j :=
  order_iff check_f727615c6232_13 e
example : tests check_f727615c6232_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第六条（节选）　水工程规划由市、县（市）区水行政主管部门根据水流域综合规划要求负责编制，报上一级水行政主管部门审查并经同级人民政府批准后实施。
经准许或通过后的事项时序
-/
def check_2a1923a44b40_6 : Rule :=
  ⟨"水工程规划由市、县（市）区水行政主管部门根据水流域综合规划要求负责编制，报上一级水行政主管部门审查并经同级人民政府批准后", .positive, "实施"⟩
theorem rule_2a1923a44b40_6 (e : Evidence) :
    review check_2a1923a44b40_6 e = .inOrder ↔ e.scope check_2a1923a44b40_6.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_2a1923a44b40_6.before = .yes ∧ requiredOutcome check_2a1923a44b40_6 e = .yes ∧
      e.secondRecorded check_2a1923a44b40_6.next = .yes ∧ ∃ i j, e.position check_2a1923a44b40_6.before = some i ∧
        e.position check_2a1923a44b40_6.next = some j ∧ i < j :=
  order_iff check_2a1923a44b40_6 e
example : tests check_2a1923a44b40_6 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
