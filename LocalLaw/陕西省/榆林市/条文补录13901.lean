import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文节选
第十五条（节选）　二次供水设施移交的具体办法由市人民政府制定。
指定主体实际经办的核对
-/
def check_294fc514050a_15 : Rule :=
  ⟨"二次供水设施移交的具体办法由", "市人民政府", "制定", .routine⟩
theorem rule_294fc514050a_15 (e : Evidence) :
    completed check_294fc514050a_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_294fc514050a_15.scope = .yes ∧
    e.identity check_294fc514050a_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_294fc514050a_15.office check_294fc514050a_15.task = .yes ∧
    e.recorded check_294fc514050a_15.office check_294fc514050a_15.task = .yes ∧ routeCheck check_294fc514050a_15.route e = .yes :=
  completed_iff check_294fc514050a_15 e
example : tests check_294fc514050a_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第六条（节选）　市、县（市、区）人民政府生态环境主管部门对无定河流域水污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_4454751c6179_6 : Rule :=
  ⟨"市、县（市、区）人民政府生态环境主管部门", "市、县（市、区）人民政府生态环境主管部门", "对无定河流域水污染防治实施统一监督管理", .routine⟩
theorem rule_4454751c6179_6 (e : Evidence) :
    completed check_4454751c6179_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_4454751c6179_6.scope = .yes ∧
    e.identity check_4454751c6179_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4454751c6179_6.office check_4454751c6179_6.task = .yes ∧
    e.recorded check_4454751c6179_6.office check_4454751c6179_6.task = .yes ∧ routeCheck check_4454751c6179_6.route e = .yes :=
  completed_iff check_4454751c6179_6 e
example : tests check_4454751c6179_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第十一条（节选）　市、县（市、区）自然资源规划部门根据公共停车场专项规划和公共停车场年度建设计划，将土地供应纳入建设用地供应计划，保障公共停车场建设用地。
指定主体实际经办的核对
-/
def check_1e93dbdc540a_11 : Rule :=
  ⟨"市、县（市、区）自然资源规划部门", "市、县（市、区）自然资源规划部门", "根据公共停车场专项规划和公共停车场年度建设计划，将土地供应纳入建设用地供应计划，保障公共停车场建设用地", .routine⟩
theorem rule_1e93dbdc540a_11 (e : Evidence) :
    completed check_1e93dbdc540a_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_1e93dbdc540a_11.scope = .yes ∧
    e.identity check_1e93dbdc540a_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1e93dbdc540a_11.office check_1e93dbdc540a_11.task = .yes ∧
    e.recorded check_1e93dbdc540a_11.office check_1e93dbdc540a_11.task = .yes ∧ routeCheck check_1e93dbdc540a_11.route e = .yes :=
  completed_iff check_1e93dbdc540a_11 e
example : tests check_1e93dbdc540a_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
