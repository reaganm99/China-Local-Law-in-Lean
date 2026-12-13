import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第二条（节选）　法律、法规对传统村落保护范围内涉及文物、非物质文化遗产和历史建筑保护等有规定的，从其规定。
完整前件与适用依据分支
-/
def check_2523b0ec3d4b_2 : Rule :=
  ⟨"法律、法规对传统村落保护范围内涉及文物、非物质文化遗产和历史建筑保护等有规定的", "从其规定", .referral⟩
theorem rule_2523b0ec3d4b_2 (e : Evidence) :
    applyRule check_2523b0ec3d4b_2 e = result check_2523b0ec3d4b_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2523b0ec3d4b_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2523b0ec3d4b_2.response = .yes :=
  triggered_iff check_2523b0ec3d4b_2 e
example : tests check_2523b0ec3d4b_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第二条（节选）　国际生态旅游目的地建设涉及本州行政区域内自然保护地等管理区域的，适用有关法律、法规的规定。
完整前件与适用依据分支
-/
def check_767f05af29a5_2 : Rule :=
  ⟨"国际生态旅游目的地建设涉及本州行政区域内自然保护地等管理区域的", "适用有关法律、法规的规定", .referral⟩
theorem rule_767f05af29a5_2 (e : Evidence) :
    applyRule check_767f05af29a5_2 e = result check_767f05af29a5_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_767f05af29a5_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_767f05af29a5_2.response = .yes :=
  triggered_iff check_767f05af29a5_2 e
example : tests check_767f05af29a5_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
