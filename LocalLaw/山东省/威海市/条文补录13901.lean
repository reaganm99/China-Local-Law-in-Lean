import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第四十七条（节选）　市人民代表大会常务委员会设立地方立法研究服务基地、聘请专家顾问，注重发挥其作用和专业优势，为地方立法提供智力支持和咨询服务。
指定主体实际经办的核对
-/
def check_8dabf71afec6_47 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "设立地方立法研究服务基地、聘请专家顾问，注重发挥其作用和专业优势，为地方立法提供智力支持和咨询服务", .routine⟩
theorem rule_8dabf71afec6_47 (e : Evidence) :
    completed check_8dabf71afec6_47 e = true ↔ e.sameMatter = true ∧ e.conditions check_8dabf71afec6_47.scope = .yes ∧
    e.identity check_8dabf71afec6_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8dabf71afec6_47.office check_8dabf71afec6_47.task = .yes ∧
    e.recorded check_8dabf71afec6_47.office check_8dabf71afec6_47.task = .yes ∧ routeCheck check_8dabf71afec6_47.route e = .yes :=
  completed_iff check_8dabf71afec6_47 e
example : tests check_8dabf71afec6_47 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第七十五条（节选）　市人民代表大会常务委员会对地方性法规作出的解释同地方性法规具有同等效力。
指定主体实际经办的核对
-/
def check_8dabf71afec6_75 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "对地方性法规作出的解释同地方性法规具有同等效力", .routine⟩
theorem rule_8dabf71afec6_75 (e : Evidence) :
    completed check_8dabf71afec6_75 e = true ↔ e.sameMatter = true ∧ e.conditions check_8dabf71afec6_75.scope = .yes ∧
    e.identity check_8dabf71afec6_75.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8dabf71afec6_75.office check_8dabf71afec6_75.task = .yes ∧
    e.recorded check_8dabf71afec6_75.office check_8dabf71afec6_75.task = .yes ∧ routeCheck check_8dabf71afec6_75.route e = .yes :=
  completed_iff check_8dabf71afec6_75 e
example : tests check_8dabf71afec6_75 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第二十六条（节选）　提倡水路滚装货物运输经营者和港口经营人建立实施船舶可装载货物清单管理制度，按照清单内容装载货物。
指定主体实际经办的核对
-/
def check_8fc48d1f0467_26 : Rule :=
  ⟨"提倡水路滚装货物运输经营者和港口经营人", "提倡水路滚装货物运输经营者和港口经营人", "建立实施船舶可装载货物清单管理制度，按照清单内容装载货物", .routine⟩
theorem rule_8fc48d1f0467_26 (e : Evidence) :
    completed check_8fc48d1f0467_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_8fc48d1f0467_26.scope = .yes ∧
    e.identity check_8fc48d1f0467_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8fc48d1f0467_26.office check_8fc48d1f0467_26.task = .yes ∧
    e.recorded check_8fc48d1f0467_26.office check_8fc48d1f0467_26.task = .yes ∧ routeCheck check_8fc48d1f0467_26.route e = .yes :=
  completed_iff check_8fc48d1f0467_26 e
example : tests check_8fc48d1f0467_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
