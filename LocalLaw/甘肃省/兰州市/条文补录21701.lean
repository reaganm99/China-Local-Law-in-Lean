import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第四十八条（节选）　轨道交通建设和运营单位应当对违反前款规定的行为进行劝阻和制止，并及时报相关部门依法处理。
局部规范明示行为与前置范围
-/
def check_2472ad7ec116_48 : Rule :=
  ⟨"本条适用范围与共同条件", "轨道交通建设和运营单位", "", "对违反前款规定的行为进行劝阻和制止，并及时报相关部门依法处理", .duty⟩
theorem rule_2472ad7ec116_48 (e : Evidence) :
    review check_2472ad7ec116_48 e = outcome check_2472ad7ec116_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_2472ad7ec116_48.context = .yes ∧ e.party check_2472ad7ec116_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2472ad7ec116_48.action = .yes ∧ qualification check_2472ad7ec116_48 e = .yes :=
  review_iff check_2472ad7ec116_48 e
example : tests check_2472ad7ec116_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
