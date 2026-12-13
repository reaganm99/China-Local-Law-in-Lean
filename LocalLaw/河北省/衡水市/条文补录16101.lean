import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第十九条（节选）　海绵城市设施在国家规定以及合同约定保修期限和保修范围内的，由建设单位或者合同约定的单位负责运行维护管理；
分句明示条件·完整前件与指定办理分支
-/
def check_a9f786702985_19 : Rule :=
  ⟨"海绵城市设施在国家规定以及合同约定保修期限和保修范围内的", "由建设单位或者合同约定的单位负责运行维护管理", .assignment⟩
theorem rule_a9f786702985_19 (e : Evidence) :
    applyRule check_a9f786702985_19 e = result check_a9f786702985_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a9f786702985_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a9f786702985_19.response = .yes :=
  triggered_iff check_a9f786702985_19 e
example : tests check_a9f786702985_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第三十条（节选）　违反本条例第二十条第一款第二项规定，海绵城市设施运行维护管理单位未履行定期巡查、清理、养护和维修责任，造成设施不能正常运行的，由海绵城市建设管理主管部门或者其他有关部门依法给予处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_a9f786702985_30 : Rule :=
  ⟨"违反本条例第二十条第一款第二项规定，海绵城市设施运行维护管理单位未履行定期巡查、清理、养护和维修责任，造成设施不能正常运行的", "由海绵城市建设管理主管部门或者其他有关部门依法给予处罚", .assignment⟩
theorem rule_a9f786702985_30 (e : Evidence) :
    applyRule check_a9f786702985_30 e = result check_a9f786702985_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a9f786702985_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a9f786702985_30.response = .yes :=
  triggered_iff check_a9f786702985_30 e
example : tests check_a9f786702985_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
