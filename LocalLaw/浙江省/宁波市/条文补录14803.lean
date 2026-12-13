import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第二十三条（节选）　携犬乘坐出租汽车的，应当征得驾驶人的同意。
完整前件与应办分支
-/
def check_7b35da58f37a_23 : Rule :=
  ⟨"携犬乘坐出租汽车的", "应当征得驾驶人的同意", .duty⟩
theorem rule_7b35da58f37a_23 (e : Evidence) :
    applyRule check_7b35da58f37a_23 e = result check_7b35da58f37a_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7b35da58f37a_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7b35da58f37a_23.response = .yes :=
  triggered_iff check_7b35da58f37a_23 e
example : tests check_7b35da58f37a_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第二十五条（节选）　需要携运出境的，按国家有关规定办理出境手续。
完整前件与适用依据分支
-/
def check_3cae32e0732e_25 : Rule :=
  ⟨"需要携运出境的", "按国家有关规定办理出境手续", .referral⟩
theorem rule_3cae32e0732e_25 (e : Evidence) :
    applyRule check_3cae32e0732e_25 e = result check_3cae32e0732e_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3cae32e0732e_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3cae32e0732e_25.response = .yes :=
  triggered_iff check_3cae32e0732e_25 e
example : tests check_3cae32e0732e_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
