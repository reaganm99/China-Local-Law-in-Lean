import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第二十四条（节选）　向市人民代表大会提出地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_72594047bd5b_24 : Rule :=
  ⟨"向市人民代表大会提出地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章规定的有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明"⟩
theorem rule_72594047bd5b_24 (e : Evidence) :
    review check_72594047bd5b_24 e = .inOrder ↔ e.scope check_72594047bd5b_24.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_72594047bd5b_24.before = .yes ∧ requiredOutcome check_72594047bd5b_24 e = .yes ∧
      e.secondRecorded check_72594047bd5b_24.next = .yes ∧ ∃ i j, e.position check_72594047bd5b_24.before = some i ∧
        e.position check_72594047bd5b_24.next = some j ∧ i < j :=
  order_iff check_72594047bd5b_24 e
example : tests check_72594047bd5b_24 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第十四条（节选）　县（市、区）人民政府文物主管部门根据调查、申请和推荐情况，在征求相关部门、所有权人以及其他利害关系人和社会公众的意见并报县（市、区）人民政府同意后，提出本行政区域内的历史文化遗址保护建议名录，报市人民政府文物主管部门。
经准许或通过后的事项时序
-/
def check_c2bddb678f07_14 : Rule :=
  ⟨"县（市、区）人民政府文物主管部门根据调查、申请和推荐情况，在征求相关部门、所有权人以及其他利害关系人和社会公众的意见并报县（市、区）人民政府同意后", .positive, "，提出本行政区域内的历史文化遗址保护建议名录，报市人民政府文物主管部门"⟩
theorem rule_c2bddb678f07_14 (e : Evidence) :
    review check_c2bddb678f07_14 e = .inOrder ↔ e.scope check_c2bddb678f07_14.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c2bddb678f07_14.before = .yes ∧ requiredOutcome check_c2bddb678f07_14 e = .yes ∧
      e.secondRecorded check_c2bddb678f07_14.next = .yes ∧ ∃ i j, e.position check_c2bddb678f07_14.before = some i ∧
        e.position check_c2bddb678f07_14.next = some j ∧ i < j :=
  order_iff check_c2bddb678f07_14 e
example : tests check_c2bddb678f07_14 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第三十九条（节选）　非政府投资建设的城市景观照明设施，验收合格后可纳入城市照明体系，实行统一运行管理。
经准许或通过后的事项时序
-/
def check_76429ab315e3_39 : Rule :=
  ⟨"非政府投资建设的城市景观照明设施，验收合格后", .positive, "可纳入城市照明体系，实行统一运行管理"⟩
theorem rule_76429ab315e3_39 (e : Evidence) :
    review check_76429ab315e3_39 e = .inOrder ↔ e.scope check_76429ab315e3_39.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_76429ab315e3_39.before = .yes ∧ requiredOutcome check_76429ab315e3_39 e = .yes ∧
      e.secondRecorded check_76429ab315e3_39.next = .yes ∧ ∃ i j, e.position check_76429ab315e3_39.before = some i ∧
        e.position check_76429ab315e3_39.next = some j ∧ i < j :=
  order_iff check_76429ab315e3_39 e
example : tests check_76429ab315e3_39 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
