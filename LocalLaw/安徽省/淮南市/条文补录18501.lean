import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第三十七条（节选）　任何组织和个人有下列情形之一的，公安机关应当依法及时制止和处理；
按条内指引核对完整前件与应办分支
-/
def check_d5683fd7101c_37 : Rule :=
  ⟨"任何组织和个人有下列情形之一的", "公安机关应当依法及时制止和处理", .duty⟩
theorem rule_d5683fd7101c_37 (e : Evidence) :
    applyRule check_d5683fd7101c_37 e = result check_d5683fd7101c_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d5683fd7101c_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d5683fd7101c_37.response = .yes :=
  triggered_iff check_d5683fd7101c_37 e
example : tests check_d5683fd7101c_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第二十九条（节选）　违反本条例规定，建筑施工或者贮存易产生扬尘的物料未采取有效措施防治扬尘污染受到罚款处罚，被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为。
按条内指引核对完整前件与可选分支
-/
def check_a2f3a4273e43_29 : Rule :=
  ⟨"违反本条例规定，建筑施工或者贮存易产生扬尘的物料未采取有效措施防治扬尘污染受到罚款处罚，被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的", "可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为", .option⟩
theorem rule_a2f3a4273e43_29 (e : Evidence) :
    applyRule check_a2f3a4273e43_29 e = result check_a2f3a4273e43_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a2f3a4273e43_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a2f3a4273e43_29.response = .yes :=
  triggered_iff check_a2f3a4273e43_29 e
example : tests check_a2f3a4273e43_29 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
