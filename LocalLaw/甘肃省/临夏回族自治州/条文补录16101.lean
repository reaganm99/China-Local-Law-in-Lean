import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第三十五条（节选）　有其他影响或者损害古树名木正常生长的行为的，由县（市）古树名木行政主管部门视其情节予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_c4951651c347_35 : Rule :=
  ⟨"有其他影响或者损害古树名木正常生长的行为的", "由县（市）古树名木行政主管部门视其情节予以处罚", .assignment⟩
theorem rule_c4951651c347_35 (e : Evidence) :
    applyRule check_c4951651c347_35 e = result check_c4951651c347_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4951651c347_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4951651c347_35.response = .yes :=
  triggered_iff check_c4951651c347_35 e
example : tests check_c4951651c347_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第十九条（节选）　已经设置的道路临时停车泊位不符合设置规定的，县（市）人民政府公安机关交通管理部门应当立即撤除并向社会公告。
分句明示条件·完整前件与应办分支
-/
def check_2801b7164ddf_19 : Rule :=
  ⟨"已经设置的道路临时停车泊位不符合设置规定的", "县（市）人民政府公安机关交通管理部门应当立即撤除并向社会公告", .duty⟩
theorem rule_2801b7164ddf_19 (e : Evidence) :
    applyRule check_2801b7164ddf_19 e = result check_2801b7164ddf_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2801b7164ddf_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2801b7164ddf_19.response = .yes :=
  triggered_iff check_2801b7164ddf_19 e
example : tests check_2801b7164ddf_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
