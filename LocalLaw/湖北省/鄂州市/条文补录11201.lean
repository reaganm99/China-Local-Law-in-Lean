import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第二十一条（节选）　拟提请市人民代表大会审议的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第三章第二节规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_0e62c40738f6_21 : Rule :=
  ⟨"拟提请市人民代表大会审议的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第三章第二节规定的有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明"⟩
theorem rule_0e62c40738f6_21 (e : Evidence) :
    review check_0e62c40738f6_21 e = .inOrder ↔ e.scope check_0e62c40738f6_21.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_0e62c40738f6_21.before = .yes ∧ requiredOutcome check_0e62c40738f6_21 e = .yes ∧
      e.secondRecorded check_0e62c40738f6_21.next = .yes ∧ ∃ i j, e.position check_0e62c40738f6_21.before = some i ∧
        e.position check_0e62c40738f6_21.next = some j ∧ i < j :=
  order_iff check_0e62c40738f6_21 e
example : tests check_0e62c40738f6_21 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第八条（节选）　市城市管理部门应当根据国家行业标准和户外广告设置专项规划，会同有关部门编制户外广告设置技术规范，编制完成后应当向社会公开。
前一环节结束后的事项时序
-/
def check_4cf09c1a358b_8 : Rule :=
  ⟨"市城市管理部门应当根据国家行业标准和户外广告设置专项规划，会同有关部门编制户外广告设置技术规范，编制完成后", .done, "应当向社会公开"⟩
theorem rule_4cf09c1a358b_8 (e : Evidence) :
    review check_4cf09c1a358b_8 e = .inOrder ↔ e.scope check_4cf09c1a358b_8.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4cf09c1a358b_8.before = .yes ∧ requiredOutcome check_4cf09c1a358b_8 e = .yes ∧
      e.secondRecorded check_4cf09c1a358b_8.next = .yes ∧ ∃ i j, e.position check_4cf09c1a358b_8.before = some i ∧
        e.position check_4cf09c1a358b_8.next = some j ∧ i < j :=
  order_iff check_4cf09c1a358b_8 e
example : tests check_4cf09c1a358b_8 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
