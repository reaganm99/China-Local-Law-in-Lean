import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第二十七条（节选）　农村公路日常养护财政资金标准，由市人民政府交通运输、发展改革、财政等部门会同县级人民政府按照国家、省的有关规定共同研究拟定，报市人民政府批准后实施。
经准许或通过后的事项时序
-/
def check_a64842f22181_27 : Rule :=
  ⟨"农村公路日常养护财政资金标准，由市人民政府交通运输、发展改革、财政等部门会同县级人民政府按照国家、省的有关规定共同研究拟定，报市人民政府批准后", .positive, "实施"⟩
theorem rule_a64842f22181_27 (e : Evidence) :
    review check_a64842f22181_27 e = .inOrder ↔ e.scope check_a64842f22181_27.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a64842f22181_27.before = .yes ∧ requiredOutcome check_a64842f22181_27 e = .yes ∧
      e.secondRecorded check_a64842f22181_27.next = .yes ∧ ∃ i j, e.position check_a64842f22181_27.before = some i ∧
        e.position check_a64842f22181_27.next = some j ∧ i < j :=
  order_iff check_a64842f22181_27 e
example : tests check_a64842f22181_27 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第十七条（节选）　向市人民代表大会提出的法规案，在大会闭会期间，可以先向常务委员会提出，经常务委员会会议审议后，决定提请大会审议，由常务委员会或者提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_01f462d4213f_17 : Rule :=
  ⟨"向市人民代表大会提出的法规案，在大会闭会期间，可以先向常务委员会提出，经常务委员会会议审议后", .done, "，决定提请大会审议，由常务委员会或者提案人向大会全体会议作说明"⟩
theorem rule_01f462d4213f_17 (e : Evidence) :
    review check_01f462d4213f_17 e = .inOrder ↔ e.scope check_01f462d4213f_17.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_01f462d4213f_17.before = .yes ∧ requiredOutcome check_01f462d4213f_17 e = .yes ∧
      e.secondRecorded check_01f462d4213f_17.next = .yes ∧ ∃ i j, e.position check_01f462d4213f_17.before = some i ∧
        e.position check_01f462d4213f_17.next = some j ∧ i < j :=
  order_iff check_01f462d4213f_17 e
example : tests check_01f462d4213f_17 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第四条（节选）　本市户籍的残疾人申办《中华人民共和国残疾人证》（以下简称残疾人证），按照规定程序进行残疾评定符合残疾标准的，由县级残疾人联合会审核后免费发放。
前一环节结束后的事项时序
-/
def check_064d3b7bbd89_4 : Rule :=
  ⟨"本市户籍的残疾人申办《中华人民共和国残疾人证》（以下简称残疾人证），按照规定程序进行残疾评定符合残疾标准的，由县级残疾人联合会审核后", .done, "免费发放"⟩
theorem rule_064d3b7bbd89_4 (e : Evidence) :
    review check_064d3b7bbd89_4 e = .inOrder ↔ e.scope check_064d3b7bbd89_4.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_064d3b7bbd89_4.before = .yes ∧ requiredOutcome check_064d3b7bbd89_4 e = .yes ∧
      e.secondRecorded check_064d3b7bbd89_4.next = .yes ∧ ∃ i j, e.position check_064d3b7bbd89_4.before = some i ∧
        e.position check_064d3b7bbd89_4.next = some j ∧ i < j :=
  order_iff check_064d3b7bbd89_4 e
example : tests check_064d3b7bbd89_4 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
