import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第三十六条（节选）　停车供需矛盾突出的居住区，其周边道路具备夜间、法定节假日等时段性临时停车条件，符合安全管理和通行要求的，公安机关交通管理部门或者城市管理和综合执法部门可以按照职责或者经有关单位和个人书面要求，在充分听取周边商铺、居民等各方的意见后，施划时段性道路临时停车泊位，并向社会公布停车的时段、停放的机动车范围和违法停放的处理等。
分句明示条件·完整前件与可选分支
-/
def check_218ae6f58736_36 : Rule :=
  ⟨"停车供需矛盾突出的居住区，其周边道路具备夜间、法定节假日等时段性临时停车条件，符合安全管理和通行要求的", "公安机关交通管理部门或者城市管理和综合执法部门可以按照职责或者经有关单位和个人书面要求，在充分听取周边商铺、居民等各方的意见后，施划时段性道路临时停车泊位，并向社会公布停车的时段、停放的机动车范围和违法停放的处理等", .option⟩
theorem rule_218ae6f58736_36 (e : Evidence) :
    applyRule check_218ae6f58736_36 e = result check_218ae6f58736_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_218ae6f58736_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_218ae6f58736_36.response = .yes :=
  triggered_iff check_218ae6f58736_36 e
example : tests check_218ae6f58736_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
