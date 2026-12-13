import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第四条（节选）　大连市住房公积金由本行政区域内的国家机关、国有企业、城镇集体企业、外商投资企业、城镇私营企业及其他城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）及其在职职工依法缴存。
事项与原文指定办理方
-/
def check_13fe8609b061_4 : Rule :=
  ⟨"大连市住房公积金", "由本行政区域内的国家机关、国有企业、城镇集体企业、外商投资企业、城镇私营企业及其他城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）及其在职职工依法缴存", .assignment⟩
theorem rule_13fe8609b061_4 (e : Evidence) :
    applyRule check_13fe8609b061_4 e = result check_13fe8609b061_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_13fe8609b061_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_13fe8609b061_4.response = .yes :=
  triggered_iff check_13fe8609b061_4 e
example : tests check_13fe8609b061_4 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第二十四条（节选）　违反本条例的其他行为，由体育主管部门或者其他行政管理部门依法处理。
事项与原文指定办理方
-/
def check_94c101192deb_24 : Rule :=
  ⟨"违反本条例的其他行为，", "由体育主管部门或者其他行政管理部门依法处理", .assignment⟩
theorem rule_94c101192deb_24 (e : Evidence) :
    applyRule check_94c101192deb_24 e = result check_94c101192deb_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94c101192deb_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94c101192deb_24.response = .yes :=
  triggered_iff check_94c101192deb_24 e
example : tests check_94c101192deb_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第二十一条（节选）　对认真执行本条例和在技术市场工作中，作出显著成绩的单位和个人，由各级人民政府或科学技术行政部门给予表彰和奖励。
事项与原文指定办理方
-/
def check_24e467591258_21 : Rule :=
  ⟨"对认真执行本条例和在技术市场工作中，作出显著成绩的单位和个人，", "由各级人民政府或科学技术行政部门给予表彰和奖励", .assignment⟩
theorem rule_24e467591258_21 (e : Evidence) :
    applyRule check_24e467591258_21 e = result check_24e467591258_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_24e467591258_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_24e467591258_21.response = .yes :=
  triggered_iff check_24e467591258_21 e
example : tests check_24e467591258_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
