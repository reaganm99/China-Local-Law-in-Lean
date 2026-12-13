import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第五条（节选）　市住房和城乡建设主管部门负责全市物业管理活动的监督管理工作，按照国务院规定会同有关部门建立守信联合激励和失信联合惩戒机制，加强行业诚信管理，所需经费列入同级人民政府财政预算。
指定主体实际经办的核对
-/
def check_6ce3c5d2fad8_5 : Rule :=
  ⟨"市住房和城乡建设主管部门", "市住房和城乡建设主管部门", "负责全市物业管理活动的监督管理工作，按照国务院规定会同有关部门建立守信联合激励和失信联合惩戒机制，加强行业诚信管理，所需经费列入同级人民政府财政预算", .routine⟩
theorem rule_6ce3c5d2fad8_5 (e : Evidence) :
    completed check_6ce3c5d2fad8_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_6ce3c5d2fad8_5.scope = .yes ∧
    e.identity check_6ce3c5d2fad8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6ce3c5d2fad8_5.office check_6ce3c5d2fad8_5.task = .yes ∧
    e.recorded check_6ce3c5d2fad8_5.office check_6ce3c5d2fad8_5.task = .yes ∧ routeCheck check_6ce3c5d2fad8_5.route e = .yes :=
  completed_iff check_6ce3c5d2fad8_5 e
example : tests check_6ce3c5d2fad8_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第六条（节选）　拉萨市人民政府设立老城区保护机构，老城区保护机构为拉萨市人民政府派出机构，负责老城区保护和管理工作。
指定主体实际经办的核对
-/
def check_f03be32c6508_6 : Rule :=
  ⟨"拉萨市人民政府", "拉萨市人民政府", "设立老城区保护机构，老城区保护机构为拉萨市人民政府派出机构，负责老城区保护和管理工作", .routine⟩
theorem rule_f03be32c6508_6 (e : Evidence) :
    completed check_f03be32c6508_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_f03be32c6508_6.scope = .yes ∧
    e.identity check_f03be32c6508_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f03be32c6508_6.office check_f03be32c6508_6.task = .yes ∧
    e.recorded check_f03be32c6508_6.office check_f03be32c6508_6.task = .yes ∧ routeCheck check_f03be32c6508_6.route e = .yes :=
  completed_iff check_f03be32c6508_6 e
example : tests check_f03be32c6508_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
