import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第六条（节选）　村民委员会、居民委员会、农村集体经济组织在镇人民政府、街道办事处的指导下，了解、反映村民、居民的改造需求，组织村民、居民有序参与城中村改造。
指定主体实际经办的核对
-/
def check_6f9e7ad19338_6 : Rule :=
  ⟨"村民委员会、居民委员会、农村集体经济组织", "村民委员会、居民委员会、农村集体经济组织", "在镇人民政府、街道办事处的指导下，了解、反映村民、居民的改造需求，组织村民、居民有序参与城中村改造", .routine⟩
theorem rule_6f9e7ad19338_6 (e : Evidence) :
    completed check_6f9e7ad19338_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_6f9e7ad19338_6.scope = .yes ∧
    e.identity check_6f9e7ad19338_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6f9e7ad19338_6.office check_6f9e7ad19338_6.task = .yes ∧
    e.recorded check_6f9e7ad19338_6.office check_6f9e7ad19338_6.task = .yes ∧ routeCheck check_6f9e7ad19338_6.route e = .yes :=
  completed_iff check_6f9e7ad19338_6 e
example : tests check_6f9e7ad19338_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第四条（节选）　园区管理委员会按照规定的职责做好挥发性有机物污染防治相关工作。
指定主体实际经办的核对
-/
def check_f323c20a92b8_4 : Rule :=
  ⟨"园区管理委员会", "园区管理委员会", "按照规定的职责做好挥发性有机物污染防治相关工作", .routine⟩
theorem rule_f323c20a92b8_4 (e : Evidence) :
    completed check_f323c20a92b8_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_f323c20a92b8_4.scope = .yes ∧
    e.identity check_f323c20a92b8_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f323c20a92b8_4.office check_f323c20a92b8_4.task = .yes ∧
    e.recorded check_f323c20a92b8_4.office check_f323c20a92b8_4.task = .yes ∧ routeCheck check_f323c20a92b8_4.route e = .yes :=
  completed_iff check_f323c20a92b8_4 e
example : tests check_f323c20a92b8_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
