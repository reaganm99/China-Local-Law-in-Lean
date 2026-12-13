import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第二十五条（节选）　对建成时间早、配套设施设备不全或者破损，未实施物业管理的老旧住宅小区，由街道办事处、乡镇人民政府指导成立业主组织，选聘物业服务人或者开展自我管理；
事项与原文指定办理方
-/
def check_a25b383dc692_25 : Rule :=
  ⟨"对建成时间早、配套设施设备不全或者破损，未实施物业管理的老旧住宅小区，", "由街道办事处、乡镇人民政府指导成立业主组织，选聘物业服务人或者开展自我管理", .assignment⟩
theorem rule_a25b383dc692_25 (e : Evidence) :
    applyRule check_a25b383dc692_25 e = result check_a25b383dc692_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a25b383dc692_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a25b383dc692_25.response = .yes :=
  triggered_iff check_a25b383dc692_25 e
example : tests check_a25b383dc692_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
