import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第十九条（节选）　市、县（市、区）人民政府应当将扬尘污染应急措施纳入重污染天气应急预案，在达到应急预案规定的条件时，及时启动应急预案，根据应急需要可以采取责令有关企业停产或者限产、停止工地土石方作业和建（构）筑物拆除施工等防止扬尘污染的应急措施。
按条内指引核对完整前件与可选分支
-/
def check_0fa6217eeb6c_19 : Rule :=
  ⟨"市、县（市、区）人民政府应当将扬尘污染应急措施纳入重污染天气应急预案，在达到应急预案规定的条件时", "及时启动应急预案，根据应急需要可以采取责令有关企业停产或者限产、停止工地土石方作业和建（构）筑物拆除施工等防止扬尘污染的应急措施", .option⟩
theorem rule_0fa6217eeb6c_19 (e : Evidence) :
    applyRule check_0fa6217eeb6c_19 e = result check_0fa6217eeb6c_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0fa6217eeb6c_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0fa6217eeb6c_19.response = .yes :=
  triggered_iff check_0fa6217eeb6c_19 e
example : tests check_0fa6217eeb6c_19 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第二十八条（节选）　根据《湖南省城市综合管理条例》有关规定，经市、县（市、区）人民政府确定应当由城市管理主管部门综合执法的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_0fa6217eeb6c_28 : Rule :=
  ⟨"根据《湖南省城市综合管理条例》有关规定，经市、县（市、区）人民政府确定应当由城市管理主管部门综合执法的", "从其规定", .referral⟩
theorem rule_0fa6217eeb6c_28 (e : Evidence) :
    applyRule check_0fa6217eeb6c_28 e = result check_0fa6217eeb6c_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0fa6217eeb6c_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0fa6217eeb6c_28.response = .yes :=
  triggered_iff check_0fa6217eeb6c_28 e
example : tests check_0fa6217eeb6c_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
