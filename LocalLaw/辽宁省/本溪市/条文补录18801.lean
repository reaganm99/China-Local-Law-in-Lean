import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第四十三条（节选）　违法进入公交专用道行驶以及在公共交通车站停放的其他车辆，由公安机关依照相关法律法规处理。
事项与原文指定办理方
-/
def check_85417078c8b3_43 : Rule :=
  ⟨"违法进入公交专用道行驶以及在公共交通车站停放的其他车辆，", "由公安机关依照相关法律法规处理", .assignment⟩
theorem rule_85417078c8b3_43 (e : Evidence) :
    applyRule check_85417078c8b3_43 e = result check_85417078c8b3_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85417078c8b3_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85417078c8b3_43.response = .yes :=
  triggered_iff check_85417078c8b3_43 e
example : tests check_85417078c8b3_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第十六条（节选）　具体办法由市人民政府制定。
事项与原文指定办理方
-/
def check_c08150552c65_16 : Rule :=
  ⟨"具体办法", "由市人民政府制定", .assignment⟩
theorem rule_c08150552c65_16 (e : Evidence) :
    applyRule check_c08150552c65_16 e = result check_c08150552c65_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c08150552c65_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c08150552c65_16.response = .yes :=
  triggered_iff check_c08150552c65_16 e
example : tests check_c08150552c65_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第二十九条（节选）　市级自然科学研究单位的科学事业费、科学研究费由市科学技术行政部门归口管理。
事项与原文指定办理方
-/
def check_01507dc4aa16_29 : Rule :=
  ⟨"市级自然科学研究单位的科学事业费、科学研究费", "由市科学技术行政部门归口管理", .assignment⟩
theorem rule_01507dc4aa16_29 (e : Evidence) :
    applyRule check_01507dc4aa16_29 e = result check_01507dc4aa16_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_01507dc4aa16_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_01507dc4aa16_29.response = .yes :=
  triggered_iff check_01507dc4aa16_29 e
example : tests check_01507dc4aa16_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
