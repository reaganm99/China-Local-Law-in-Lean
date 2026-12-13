import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第十九条（节选）　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本办法第五章规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_c864b564e634_19 : Rule :=
  ⟨"向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本办法第五章规定的有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明"⟩
theorem rule_c864b564e634_19 (e : Evidence) :
    review check_c864b564e634_19 e = .inOrder ↔ e.scope check_c864b564e634_19.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c864b564e634_19.before = .yes ∧ requiredOutcome check_c864b564e634_19 e = .yes ∧
      e.secondRecorded check_c864b564e634_19.next = .yes ∧ ∃ i j, e.position check_c864b564e634_19.before = some i ∧
        e.position check_c864b564e634_19.next = some j ∧ i < j :=
  order_iff check_c864b564e634_19 e
example : tests check_c864b564e634_19 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第六十五条（节选）　分组会议审议后，由法制委员会根据常务委员会组成人员的意见提出法规修改决定草案。
前一环节结束后的事项时序
-/
def check_c864b564e634_65 : Rule :=
  ⟨"分组会议审议后", .done, "，由法制委员会根据常务委员会组成人员的意见提出法规修改决定草案"⟩
theorem rule_c864b564e634_65 (e : Evidence) :
    review check_c864b564e634_65 e = .inOrder ↔ e.scope check_c864b564e634_65.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c864b564e634_65.before = .yes ∧ requiredOutcome check_c864b564e634_65 e = .yes ∧
      e.secondRecorded check_c864b564e634_65.next = .yes ∧ ∃ i j, e.position check_c864b564e634_65.before = some i ∧
        e.position check_c864b564e634_65.next = some j ∧ i < j :=
  order_iff check_c864b564e634_65 e
example : tests check_c864b564e634_65 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第四十三条（节选）　具体办法由市交通行政主管部门另行制定，报市人民政府批准后实施。
经准许或通过后的事项时序
-/
def check_78c65d315673_43 : Rule :=
  ⟨"具体办法由市交通行政主管部门另行制定，报市人民政府批准后", .positive, "实施"⟩
theorem rule_78c65d315673_43 (e : Evidence) :
    review check_78c65d315673_43 e = .inOrder ↔ e.scope check_78c65d315673_43.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_78c65d315673_43.before = .yes ∧ requiredOutcome check_78c65d315673_43 e = .yes ∧
      e.secondRecorded check_78c65d315673_43.next = .yes ∧ ∃ i j, e.position check_78c65d315673_43.before = some i ∧
        e.position check_78c65d315673_43.next = some j ∧ i < j :=
  order_iff check_78c65d315673_43 e
example : tests check_78c65d315673_43 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
