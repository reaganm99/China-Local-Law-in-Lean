import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第二十二条（节选）　养犬人应当遵守养犬行为规范,不得破坏环境卫生和公共设施，不得虐待和遗弃犬只，不得放任或者驱使犬只恐吓、伤害他人。
局部规范明示行为与前置范围
-/
def check_b4d157941a6c_22 : Rule :=
  ⟨"养犬人", "本分句依上下文确定的适用主体", "", "遵守养犬行为规范", .duty⟩
theorem rule_b4d157941a6c_22 (e : Evidence) :
    review check_b4d157941a6c_22 e = outcome check_b4d157941a6c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4d157941a6c_22.context = .yes ∧ e.party check_b4d157941a6c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4d157941a6c_22.action = .yes ∧ qualification check_b4d157941a6c_22 e = .yes :=
  review_iff check_b4d157941a6c_22 e
example : tests check_b4d157941a6c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
