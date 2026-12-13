import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第七条（节选）　本市室内公共场所及工作场所（含电梯轿厢）、公共交通工具内禁止吸烟。
局部禁止事项与适用对象
-/
def check_a55396d5dbd2_7 : Rule :=
  ⟨"本市室内公共场所及工作场所（含电梯轿厢）、公共交通工具内", "本分句依上下文确定的适用主体", "", "吸烟", .ban⟩
theorem rule_a55396d5dbd2_7 (e : Evidence) :
    review check_a55396d5dbd2_7 e = outcome check_a55396d5dbd2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a55396d5dbd2_7.context = .yes ∧ e.party check_a55396d5dbd2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a55396d5dbd2_7.action = .yes ∧ qualification check_a55396d5dbd2_7 e = .yes :=
  review_iff check_a55396d5dbd2_7 e
example : tests check_a55396d5dbd2_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
