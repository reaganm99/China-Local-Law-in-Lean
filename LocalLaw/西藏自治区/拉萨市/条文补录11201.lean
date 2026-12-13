import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第三十五条（节选）　决议草案经各代表团审议后，由财政经济委员会根据各代表团的审议意见进行修改，提出表决稿，由主席团提请大会全体会议表决。
前一环节结束后的事项时序
-/
def check_ebd26707a46a_35 : Rule :=
  ⟨"决议草案经各代表团审议后", .done, "，由财政经济委员会根据各代表团的审议意见进行修改，提出表决稿，由主席团提请大会全体会议表决"⟩
theorem rule_ebd26707a46a_35 (e : Evidence) :
    review check_ebd26707a46a_35 e = .inOrder ↔ e.scope check_ebd26707a46a_35.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_ebd26707a46a_35.before = .yes ∧ requiredOutcome check_ebd26707a46a_35 e = .yes ∧
      e.secondRecorded check_ebd26707a46a_35.next = .yes ∧ ∃ i j, e.position check_ebd26707a46a_35.before = some i ∧
        e.position check_ebd26707a46a_35.next = some j ∧ i < j :=
  order_iff check_ebd26707a46a_35 e
example : tests check_ebd26707a46a_35 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第二十三条（节选）　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向市人民代表大会常务委员会提出，经市人民代表大会常务委员会会议依照本条例第六章规定的程序审议后，决定提请市人民代表大会审议，由市人民代表大会常务委员会或者提案人向市人民代表大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_44fe35306cd6_23 : Rule :=
  ⟨"向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向市人民代表大会常务委员会提出，经市人民代表大会常务委员会会议依照本条例第六章规定的程序审议后", .done, "，决定提请市人民代表大会审议，由市人民代表大会常务委员会或者提案人向市人民代表大会全体会议作说明"⟩
theorem rule_44fe35306cd6_23 (e : Evidence) :
    review check_44fe35306cd6_23 e = .inOrder ↔ e.scope check_44fe35306cd6_23.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_44fe35306cd6_23.before = .yes ∧ requiredOutcome check_44fe35306cd6_23 e = .yes ∧
      e.secondRecorded check_44fe35306cd6_23.next = .yes ∧ ∃ i j, e.position check_44fe35306cd6_23.before = some i ∧
        e.position check_44fe35306cd6_23.next = some j ∧ i < j :=
  order_iff check_44fe35306cd6_23 e
example : tests check_44fe35306cd6_23 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第二十条（节选）　古村落内历史建筑、房屋产权不明的，由县（区）人民政府确定产权并报市人民政府批准后，由县（区）文化、文物行政主管部门向市文化、文物行政主管部门登记备案。
经准许或通过后的事项时序
-/
def check_726544264685_20 : Rule :=
  ⟨"古村落内历史建筑、房屋产权不明的，由县（区）人民政府确定产权并报市人民政府批准后", .positive, "，由县（区）文化、文物行政主管部门向市文化、文物行政主管部门登记备案"⟩
theorem rule_726544264685_20 (e : Evidence) :
    review check_726544264685_20 e = .inOrder ↔ e.scope check_726544264685_20.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_726544264685_20.before = .yes ∧ requiredOutcome check_726544264685_20 e = .yes ∧
      e.secondRecorded check_726544264685_20.next = .yes ∧ ∃ i j, e.position check_726544264685_20.before = some i ∧
        e.position check_726544264685_20.next = some j ∧ i < j :=
  order_iff check_726544264685_20 e
example : tests check_726544264685_20 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《拉萨市拉鲁湿地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498
原文节选
第十二条（节选）　外国人进入保护区的，应当经自治区人民政府自然保护区主管部门审核后，报经国务院有关自然保护区主管部门批准。
前一环节结束后的事项时序
-/
def check_49b6eea29375_12 : Rule :=
  ⟨"外国人进入保护区的，应当经自治区人民政府自然保护区主管部门审核后", .done, "，报经国务院有关自然保护区主管部门批准"⟩
theorem rule_49b6eea29375_12 (e : Evidence) :
    review check_49b6eea29375_12 e = .inOrder ↔ e.scope check_49b6eea29375_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_49b6eea29375_12.before = .yes ∧ requiredOutcome check_49b6eea29375_12 e = .yes ∧
      e.secondRecorded check_49b6eea29375_12.next = .yes ∧ ∃ i j, e.position check_49b6eea29375_12.before = some i ∧
        e.position check_49b6eea29375_12.next = some j ∧ i < j :=
  order_iff check_49b6eea29375_12 e
example : tests check_49b6eea29375_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
