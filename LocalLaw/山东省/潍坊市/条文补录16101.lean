import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第二十八条（节选）　确因保护需要无法按照消防技术标准和规范设置的，由市、县（市、区）人民政府消防救援机构会同同级保护主管部门制订防火安全保障方案。
分句明示条件·完整前件与指定办理分支
-/
def check_25ca18dd5896_28 : Rule :=
  ⟨"确因保护需要无法按照消防技术标准和规范设置的", "由市、县（市、区）人民政府消防救援机构会同同级保护主管部门制订防火安全保障方案", .assignment⟩
theorem rule_25ca18dd5896_28 (e : Evidence) :
    applyRule check_25ca18dd5896_28 e = result check_25ca18dd5896_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25ca18dd5896_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25ca18dd5896_28.response = .yes :=
  triggered_iff check_25ca18dd5896_28 e
example : tests check_25ca18dd5896_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第五十五条（节选）　未造成人身伤亡并且财产损失较小的道路交通事故当事人无正当理由不配合公安机关交通管理部门调查、处理的，公安机关交通管理部门可以根据收集到的证据，在法定期限内制作交通事故认定书或者事故证明，送达当事人。
分句明示条件·完整前件与可选分支
-/
def check_3b38080ff161_55 : Rule :=
  ⟨"未造成人身伤亡并且财产损失较小的道路交通事故当事人无正当理由不配合公安机关交通管理部门调查、处理的", "公安机关交通管理部门可以根据收集到的证据，在法定期限内制作交通事故认定书或者事故证明，送达当事人", .option⟩
theorem rule_3b38080ff161_55 (e : Evidence) :
    applyRule check_3b38080ff161_55 e = result check_3b38080ff161_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3b38080ff161_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3b38080ff161_55.response = .yes :=
  triggered_iff check_3b38080ff161_55 e
example : tests check_3b38080ff161_55 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
