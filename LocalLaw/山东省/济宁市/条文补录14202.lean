import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第二十条（节选）　生态环境、城乡水务、自然资源和规划、农业农村、城市管理、交通运输等主管部门在各自职责范围内制定水生态环境保护导则并向社会公布，监督指导相关单位和个人落实水生态环境保护责任及措施。
指定主体实际经办的核对
-/
def check_037a28b8c8f0_20 : Rule :=
  ⟨"生态环境、城乡水务、自然资源和规划、农业农村、城市管理、交通运输等主管部门", "生态环境、城乡水务、自然资源和规划、农业农村、城市管理、交通运输等主管部门", "在各自职责范围内制定水生态环境保护导则并向社会公布，监督指导相关单位和个人落实水生态环境保护责任及措施", .routine⟩
theorem rule_037a28b8c8f0_20 (e : Evidence) :
    completed check_037a28b8c8f0_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_037a28b8c8f0_20.scope = .yes ∧
    e.identity check_037a28b8c8f0_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_037a28b8c8f0_20.office check_037a28b8c8f0_20.task = .yes ∧
    e.recorded check_037a28b8c8f0_20.office check_037a28b8c8f0_20.task = .yes ∧ routeCheck check_037a28b8c8f0_20.route e = .yes :=
  completed_iff check_037a28b8c8f0_20 e
example : tests check_037a28b8c8f0_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
