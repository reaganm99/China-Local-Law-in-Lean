import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第二十三条（节选）　开发、利用农业资源应符合国家产业政策，须依据农业区域开发总体规划制订完整的计划，并提出有效的保护与治理措施。
局部规范明示行为与前置范围
-/
def check_fab2807a45f4_23 : Rule :=
  ⟨"开发、利用农业资源", "本分句依上下文确定的适用主体", "", "符合国家产业政策，须依据农业区域开发总体规划制订完整的计划，并提出有效的保护与治理措施", .duty⟩
theorem rule_fab2807a45f4_23 (e : Evidence) :
    review check_fab2807a45f4_23 e = outcome check_fab2807a45f4_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_fab2807a45f4_23.context = .yes ∧ e.party check_fab2807a45f4_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fab2807a45f4_23.action = .yes ∧ qualification check_fab2807a45f4_23 e = .yes :=
  review_iff check_fab2807a45f4_23 e
example : tests check_fab2807a45f4_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
