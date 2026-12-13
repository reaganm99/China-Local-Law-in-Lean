import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第四十一条（节选）　烈性犬、大型犬、准养犬目录由市公安部门予以公布。
事项与原文指定办理方
-/
def check_4695495632b4_41 : Rule :=
  ⟨"烈性犬、大型犬、准养犬目录", "由市公安部门予以公布", .assignment⟩
theorem rule_4695495632b4_41 (e : Evidence) :
    applyRule check_4695495632b4_41 e = result check_4695495632b4_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4695495632b4_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4695495632b4_41.response = .yes :=
  triggered_iff check_4695495632b4_41 e
example : tests check_4695495632b4_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第三十八条（节选）　对违反本条例的行为，除本条例已规定处罚的外，由有关行政管理部门依照有关法律、法规予以处罚；
事项与原文指定办理方
-/
def check_fa176c358cbc_38 : Rule :=
  ⟨"对违反本条例的行为，除本条例已规定处罚的外，", "由有关行政管理部门依照有关法律、法规予以处罚", .assignment⟩
theorem rule_fa176c358cbc_38 (e : Evidence) :
    applyRule check_fa176c358cbc_38 e = result check_fa176c358cbc_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa176c358cbc_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa176c358cbc_38.response = .yes :=
  triggered_iff check_fa176c358cbc_38 e
example : tests check_fa176c358cbc_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第七条（节选）　学校安全经费由学校的举办者予以保障。
事项与原文指定办理方
-/
def check_a968ed3179a0_7 : Rule :=
  ⟨"学校安全经费", "由学校的举办者予以保障", .assignment⟩
theorem rule_a968ed3179a0_7 (e : Evidence) :
    applyRule check_a968ed3179a0_7 e = result check_a968ed3179a0_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a968ed3179a0_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a968ed3179a0_7.response = .yes :=
  triggered_iff check_a968ed3179a0_7 e
example : tests check_a968ed3179a0_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第三十五条（节选）　本条例第三十条、第三十一条、第三十二条规定的行政处罚和行政措施，由市和县（市）、区人民政府水行政主管部门决定；
事项与原文指定办理方
-/
def check_2870ed6439a8_35 : Rule :=
  ⟨"本条例第三十条、第三十一条、第三十二条规定的行政处罚和行政措施，", "由市和县（市）、区人民政府水行政主管部门决定", .assignment⟩
theorem rule_2870ed6439a8_35 (e : Evidence) :
    applyRule check_2870ed6439a8_35 e = result check_2870ed6439a8_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2870ed6439a8_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2870ed6439a8_35.response = .yes :=
  triggered_iff check_2870ed6439a8_35 e
example : tests check_2870ed6439a8_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
