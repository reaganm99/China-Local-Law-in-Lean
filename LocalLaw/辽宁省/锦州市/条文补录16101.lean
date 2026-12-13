import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第十七条（节选）　因扑救森林火灾需要征用物资、设备、交通工具的，由市、县（市、区）人民政府决定。
分句明示条件·完整前件与指定办理分支
-/
def check_05dff3cf953a_17 : Rule :=
  ⟨"因扑救森林火灾需要征用物资、设备、交通工具的", "由市、县（市、区）人民政府决定", .assignment⟩
theorem rule_05dff3cf953a_17 (e : Evidence) :
    applyRule check_05dff3cf953a_17 e = result check_05dff3cf953a_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_05dff3cf953a_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_05dff3cf953a_17.response = .yes :=
  triggered_iff check_05dff3cf953a_17 e
example : tests check_05dff3cf953a_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文节选
第十六条（节选）　违反本条例第十条规定，驾驶符合登记条件但未按照规定办理登记的电动自行车上道路行驶的，由公安机关交通管理部门责令补办登记手续，处三十元罚款；
分句明示条件·完整前件与指定办理分支
-/
def check_ffa451c7b02c_16 : Rule :=
  ⟨"违反本条例第十条规定，驾驶符合登记条件但未按照规定办理登记的电动自行车上道路行驶的", "由公安机关交通管理部门责令补办登记手续，处三十元罚款", .assignment⟩
theorem rule_ffa451c7b02c_16 (e : Evidence) :
    applyRule check_ffa451c7b02c_16 e = result check_ffa451c7b02c_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ffa451c7b02c_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ffa451c7b02c_16.response = .yes :=
  triggered_iff check_ffa451c7b02c_16 e
example : tests check_ffa451c7b02c_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
