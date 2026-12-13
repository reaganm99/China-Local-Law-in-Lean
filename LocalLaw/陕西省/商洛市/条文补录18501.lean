import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第七十一条（节选）　企业事业单位和其他生产经营者违法排放、倾倒、处置污染物、废弃物或者其他物质，受到罚款处罚，被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为。
按条内指引核对完整前件与可选分支
-/
def check_b5e6b62656eb_71 : Rule :=
  ⟨"企业事业单位和其他生产经营者违法排放、倾倒、处置污染物、废弃物或者其他物质，受到罚款处罚，被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的", "可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为", .option⟩
theorem rule_b5e6b62656eb_71 (e : Evidence) :
    applyRule check_b5e6b62656eb_71 e = result check_b5e6b62656eb_71.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b5e6b62656eb_71.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b5e6b62656eb_71.response = .yes :=
  triggered_iff check_b5e6b62656eb_71 e
example : tests check_b5e6b62656eb_71 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
