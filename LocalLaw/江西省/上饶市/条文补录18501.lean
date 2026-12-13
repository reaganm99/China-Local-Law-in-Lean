import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第五十三条（节选）　违反本条例第九条规定，驾驶公安机关交通管理部门不予登记的电动自行车、残疾人机动轮椅车上道路行驶，经认定为非机动车的，由公安机关交通管理部门对非机动车驾驶人处五十元罚款，非机动车驾驶人拒绝接受罚款处罚的，可以扣留该非机动车；
按条内指引核对完整前件与可选分支
-/
def check_5d7f81370d13_53 : Rule :=
  ⟨"违反本条例第九条规定，驾驶公安机关交通管理部门不予登记的电动自行车、残疾人机动轮椅车上道路行驶，经认定为非机动车的，由公安机关交通管理部门对非机动车驾驶人处五十元罚款，非机动车驾驶人拒绝接受罚款处罚的", "可以扣留该非机动车", .option⟩
theorem rule_5d7f81370d13_53 (e : Evidence) :
    applyRule check_5d7f81370d13_53 e = result check_5d7f81370d13_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5d7f81370d13_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5d7f81370d13_53.response = .yes :=
  triggered_iff check_5d7f81370d13_53 e
example : tests check_5d7f81370d13_53 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
