import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第十八条（节选）　养犬人应当依法养犬、文明养犬，尊重社会公德，遵守社会公共秩序，不得损害他人的合法权益，不得破坏环境卫生和公共设施。
局部规范明示行为与前置范围
-/
def check_abde26052107_18 : Rule :=
  ⟨"养犬人", "本分句依上下文确定的适用主体", "依法", "养犬、文明养犬，尊重社会公德，遵守社会公共秩序", .duty⟩
theorem rule_abde26052107_18 (e : Evidence) :
    review check_abde26052107_18 e = outcome check_abde26052107_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_abde26052107_18.context = .yes ∧ e.party check_abde26052107_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abde26052107_18.action = .yes ∧ qualification check_abde26052107_18 e = .yes :=
  review_iff check_abde26052107_18 e
example : tests check_abde26052107_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
