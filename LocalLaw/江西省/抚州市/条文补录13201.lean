import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文节选
第二十条（节选）　在城市建成区以外的其他区域，市、县（区）人民政府确定并公布实行门前三包管理的，参照适用本规定。
完整前件与适用依据分支
-/
def check_8a5e562fd23f_20 : Rule :=
  ⟨"在城市建成区以外的其他区域，市、县（区）人民政府确定并公布实行门前三包管理的", "参照适用本规定", .referral⟩
theorem rule_8a5e562fd23f_20 (e : Evidence) :
    applyRule check_8a5e562fd23f_20 e = result check_8a5e562fd23f_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8a5e562fd23f_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8a5e562fd23f_20.response = .yes :=
  triggered_iff check_8a5e562fd23f_20 e
example : tests check_8a5e562fd23f_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
