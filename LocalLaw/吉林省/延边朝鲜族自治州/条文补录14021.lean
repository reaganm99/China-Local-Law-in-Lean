import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第四条（节选）　自治州人民政府负责本条例的组织实施。
指定主体实际经办的核对
-/
def check_bac08cd5f46c_4 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "负责本条例的组织实施", .routine⟩
theorem rule_bac08cd5f46c_4 (e : Evidence) :
    completed check_bac08cd5f46c_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_bac08cd5f46c_4.scope = .yes ∧
    e.identity check_bac08cd5f46c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bac08cd5f46c_4.office check_bac08cd5f46c_4.task = .yes ∧
    e.recorded check_bac08cd5f46c_4.office check_bac08cd5f46c_4.task = .yes ∧ routeCheck check_bac08cd5f46c_4.route e = .yes :=
  completed_iff check_bac08cd5f46c_4 e
example : tests check_bac08cd5f46c_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第五条（节选）　自治州人民政府负责本条例的组织实施。
指定主体实际经办的核对
-/
def check_ee8032f9c823_5 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "负责本条例的组织实施", .routine⟩
theorem rule_ee8032f9c823_5 (e : Evidence) :
    completed check_ee8032f9c823_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_ee8032f9c823_5.scope = .yes ∧
    e.identity check_ee8032f9c823_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ee8032f9c823_5.office check_ee8032f9c823_5.task = .yes ∧
    e.recorded check_ee8032f9c823_5.office check_ee8032f9c823_5.task = .yes ∧ routeCheck check_ee8032f9c823_5.route e = .yes :=
  completed_iff check_ee8032f9c823_5 e
example : tests check_ee8032f9c823_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第九条（节选）　城市管理部门按照实际情况设定责任区、责任人及责任要求，并书面告知责任人。
指定主体实际经办的核对
-/
def check_ee8032f9c823_9 : Rule :=
  ⟨"城市管理部门", "城市管理部门", "按照实际情况设定责任区、责任人及责任要求，并书面告知责任人", .routine⟩
theorem rule_ee8032f9c823_9 (e : Evidence) :
    completed check_ee8032f9c823_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_ee8032f9c823_9.scope = .yes ∧
    e.identity check_ee8032f9c823_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ee8032f9c823_9.office check_ee8032f9c823_9.task = .yes ∧
    e.recorded check_ee8032f9c823_9.office check_ee8032f9c823_9.task = .yes ∧ routeCheck check_ee8032f9c823_9.route e = .yes :=
  completed_iff check_ee8032f9c823_9 e
example : tests check_ee8032f9c823_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第四条（节选）　其他负责人对职责范围内的安全生产工作负责。
指定主体实际经办的核对
-/
def check_485532ed9ccc_4 : Rule :=
  ⟨"其他负责人", "其他负责人", "对职责范围内的安全生产工作负责", .routine⟩
theorem rule_485532ed9ccc_4 (e : Evidence) :
    completed check_485532ed9ccc_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_485532ed9ccc_4.scope = .yes ∧
    e.identity check_485532ed9ccc_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_485532ed9ccc_4.office check_485532ed9ccc_4.task = .yes ∧
    e.recorded check_485532ed9ccc_4.office check_485532ed9ccc_4.task = .yes ∧ routeCheck check_485532ed9ccc_4.route e = .yes :=
  completed_iff check_485532ed9ccc_4 e
example : tests check_485532ed9ccc_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
