import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第十四条（节选）　因用地条件、建设项目特殊性等原因，经规划审批绿地率指标不能达到规定标准的，由县（区）园林绿化行政主管部门或者园区建设管理机构易地代建，所需费用由建设单位承担。
完整前件与指定办理分支
-/
def check_1afd785b7837_14 : Rule :=
  ⟨"因用地条件、建设项目特殊性等原因，经规划审批绿地率指标不能达到规定标准的", "由县（区）园林绿化行政主管部门或者园区建设管理机构易地代建，所需费用由建设单位承担", .assignment⟩
theorem rule_1afd785b7837_14 (e : Evidence) :
    applyRule check_1afd785b7837_14 e = result check_1afd785b7837_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1afd785b7837_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1afd785b7837_14.response = .yes :=
  triggered_iff check_1afd785b7837_14 e
example : tests check_1afd785b7837_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第十五条（节选）　电梯原制造单位已经注销、不再具备相应许可资格或者无法提供安装、改造、修理等其他情形的，电梯所有权人或者使用单位可以委托依法取得相应许可的单位进行电梯安装、改造、修理。
完整前件与可选分支
-/
def check_fa6a11f072a8_15 : Rule :=
  ⟨"电梯原制造单位已经注销、不再具备相应许可资格或者无法提供安装、改造、修理等其他情形的", "电梯所有权人或者使用单位可以委托依法取得相应许可的单位进行电梯安装、改造、修理", .option⟩
theorem rule_fa6a11f072a8_15 (e : Evidence) :
    applyRule check_fa6a11f072a8_15 e = result check_fa6a11f072a8_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa6a11f072a8_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa6a11f072a8_15.response = .yes :=
  triggered_iff check_fa6a11f072a8_15 e
example : tests check_fa6a11f072a8_15 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
