import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第三十八条（节选）　在城市道路范围内，在不影响行人、车辆通行的情况下，由城市管理主管部门会同公安机关交通管理部门施划停车泊位，并根据交通状况适时调整。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_45e070625b82_38 : Rule :=
  ⟨"在城市道路范围内，在不影响行人、车辆通行的情况下", "由城市管理主管部门会同公安机关交通管理部门施划停车泊位，并根据交通状况适时调整", .assignment⟩
theorem rule_45e070625b82_38 (e : Evidence) :
    applyRule check_45e070625b82_38 e = result check_45e070625b82_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_45e070625b82_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_45e070625b82_38.response = .yes :=
  triggered_iff check_45e070625b82_38 e
example : tests check_45e070625b82_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第四十六条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，由主任会议向常务委员会报告，该地方性法规案终止审议。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c9885e79679d_46 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的", "由主任会议向常务委员会报告，该地方性法规案终止审议", .assignment⟩
theorem rule_c9885e79679d_46 (e : Evidence) :
    applyRule check_c9885e79679d_46 e = result check_c9885e79679d_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c9885e79679d_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c9885e79679d_46.response = .yes :=
  triggered_iff check_c9885e79679d_46 e
example : tests check_c9885e79679d_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
