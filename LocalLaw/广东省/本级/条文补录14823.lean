import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第四十四条（节选）　登记机关依法对申请材料是否齐全、是否符合法定形式进行审查。
指定主体实际经办的核对
-/
def check_9722add26f57_44 : Rule :=
  ⟨"登记机关", "登记机关", "依法对申请材料是否齐全、是否符合法定形式进行审查", .routine⟩
theorem rule_9722add26f57_44 (e : Evidence) :
    completed check_9722add26f57_44 e = true ↔ e.sameMatter = true ∧ e.conditions check_9722add26f57_44.scope = .yes ∧
    e.identity check_9722add26f57_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9722add26f57_44.office check_9722add26f57_44.task = .yes ∧
    e.recorded check_9722add26f57_44.office check_9722add26f57_44.task = .yes ∧ routeCheck check_9722add26f57_44.route e = .yes :=
  completed_iff check_9722add26f57_44 e
example : tests check_9722add26f57_44 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第十一条（节选）　鼓励师范专业毕业生到边远山区和贫困地区乡村任教，并给予优惠政策，具体办法由当地人民政府制定。
指定主体实际经办的核对
-/
def check_af53c6979373_11 : Rule :=
  ⟨"鼓励师范专业毕业生到边远山区和贫困地区乡村任教，并给予优惠政策，具体办法由", "当地人民政府", "制定", .routine⟩
theorem rule_af53c6979373_11 (e : Evidence) :
    completed check_af53c6979373_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_af53c6979373_11.scope = .yes ∧
    e.identity check_af53c6979373_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_af53c6979373_11.office check_af53c6979373_11.task = .yes ∧
    e.recorded check_af53c6979373_11.office check_af53c6979373_11.task = .yes ∧ routeCheck check_af53c6979373_11.route e = .yes :=
  completed_iff check_af53c6979373_11 e
example : tests check_af53c6979373_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
