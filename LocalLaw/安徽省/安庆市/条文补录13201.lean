import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第四十二条（节选）　公用企事业单位、中介服务机构以及行业协会、商会违反本条例规定损害营商环境的，依照有关法律、法规规定承担相应责任。
完整前件与适用依据分支
-/
def check_7cdc6358b6c6_42 : Rule :=
  ⟨"公用企事业单位、中介服务机构以及行业协会、商会违反本条例规定损害营商环境的", "依照有关法律、法规规定承担相应责任", .referral⟩
theorem rule_7cdc6358b6c6_42 (e : Evidence) :
    applyRule check_7cdc6358b6c6_42 e = result check_7cdc6358b6c6_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cdc6358b6c6_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cdc6358b6c6_42.response = .yes :=
  triggered_iff check_7cdc6358b6c6_42 e
example : tests check_7cdc6358b6c6_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第二十六条（节选）　传统村落资源受到严重破坏，导致历史、文化等价值丧失，不再具备传统村落条件的，按有关规定从保护名录中退出。
完整前件与适用依据分支
-/
def check_1e79e6de61e2_26 : Rule :=
  ⟨"传统村落资源受到严重破坏，导致历史、文化等价值丧失，不再具备传统村落条件的", "按有关规定从保护名录中退出", .referral⟩
theorem rule_1e79e6de61e2_26 (e : Evidence) :
    applyRule check_1e79e6de61e2_26 e = result check_1e79e6de61e2_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e79e6de61e2_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e79e6de61e2_26.response = .yes :=
  triggered_iff check_1e79e6de61e2_26 e
example : tests check_1e79e6de61e2_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第二十八条（节选）　传统村落保护范围内涉及文物、历史建筑、非物质文化遗产和历史文化名村保护的，依照相关法律法规执行。
完整前件与适用依据分支
-/
def check_1e79e6de61e2_28 : Rule :=
  ⟨"传统村落保护范围内涉及文物、历史建筑、非物质文化遗产和历史文化名村保护的", "依照相关法律法规执行", .referral⟩
theorem rule_1e79e6de61e2_28 (e : Evidence) :
    applyRule check_1e79e6de61e2_28 e = result check_1e79e6de61e2_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e79e6de61e2_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e79e6de61e2_28.response = .yes :=
  triggered_iff check_1e79e6de61e2_28 e
example : tests check_1e79e6de61e2_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
