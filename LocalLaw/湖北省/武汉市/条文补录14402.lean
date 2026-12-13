import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第四条（节选）　武汉东湖新技术开发区、武汉经济技术开发区和武汉市东湖生态旅游风景区管理委员会按照本条例关于区人民政府及其有关部门管理职责的规定，负责各自辖区内的学校安全工作。
指定主体实际经办的核对
-/
def check_7833e3d77cd0_4 : Rule :=
  ⟨"武汉东湖新技术开发区、武汉经济技术开发区和武汉市东湖生态旅游风景区管理委员会", "武汉东湖新技术开发区、武汉经济技术开发区和武汉市东湖生态旅游风景区管理委员会", "按照本条例关于区人民政府及其有关部门管理职责的规定，负责各自辖区内的学校安全工作", .routine⟩
theorem rule_7833e3d77cd0_4 (e : Evidence) :
    completed check_7833e3d77cd0_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_7833e3d77cd0_4.scope = .yes ∧
    e.identity check_7833e3d77cd0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7833e3d77cd0_4.office check_7833e3d77cd0_4.task = .yes ∧
    e.recorded check_7833e3d77cd0_4.office check_7833e3d77cd0_4.task = .yes ∧ routeCheck check_7833e3d77cd0_4.route e = .yes :=
  completed_iff check_7833e3d77cd0_4 e
example : tests check_7833e3d77cd0_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
