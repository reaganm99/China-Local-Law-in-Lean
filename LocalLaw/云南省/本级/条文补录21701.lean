import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第二条（节选）　未成年人的生存权、发展权、受保护权、参与权等权利受法律保护，任何组织和个人不得侵犯。
局部禁止事项与适用对象
-/
def check_56303d26da9f_2 : Rule :=
  ⟨"未成年人的生存权、发展权、受保护权、参与权等权利受法律保护", "任何组织和个人", "", "侵犯", .ban⟩
theorem rule_56303d26da9f_2 (e : Evidence) :
    review check_56303d26da9f_2 e = outcome check_56303d26da9f_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_56303d26da9f_2.context = .yes ∧ e.party check_56303d26da9f_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56303d26da9f_2.action = .yes ∧ qualification check_56303d26da9f_2 e = .yes :=
  review_iff check_56303d26da9f_2 e
example : tests check_56303d26da9f_2 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
