import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第十九条（节选）　规划道路红线或者现状道路边线与合法建(构)筑物外缘之间的开放式场地，由市政设施主管部门制定统一的设计、建设标准，项目建设单位负责建设。
指定主体实际经办的核对
-/
def check_6bfc63f50cca_19 : Rule :=
  ⟨"规划道路红线或者现状道路边线与合法建(构)筑物外缘之间的开放式场地，由", "市政设施主管部门", "制定统一的设计、建设标准，项目建设单位负责建设", .routine⟩
theorem rule_6bfc63f50cca_19 (e : Evidence) :
    completed check_6bfc63f50cca_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_6bfc63f50cca_19.scope = .yes ∧
    e.identity check_6bfc63f50cca_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6bfc63f50cca_19.office check_6bfc63f50cca_19.task = .yes ∧
    e.recorded check_6bfc63f50cca_19.office check_6bfc63f50cca_19.task = .yes ∧ routeCheck check_6bfc63f50cca_19.route e = .yes :=
  completed_iff check_6bfc63f50cca_19 e
example : tests check_6bfc63f50cca_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第二十八条（节选）　市政设施主管部门会同自然资源和规划、交通运输、水利等部门，根据城市桥涵设施的规模、结构、地质环境等情况划定城市桥涵安全保护范围，并向社会公告。
指定主体共同办理的核对
-/
def check_6bfc63f50cca_28 : Rule :=
  ⟨"市政设施主管部门", "市政设施主管部门", "会同自然资源和规划、交通运输、水利等部门，根据城市桥涵设施的规模、结构、地质环境等情况划定城市桥涵安全保护范围，并向社会公告", .coordination⟩
theorem rule_6bfc63f50cca_28 (e : Evidence) :
    completed check_6bfc63f50cca_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_6bfc63f50cca_28.scope = .yes ∧
    e.identity check_6bfc63f50cca_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6bfc63f50cca_28.office check_6bfc63f50cca_28.task = .yes ∧
    e.recorded check_6bfc63f50cca_28.office check_6bfc63f50cca_28.task = .yes ∧ routeCheck check_6bfc63f50cca_28.route e = .yes :=
  completed_iff check_6bfc63f50cca_28 e
example : tests check_6bfc63f50cca_28 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第四十七条（节选）　市人民政府设立的各类开发区管理机构按照授权负责本辖区的市政设施管理工作。
指定主体实际经办的核对
-/
def check_6bfc63f50cca_47 : Rule :=
  ⟨"市人民政府设立的各类开发区管理机构", "市人民政府设立的各类开发区管理机构", "按照授权负责本辖区的市政设施管理工作", .routine⟩
theorem rule_6bfc63f50cca_47 (e : Evidence) :
    completed check_6bfc63f50cca_47 e = true ↔ e.sameMatter = true ∧ e.conditions check_6bfc63f50cca_47.scope = .yes ∧
    e.identity check_6bfc63f50cca_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6bfc63f50cca_47.office check_6bfc63f50cca_47.task = .yes ∧
    e.recorded check_6bfc63f50cca_47.office check_6bfc63f50cca_47.task = .yes ∧ routeCheck check_6bfc63f50cca_47.route e = .yes :=
  completed_iff check_6bfc63f50cca_47 e
example : tests check_6bfc63f50cca_47 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
