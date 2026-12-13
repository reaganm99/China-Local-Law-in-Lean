import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第十三条（节选）　县（区）人民政府引导农业投入品经营者建立基地农业投入品供应点，支持建立健全基地农业投入品社会化配送服务体系，鼓励社会服务组织和专业人员为基地提供生产技术服务。
指定主体实际经办的核对
-/
def check_93b4615cd526_13 : Rule :=
  ⟨"县（区）人民政府引导农业投入品经营者", "县（区）人民政府引导农业投入品经营者", "建立基地农业投入品供应点，支持建立健全基地农业投入品社会化配送服务体系，鼓励社会服务组织和专业人员为基地提供生产技术服务", .routine⟩
theorem rule_93b4615cd526_13 (e : Evidence) :
    completed check_93b4615cd526_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_93b4615cd526_13.scope = .yes ∧
    e.identity check_93b4615cd526_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_93b4615cd526_13.office check_93b4615cd526_13.task = .yes ∧
    e.recorded check_93b4615cd526_13.office check_93b4615cd526_13.task = .yes ∧ routeCheck check_93b4615cd526_13.route e = .yes :=
  completed_iff check_93b4615cd526_13 e
example : tests check_93b4615cd526_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
