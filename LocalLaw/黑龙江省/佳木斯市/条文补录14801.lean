import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第二十二条（节选）　对于不能施划二十四小时免费道路停车泊位的住宅小区周边道路，具备夜间、节假日等时段性机动车停车条件的，可以设置免费的限时段道路停车泊位。
完整前件与可选分支
-/
def check_8f469c6285a3_22 : Rule :=
  ⟨"对于不能施划二十四小时免费道路停车泊位的住宅小区周边道路，具备夜间、节假日等时段性机动车停车条件的", "可以设置免费的限时段道路停车泊位", .option⟩
theorem rule_8f469c6285a3_22 (e : Evidence) :
    applyRule check_8f469c6285a3_22 e = result check_8f469c6285a3_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8f469c6285a3_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8f469c6285a3_22.response = .yes :=
  triggered_iff check_8f469c6285a3_22 e
example : tests check_8f469c6285a3_22 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
