import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《运城市关圣文化建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c
原文节选
第十六条（节选）　违反本条例第十一条的规定，影响文物安全和环境的，分别由公安、环保、林业等部门依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_4be78726363f_16 : Rule :=
  ⟨"违反本条例第十一条的规定，影响文物安全和环境的", "分别由公安、环保、林业等部门依法处理", .assignment⟩
theorem rule_4be78726363f_16 (e : Evidence) :
    applyRule check_4be78726363f_16 e = result check_4be78726363f_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4be78726363f_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4be78726363f_16.response = .yes :=
  triggered_iff check_4be78726363f_16 e
example : tests check_4be78726363f_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《运城市关圣文化建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c
原文节选
第十九条（节选）　拒绝、阻碍有关行政部门和关圣文化建筑群保护管理机构工作人员依法执行职务的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_4be78726363f_19 : Rule :=
  ⟨"拒绝、阻碍有关行政部门和关圣文化建筑群保护管理机构工作人员依法执行职务的", "由公安机关依法处理", .assignment⟩
theorem rule_4be78726363f_19 (e : Evidence) :
    applyRule check_4be78726363f_19 e = result check_4be78726363f_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4be78726363f_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4be78726363f_19.response = .yes :=
  triggered_iff check_4be78726363f_19 e
example : tests check_4be78726363f_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文节选
第九条（节选）　城市道路规划红线外与建筑物外缘之间的开放式场地，确需设置临时停车场，建设用地使用权属于业主共有的，由业主大会或者业主大会授权的业主委员会向公安机关交通管理部门提出申请。
分句明示条件·完整前件与指定办理分支
-/
def check_91f42dcfaf89_9 : Rule :=
  ⟨"城市道路规划红线外与建筑物外缘之间的开放式场地，确需设置临时停车场，建设用地使用权属于业主共有的", "由业主大会或者业主大会授权的业主委员会向公安机关交通管理部门提出申请", .assignment⟩
theorem rule_91f42dcfaf89_9 (e : Evidence) :
    applyRule check_91f42dcfaf89_9 e = result check_91f42dcfaf89_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_91f42dcfaf89_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_91f42dcfaf89_9.response = .yes :=
  triggered_iff check_91f42dcfaf89_9 e
example : tests check_91f42dcfaf89_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
