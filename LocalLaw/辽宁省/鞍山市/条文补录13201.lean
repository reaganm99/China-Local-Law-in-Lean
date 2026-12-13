import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第六十九条（节选）　违反本条例规定的行为，党内法规和法律、法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_0935029951d5_69 : Rule :=
  ⟨"违反本条例规定的行为，党内法规和法律、法规另有规定的", "从其规定", .referral⟩
theorem rule_0935029951d5_69 (e : Evidence) :
    applyRule check_0935029951d5_69 e = result check_0935029951d5_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0935029951d5_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0935029951d5_69.response = .yes :=
  triggered_iff check_0935029951d5_69 e
example : tests check_0935029951d5_69 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第十二条（节选）　开采矿产资源造成矿山地质环境破坏的，由采矿权人负责治理恢复，治理恢复费用列入生产成本。
完整前件与指定办理分支
-/
def check_cab53316512f_12 : Rule :=
  ⟨"开采矿产资源造成矿山地质环境破坏的", "由采矿权人负责治理恢复，治理恢复费用列入生产成本", .assignment⟩
theorem rule_cab53316512f_12 (e : Evidence) :
    applyRule check_cab53316512f_12 e = result check_cab53316512f_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cab53316512f_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cab53316512f_12.response = .yes :=
  triggered_iff check_cab53316512f_12 e
example : tests check_cab53316512f_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
