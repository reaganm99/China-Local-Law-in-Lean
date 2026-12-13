import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第十九条（节选）　未经人民警察许可，任何人不得逾越。
局部禁止事项与适用对象
-/
def check_eb353d980f9d_19 : Rule :=
  ⟨"未经人民警察许可，任何人", "本分句依上下文确定的适用主体", "", "逾越", .ban⟩
theorem rule_eb353d980f9d_19 (e : Evidence) :
    review check_eb353d980f9d_19 e = outcome check_eb353d980f9d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb353d980f9d_19.context = .yes ∧ e.party check_eb353d980f9d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb353d980f9d_19.action = .yes ∧ qualification check_eb353d980f9d_19 e = .yes :=
  review_iff check_eb353d980f9d_19 e
example : tests check_eb353d980f9d_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
