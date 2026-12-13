import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第三十八条（节选）　有下列情形的，由公安机关依法制止、处理；
按条内指引核对完整前件与指定办理分支
-/
def check_3bc1c66bd82d_38 : Rule :=
  ⟨"有下列情形的", "由公安机关依法制止、处理", .assignment⟩
theorem rule_3bc1c66bd82d_38 (e : Evidence) :
    applyRule check_3bc1c66bd82d_38 e = result check_3bc1c66bd82d_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3bc1c66bd82d_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3bc1c66bd82d_38.response = .yes :=
  triggered_iff check_3bc1c66bd82d_38 e
example : tests check_3bc1c66bd82d_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第三十九条（节选）　城市管理部门工作人员有下列行为的，由相关部门给予批评教育；
按条内指引核对完整前件与指定办理分支
-/
def check_3bc1c66bd82d_39 : Rule :=
  ⟨"城市管理部门工作人员有下列行为的", "由相关部门给予批评教育", .assignment⟩
theorem rule_3bc1c66bd82d_39 (e : Evidence) :
    applyRule check_3bc1c66bd82d_39 e = result check_3bc1c66bd82d_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3bc1c66bd82d_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3bc1c66bd82d_39.response = .yes :=
  triggered_iff check_3bc1c66bd82d_39 e
example : tests check_3bc1c66bd82d_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
