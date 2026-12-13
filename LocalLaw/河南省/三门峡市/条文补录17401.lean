import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第三十九条（节选）　环境卫生行政主管部门对违反本条例规定的行为实施处罚时，可以依法扣押当事人从事违法活动的运输工具、经营工具和物品，并进行调查处理。
条件或办理时点对应的完整前件与可选分支
-/
def check_82213b7c4ea9_39 : Rule :=
  ⟨"环境卫生行政主管部门对违反本条例规定的行为实施处罚时", "可以依法扣押当事人从事违法活动的运输工具、经营工具和物品，并进行调查处理", .option⟩
theorem rule_82213b7c4ea9_39 (e : Evidence) :
    applyRule check_82213b7c4ea9_39 e = result check_82213b7c4ea9_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_82213b7c4ea9_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_82213b7c4ea9_39.response = .yes :=
  triggered_iff check_82213b7c4ea9_39 e
example : tests check_82213b7c4ea9_39 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
