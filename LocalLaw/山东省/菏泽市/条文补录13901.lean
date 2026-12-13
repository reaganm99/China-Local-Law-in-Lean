import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第五十四条（节选）　市人民代表大会常务委员会对地方性法规作出的解释与地方性法规具有同等效力。
指定主体实际经办的核对
-/
def check_fa0e2ee84748_54 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "对地方性法规作出的解释与地方性法规具有同等效力", .routine⟩
theorem rule_fa0e2ee84748_54 (e : Evidence) :
    completed check_fa0e2ee84748_54 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa0e2ee84748_54.scope = .yes ∧
    e.identity check_fa0e2ee84748_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa0e2ee84748_54.office check_fa0e2ee84748_54.task = .yes ∧
    e.recorded check_fa0e2ee84748_54.office check_fa0e2ee84748_54.task = .yes ∧ routeCheck check_fa0e2ee84748_54.route e = .yes :=
  completed_iff check_fa0e2ee84748_54 e
example : tests check_fa0e2ee84748_54 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第五十五条（节选）　市人民代表大会常务委员会设立地方立法研究服务基地、聘请专家顾问，注重发挥其作用和专业优势，为地方立法提供智力支持和咨询服务。
指定主体实际经办的核对
-/
def check_fa0e2ee84748_55 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "设立地方立法研究服务基地、聘请专家顾问，注重发挥其作用和专业优势，为地方立法提供智力支持和咨询服务", .routine⟩
theorem rule_fa0e2ee84748_55 (e : Evidence) :
    completed check_fa0e2ee84748_55 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa0e2ee84748_55.scope = .yes ∧
    e.identity check_fa0e2ee84748_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa0e2ee84748_55.office check_fa0e2ee84748_55.task = .yes ∧
    e.recorded check_fa0e2ee84748_55.office check_fa0e2ee84748_55.task = .yes ∧ routeCheck check_fa0e2ee84748_55.route e = .yes :=
  completed_iff check_fa0e2ee84748_55 e
example : tests check_fa0e2ee84748_55 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第二十七条（节选）　（四）民政部门负责对社区居民委员会指导、监督业主大会、业主委员会开展自治管理活动的监督。
指定主体实际经办的核对
-/
def check_1eda1e2d04f7_27 : Rule :=
  ⟨"（四）民政部门", "（四）民政部门", "负责对社区居民委员会指导、监督业主大会、业主委员会开展自治管理活动的监督", .routine⟩
theorem rule_1eda1e2d04f7_27 (e : Evidence) :
    completed check_1eda1e2d04f7_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_1eda1e2d04f7_27.scope = .yes ∧
    e.identity check_1eda1e2d04f7_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1eda1e2d04f7_27.office check_1eda1e2d04f7_27.task = .yes ∧
    e.recorded check_1eda1e2d04f7_27.office check_1eda1e2d04f7_27.task = .yes ∧ routeCheck check_1eda1e2d04f7_27.route e = .yes :=
  completed_iff check_1eda1e2d04f7_27 e
example : tests check_1eda1e2d04f7_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
