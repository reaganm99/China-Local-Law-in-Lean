import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第三十四条（节选）　违反本条例规定，绿化承包方未完成绿化造林任务，由林草主管部门责令限期完成；
事项与原文指定办理方
-/
def check_313ea1f1c963_34 : Rule :=
  ⟨"违反本条例规定，绿化承包方未完成绿化造林任务，", "由林草主管部门责令限期完成", .assignment⟩
theorem rule_313ea1f1c963_34 (e : Evidence) :
    applyRule check_313ea1f1c963_34 e = result check_313ea1f1c963_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_313ea1f1c963_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_313ea1f1c963_34.response = .yes :=
  triggered_iff check_313ea1f1c963_34 e
example : tests check_313ea1f1c963_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第十条（节选）　需要编制修建性详细规划的建设项目以及新建、改建、扩建的学校、医院等公共服务机构，由建设单位依据控制性详细规划编制，报建设项目所在地城市、县人民政府自然资源规划主管部门审批。
事项与原文指定办理方
-/
def check_162beafa22b5_10 : Rule :=
  ⟨"需要编制修建性详细规划的建设项目以及新建、改建、扩建的学校、医院等公共服务机构，", "由建设单位依据控制性详细规划编制，报建设项目所在地城市、县人民政府自然资源规划主管部门审批", .assignment⟩
theorem rule_162beafa22b5_10 (e : Evidence) :
    applyRule check_162beafa22b5_10 e = result check_162beafa22b5_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_162beafa22b5_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_162beafa22b5_10.response = .yes :=
  triggered_iff check_162beafa22b5_10 e
example : tests check_162beafa22b5_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第三十五条（节选）　业主委员会做出的决定违反法律、法规和管理规约、业主大会议事规则的规定，或者作出与本物业管理区域物业管理无关的决定，由签字同意该决定的业主委员会委员承担相应的法律责任。
事项与原文指定办理方
-/
def check_0e50ab69a8e7_35 : Rule :=
  ⟨"业主委员会做出的决定违反法律、法规和管理规约、业主大会议事规则的规定，或者作出与本物业管理区域物业管理无关的决定，", "由签字同意该决定的业主委员会委员承担相应的法律责任", .assignment⟩
theorem rule_0e50ab69a8e7_35 (e : Evidence) :
    applyRule check_0e50ab69a8e7_35 e = result check_0e50ab69a8e7_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e50ab69a8e7_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e50ab69a8e7_35.response = .yes :=
  triggered_iff check_0e50ab69a8e7_35 e
example : tests check_0e50ab69a8e7_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
