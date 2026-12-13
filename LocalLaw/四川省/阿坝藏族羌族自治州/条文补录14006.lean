import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第二条（节选）　法律、法规对红色资源中涉及英雄烈士保护、文物保护、历史文化街区和历史建筑保护、档案管理等有规定的，从其规定。
完整前件与适用依据分支
-/
def check_2f393b72f51d_2 : Rule :=
  ⟨"法律、法规对红色资源中涉及英雄烈士保护、文物保护、历史文化街区和历史建筑保护、档案管理等有规定的", "从其规定", .referral⟩
theorem rule_2f393b72f51d_2 (e : Evidence) :
    applyRule check_2f393b72f51d_2 e = result check_2f393b72f51d_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2f393b72f51d_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2f393b72f51d_2.response = .yes :=
  triggered_iff check_2f393b72f51d_2 e
example : tests check_2f393b72f51d_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第十八条（节选）　自治州、县（市）人民政府编制历史文化名城名镇名村、风景名胜区、生态环境保护规划、长征国家文化公园建设规划、传统村落以及文化和旅游等专项规划时，涉及红色资源的，应当体现红色资源保护传承的要求。
完整前件与应办分支
-/
def check_2f393b72f51d_18 : Rule :=
  ⟨"自治州、县（市）人民政府编制历史文化名城名镇名村、风景名胜区、生态环境保护规划、长征国家文化公园建设规划、传统村落以及文化和旅游等专项规划时，涉及红色资源的", "应当体现红色资源保护传承的要求", .duty⟩
theorem rule_2f393b72f51d_18 (e : Evidence) :
    applyRule check_2f393b72f51d_18 e = result check_2f393b72f51d_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2f393b72f51d_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2f393b72f51d_18.response = .yes :=
  triggered_iff check_2f393b72f51d_18 e
example : tests check_2f393b72f51d_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
