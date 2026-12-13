import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第七条（节选）　市、区（县）教育行政主管部门应当根据有关规定，结合基础教育学校的学生和师资情况、办学条件以及基础教育的发展需要等因素，提出基础教育经费年度预算，经同级财政部门审核后列入财政预算。
前一环节结束后的事项时序
-/
def check_807c81afc841_7 : Rule :=
  ⟨"市、区（县）教育行政主管部门应当根据有关规定，结合基础教育学校的学生和师资情况、办学条件以及基础教育的发展需要等因素，提出基础教育经费年度预算，经同级财政部门审核后", .done, "列入财政预算"⟩
theorem rule_807c81afc841_7 (e : Evidence) :
    review check_807c81afc841_7 e = .inOrder ↔ e.scope check_807c81afc841_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_807c81afc841_7.before = .yes ∧ requiredOutcome check_807c81afc841_7 e = .yes ∧
      e.secondRecorded check_807c81afc841_7.next = .yes ∧ ∃ i j, e.position check_807c81afc841_7.before = some i ∧
        e.position check_807c81afc841_7.next = some j ∧ i < j :=
  order_iff check_807c81afc841_7 e
example : tests check_807c81afc841_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第二十二条（节选）　应当由市人民代表大会审议通过的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会依照本条例第三章第二节的有关程序审议后，决定提请市人民代表大会会议审议，由常务委员会向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_93fd6904b1ab_22 : Rule :=
  ⟨"应当由市人民代表大会审议通过的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会依照本条例第三章第二节的有关程序审议后", .done, "，决定提请市人民代表大会会议审议，由常务委员会向大会全体会议作说明"⟩
theorem rule_93fd6904b1ab_22 (e : Evidence) :
    review check_93fd6904b1ab_22 e = .inOrder ↔ e.scope check_93fd6904b1ab_22.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_93fd6904b1ab_22.before = .yes ∧ requiredOutcome check_93fd6904b1ab_22 e = .yes ∧
      e.secondRecorded check_93fd6904b1ab_22.next = .yes ∧ ∃ i j, e.position check_93fd6904b1ab_22.before = some i ∧
        e.position check_93fd6904b1ab_22.next = some j ∧ i < j :=
  order_iff check_93fd6904b1ab_22 e
example : tests check_93fd6904b1ab_22 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
