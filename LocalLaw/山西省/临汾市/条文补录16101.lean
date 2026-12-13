import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第四十五条（节选）　违反本条例规定，电动自行车驾驶人当场拒绝接受罚款处罚的，公安机关交通管理部门可以依法扣留车辆，当场出具凭证，并告知当事人在规定期限内接受处理。
分句明示条件·完整前件与可选分支
-/
def check_b2dfcd624314_45 : Rule :=
  ⟨"违反本条例规定，电动自行车驾驶人当场拒绝接受罚款处罚的", "公安机关交通管理部门可以依法扣留车辆，当场出具凭证，并告知当事人在规定期限内接受处理", .option⟩
theorem rule_b2dfcd624314_45 (e : Evidence) :
    applyRule check_b2dfcd624314_45 e = result check_b2dfcd624314_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b2dfcd624314_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b2dfcd624314_45.response = .yes :=
  triggered_iff check_b2dfcd624314_45 e
example : tests check_b2dfcd624314_45 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《临汾市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d0f1b703e
原文节选
第十一条（节选）　任何单位和个人发现有违反本规定行为的，有权进行劝阻，或者向公安机关、安全生产监督管理等部门举报。
分句明示条件·完整前件与行权分支
-/
def check_3aa56ace5c8f_11 : Rule :=
  ⟨"任何单位和个人发现有违反本规定行为的", "有权进行劝阻，或者向公安机关、安全生产监督管理等部门举报", .right⟩
theorem rule_3aa56ace5c8f_11 (e : Evidence) :
    applyRule check_3aa56ace5c8f_11 e = result check_3aa56ace5c8f_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3aa56ace5c8f_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3aa56ace5c8f_11.response = .yes :=
  triggered_iff check_3aa56ace5c8f_11 e
example : tests check_3aa56ace5c8f_11 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
