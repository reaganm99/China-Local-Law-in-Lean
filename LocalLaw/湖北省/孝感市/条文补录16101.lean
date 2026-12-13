import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第三十四条（节选）　违反本条例第二十五条第六项、第七项规定，在时段性道路停车泊位超时停放或者持续占用免费道路停车泊位超过四十八小时，机动车驾驶人不在现场或者虽在现场但拒绝立即驶离的，由公安机关交通管理部门处以一百元罚款；
分句明示条件·完整前件与指定办理分支
-/
def check_eda5b6702c72_34 : Rule :=
  ⟨"违反本条例第二十五条第六项、第七项规定，在时段性道路停车泊位超时停放或者持续占用免费道路停车泊位超过四十八小时，机动车驾驶人不在现场或者虽在现场但拒绝立即驶离的", "由公安机关交通管理部门处以一百元罚款", .assignment⟩
theorem rule_eda5b6702c72_34 (e : Evidence) :
    applyRule check_eda5b6702c72_34 e = result check_eda5b6702c72_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eda5b6702c72_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eda5b6702c72_34.response = .yes :=
  triggered_iff check_eda5b6702c72_34 e
example : tests check_eda5b6702c72_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第十五条（节选）　在城市桥梁上架设管线或者设置大型户外广告的，应当先经原设计单位提出技术安全意见，报城市管理主管部门批准后，方可实施。
分句明示条件·完整前件与应办分支
-/
def check_43dd72750018_15 : Rule :=
  ⟨"在城市桥梁上架设管线或者设置大型户外广告的", "应当先经原设计单位提出技术安全意见，报城市管理主管部门批准后，方可实施", .duty⟩
theorem rule_43dd72750018_15 (e : Evidence) :
    applyRule check_43dd72750018_15 e = result check_43dd72750018_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_43dd72750018_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_43dd72750018_15.response = .yes :=
  triggered_iff check_43dd72750018_15 e
example : tests check_43dd72750018_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
