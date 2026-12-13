import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第十六条（节选）　各级人民政府水行政主管部门应对损坏的水利工程及设施及时组织维修、加固、确保水利工程及设施完好。
局部规范明示行为与前置范围
-/
def check_f6f1d07f3e52_16 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府水行政主管部门", "", "对损坏的水利工程及设施及时组织维修、加固、确保水利工程及设施完好", .duty⟩
theorem rule_f6f1d07f3e52_16 (e : Evidence) :
    review check_f6f1d07f3e52_16 e = outcome check_f6f1d07f3e52_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6f1d07f3e52_16.context = .yes ∧ e.party check_f6f1d07f3e52_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6f1d07f3e52_16.action = .yes ∧ qualification check_f6f1d07f3e52_16 e = .yes :=
  review_iff check_f6f1d07f3e52_16 e
example : tests check_f6f1d07f3e52_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
