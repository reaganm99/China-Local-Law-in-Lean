import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第九条（节选）　县级以上人民政府在制定涉及全局的经济社会政策、安排政府投资和确定重大建设项目时，应当把增加就业岗位作为重要因素考虑，在注重提高竞争力的同时，确立有利于扩大就业的产业政策、经济结构和发展模式。
局部规范明示行为与前置范围
-/
def check_57e3d3b5b0ff_9 : Rule :=
  ⟨"县级以上人民政府在制定涉及全局的经济社会政策、安排政府投资和确定重大建设项目时，", "本分句依上下文确定的适用主体", "", "把增加就业岗位作为重要因素考虑", .duty⟩
theorem rule_57e3d3b5b0ff_9 (e : Evidence) :
    review check_57e3d3b5b0ff_9 e = outcome check_57e3d3b5b0ff_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_57e3d3b5b0ff_9.context = .yes ∧ e.party check_57e3d3b5b0ff_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57e3d3b5b0ff_9.action = .yes ∧ qualification check_57e3d3b5b0ff_9 e = .yes :=
  review_iff check_57e3d3b5b0ff_9 e
example : tests check_57e3d3b5b0ff_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
