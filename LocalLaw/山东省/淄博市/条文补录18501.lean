import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第二十一条（节选）　确无空地可以绿化的，应当采用垂直绿化等方式进行绿化。
按条内指引核对完整前件与应办分支
-/
def check_367c357a3d58_21 : Rule :=
  ⟨"确无空地可以绿化的", "应当采用垂直绿化等方式进行绿化", .duty⟩
theorem rule_367c357a3d58_21 (e : Evidence) :
    applyRule check_367c357a3d58_21 e = result check_367c357a3d58_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_367c357a3d58_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_367c357a3d58_21.response = .yes :=
  triggered_iff check_367c357a3d58_21 e
example : tests check_367c357a3d58_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第二十九条（节选）　经批准砍伐城区内树木的，除按照规定向树木所有者支付树木补偿费外，还应当在城市园林绿化管理机构指定的地点补栽相当于砍伐数量的树木，并保活3年。
按条内指引核对完整前件与应办分支
-/
def check_367c357a3d58_29 : Rule :=
  ⟨"经批准砍伐城区内树木的", "除按照规定向树木所有者支付树木补偿费外，还应当在城市园林绿化管理机构指定的地点补栽相当于砍伐数量的树木，并保活3年", .duty⟩
theorem rule_367c357a3d58_29 (e : Evidence) :
    applyRule check_367c357a3d58_29 e = result check_367c357a3d58_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_367c357a3d58_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_367c357a3d58_29.response = .yes :=
  triggered_iff check_367c357a3d58_29 e
example : tests check_367c357a3d58_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第十八条（节选）　所有权人或者管理人不确定的，由区县人民政府确定的部门负责养护管理。
按条内指引核对完整前件与指定办理分支
-/
def check_a706f4520460_18 : Rule :=
  ⟨"所有权人或者管理人不确定的", "由区县人民政府确定的部门负责养护管理", .assignment⟩
theorem rule_a706f4520460_18 (e : Evidence) :
    applyRule check_a706f4520460_18 e = result check_a706f4520460_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a706f4520460_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a706f4520460_18.response = .yes :=
  triggered_iff check_a706f4520460_18 e
example : tests check_a706f4520460_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
