import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第三十条（节选）　公安机关交通管理部门依法扣留的电动车，所有人、驾驶人或者管理人三十日内没有提供被扣留车辆合法证明，没有补办相应手续或者没有前往接受处理，经公安机关交通管理部门通知并且经公告三个月仍不前往接受处理的，由公安机关交通管理部门依法处置。
分句明示条件·完整前件与指定办理分支
-/
def check_4128eb28702e_30 : Rule :=
  ⟨"公安机关交通管理部门依法扣留的电动车，所有人、驾驶人或者管理人三十日内没有提供被扣留车辆合法证明，没有补办相应手续或者没有前往接受处理，经公安机关交通管理部门通知并且经公告三个月仍不前往接受处理的", "由公安机关交通管理部门依法处置", .assignment⟩
theorem rule_4128eb28702e_30 (e : Evidence) :
    applyRule check_4128eb28702e_30 e = result check_4128eb28702e_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4128eb28702e_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4128eb28702e_30.response = .yes :=
  triggered_iff check_4128eb28702e_30 e
example : tests check_4128eb28702e_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
