import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第十五条（节选）　行政审批部门、承担行政审批的行业主管部门应当严格按照行政许可事项实施规范、办事指南和审查细则办理行政许可事项,不得额外增加或者变相增加办理环节和申请材料。
局部规范明示行为与前置范围
-/
def check_cf896130120c_15 : Rule :=
  ⟨"本条适用范围与共同条件", "行政审批部门、承担行政审批的行业主管部门", "严格", "按照行政许可事项实施规范、办事指南和审查细则办理行政许可事项", .duty⟩
theorem rule_cf896130120c_15 (e : Evidence) :
    review check_cf896130120c_15 e = outcome check_cf896130120c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf896130120c_15.context = .yes ∧ e.party check_cf896130120c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf896130120c_15.action = .yes ∧ qualification check_cf896130120c_15 e = .yes :=
  review_iff check_cf896130120c_15 e
example : tests check_cf896130120c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
