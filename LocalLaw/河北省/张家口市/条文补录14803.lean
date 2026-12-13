import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第二十六条（节选）　免费停放时间由县（区）人民政府根据不同车辆类型、不同区域、不同时段等具体情况予以规定。
指定主体实际经办的核对
-/
def check_7ffe1730425c_26 : Rule :=
  ⟨"免费停放时间由", "县（区）人民政府", "根据不同车辆类型、不同区域、不同时段等具体情况予以规定", .routine⟩
theorem rule_7ffe1730425c_26 (e : Evidence) :
    completed check_7ffe1730425c_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_7ffe1730425c_26.scope = .yes ∧
    e.identity check_7ffe1730425c_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7ffe1730425c_26.office check_7ffe1730425c_26.task = .yes ∧
    e.recorded check_7ffe1730425c_26.office check_7ffe1730425c_26.task = .yes ∧ routeCheck check_7ffe1730425c_26.route e = .yes :=
  completed_iff check_7ffe1730425c_26 e
example : tests check_7ffe1730425c_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
