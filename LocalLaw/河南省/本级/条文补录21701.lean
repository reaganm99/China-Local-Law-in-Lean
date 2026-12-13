import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第三十条（节选）　各级人民政府和民政部门应采取有效措施加强丧事活动管理，对本行政区域内的丧事活动定期组织监督检查。
局部规范明示行为与前置范围
-/
def check_64bafba1d763_30 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府和民政部门", "", "采取有效措施加强丧事活动管理，对本行政区域内的丧事活动定期组织监督检查", .duty⟩
theorem rule_64bafba1d763_30 (e : Evidence) :
    review check_64bafba1d763_30 e = outcome check_64bafba1d763_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_64bafba1d763_30.context = .yes ∧ e.party check_64bafba1d763_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64bafba1d763_30.action = .yes ∧ qualification check_64bafba1d763_30 e = .yes :=
  review_iff check_64bafba1d763_30 e
example : tests check_64bafba1d763_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
