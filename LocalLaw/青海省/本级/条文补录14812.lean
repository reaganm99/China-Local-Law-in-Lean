import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第十九条（节选）　需要维修改造的，应当及时进行维修改造。
完整前件与应办分支
-/
def check_824ff4829c3a_19 : Rule :=
  ⟨"需要维修改造的", "应当及时进行维修改造", .duty⟩
theorem rule_824ff4829c3a_19 (e : Evidence) :
    applyRule check_824ff4829c3a_19 e = result check_824ff4829c3a_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_824ff4829c3a_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_824ff4829c3a_19.response = .yes :=
  triggered_iff check_824ff4829c3a_19 e
example : tests check_824ff4829c3a_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第四十八条（节选）　对车辆进行二级维护、总成修理和整车修理的，机动车维修经营者和车主应当签订机动车维修合同。
完整前件与应办分支
-/
def check_2b44766a6920_48 : Rule :=
  ⟨"对车辆进行二级维护、总成修理和整车修理的", "机动车维修经营者和车主应当签订机动车维修合同", .duty⟩
theorem rule_2b44766a6920_48 (e : Evidence) :
    applyRule check_2b44766a6920_48 e = result check_2b44766a6920_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b44766a6920_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b44766a6920_48.response = .yes :=
  triggered_iff check_2b44766a6920_48 e
example : tests check_2b44766a6920_48 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第五十五条（节选）　道路运输经营者在许可管辖区域外违法从事经营活动的，查处地运管机构应当将道路运输经营者的违法事实、处理结果记录在道路运输证违章记录栏内，并抄告作出行政许可决定的管辖机关。
完整前件与应办分支
-/
def check_2b44766a6920_55 : Rule :=
  ⟨"道路运输经营者在许可管辖区域外违法从事经营活动的", "查处地运管机构应当将道路运输经营者的违法事实、处理结果记录在道路运输证违章记录栏内，并抄告作出行政许可决定的管辖机关", .duty⟩
theorem rule_2b44766a6920_55 (e : Evidence) :
    applyRule check_2b44766a6920_55 e = result check_2b44766a6920_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b44766a6920_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b44766a6920_55.response = .yes :=
  triggered_iff check_2b44766a6920_55 e
example : tests check_2b44766a6920_55 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
