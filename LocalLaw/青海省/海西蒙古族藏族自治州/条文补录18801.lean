import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第三十二条（节选）　城镇新建、改建、扩建的加气站和加油站由所在地县级人民政府住房城乡建设、国土资源、公安消防等部门进行选址定点，出具选址意见后报州住房城乡建设、国土资源、公安消防等部门审核。
事项与原文指定办理方
-/
def check_0a398d4df8c8_32 : Rule :=
  ⟨"城镇新建、改建、扩建的加气站和加油站", "由所在地县级人民政府住房城乡建设、国土资源、公安消防等部门进行选址定点，出具选址意见后报州住房城乡建设、国土资源、公安消防等部门审核", .assignment⟩
theorem rule_0a398d4df8c8_32 (e : Evidence) :
    applyRule check_0a398d4df8c8_32 e = result check_0a398d4df8c8_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a398d4df8c8_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a398d4df8c8_32.response = .yes :=
  triggered_iff check_0a398d4df8c8_32 e
example : tests check_0a398d4df8c8_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
