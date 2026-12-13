import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第三十三条（节选）　建设项目的建设、勘察、设计、施工图审查、施工、监理、工程质量检测等单位违反本条例规定的，依照国家规定记入建筑市场信用监管系统。
分句明示条件·完整前件与适用依据分支
-/
def check_5e3af66f11c0_33 : Rule :=
  ⟨"建设项目的建设、勘察、设计、施工图审查、施工、监理、工程质量检测等单位违反本条例规定的", "依照国家规定记入建筑市场信用监管系统", .referral⟩
theorem rule_5e3af66f11c0_33 (e : Evidence) :
    applyRule check_5e3af66f11c0_33 e = result check_5e3af66f11c0_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5e3af66f11c0_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5e3af66f11c0_33.response = .yes :=
  triggered_iff check_5e3af66f11c0_33 e
example : tests check_5e3af66f11c0_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
