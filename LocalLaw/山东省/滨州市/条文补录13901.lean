import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第十条（节选）　新建建筑室外配套供热工程，由住房城乡建设主管部门依职责监管，与主体工程同步设计，同步施工，同步交付。
指定主体实际经办的核对
-/
def check_5d7cb166ef77_10 : Rule :=
  ⟨"新建建筑室外配套供热工程，由", "住房城乡建设主管部门", "依职责监管，与主体工程同步设计，同步施工，同步交付", .routine⟩
theorem rule_5d7cb166ef77_10 (e : Evidence) :
    completed check_5d7cb166ef77_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_5d7cb166ef77_10.scope = .yes ∧
    e.identity check_5d7cb166ef77_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5d7cb166ef77_10.office check_5d7cb166ef77_10.task = .yes ∧
    e.recorded check_5d7cb166ef77_10.office check_5d7cb166ef77_10.task = .yes ∧ routeCheck check_5d7cb166ef77_10.route e = .yes :=
  completed_iff check_5d7cb166ef77_10 e
example : tests check_5d7cb166ef77_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第七十五条（节选）　市人民代表大会常务委员会设立地方立法研究服务基地、聘请专家顾问，注重发挥其作用和专业优势，为地方立法提供智力支持和咨询服务。
指定主体实际经办的核对
-/
def check_de3dc0281809_75 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "设立地方立法研究服务基地、聘请专家顾问，注重发挥其作用和专业优势，为地方立法提供智力支持和咨询服务", .routine⟩
theorem rule_de3dc0281809_75 (e : Evidence) :
    completed check_de3dc0281809_75 e = true ↔ e.sameMatter = true ∧ e.conditions check_de3dc0281809_75.scope = .yes ∧
    e.identity check_de3dc0281809_75.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_de3dc0281809_75.office check_de3dc0281809_75.task = .yes ∧
    e.recorded check_de3dc0281809_75.office check_de3dc0281809_75.task = .yes ∧ routeCheck check_de3dc0281809_75.route e = .yes :=
  completed_iff check_de3dc0281809_75 e
example : tests check_de3dc0281809_75 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
