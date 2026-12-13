import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第六条（节选）　本市住房公积金实行市住房公积金管理委员会决策、市住房公积金管理中心运作、银行专户存储、财政监督的管理机制。
指定主体实际经办的核对
-/
def check_545467a8a381_6 : Rule :=
  ⟨"本市住房公积金实行市住房公积金管理委员会决策、市住房公积金管理中心运作、银行专户存储、财政", "本市住房公积金实行市住房公积金管理委员会决策、市住房公积金管理中心运作、银行专户存储、财政", "监督的管理机制", .routine⟩
theorem rule_545467a8a381_6 (e : Evidence) :
    completed check_545467a8a381_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_545467a8a381_6.scope = .yes ∧
    e.identity check_545467a8a381_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_545467a8a381_6.office check_545467a8a381_6.task = .yes ∧
    e.recorded check_545467a8a381_6.office check_545467a8a381_6.task = .yes ∧ routeCheck check_545467a8a381_6.route e = .yes :=
  completed_iff check_545467a8a381_6 e
example : tests check_545467a8a381_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第二十六条（节选）　市工业和信息化部门会同市交通运输部门建立健全智能网联汽车应用场景征集、发布机制，激发市场活力，促进应用场景推广。
指定主体共同办理的核对
-/
def check_2deb94a4c7e5_26 : Rule :=
  ⟨"市工业和信息化部门", "市工业和信息化部门", "会同市交通运输部门建立健全智能网联汽车应用场景征集、发布机制，激发市场活力，促进应用场景推广", .coordination⟩
theorem rule_2deb94a4c7e5_26 (e : Evidence) :
    completed check_2deb94a4c7e5_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_2deb94a4c7e5_26.scope = .yes ∧
    e.identity check_2deb94a4c7e5_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2deb94a4c7e5_26.office check_2deb94a4c7e5_26.task = .yes ∧
    e.recorded check_2deb94a4c7e5_26.office check_2deb94a4c7e5_26.task = .yes ∧ routeCheck check_2deb94a4c7e5_26.route e = .yes :=
  completed_iff check_2deb94a4c7e5_26 e
example : tests check_2deb94a4c7e5_26 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第四十九条（节选）　市精神文明建设指导机构对精神文明建设工作推动不力的区和单位给予批评或者通报。
指定主体实际经办的核对
-/
def check_11b3d906f18f_49 : Rule :=
  ⟨"市精神文明建设指导机构", "市精神文明建设指导机构", "对精神文明建设工作推动不力的区和单位给予批评或者通报", .routine⟩
theorem rule_11b3d906f18f_49 (e : Evidence) :
    completed check_11b3d906f18f_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_11b3d906f18f_49.scope = .yes ∧
    e.identity check_11b3d906f18f_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_11b3d906f18f_49.office check_11b3d906f18f_49.task = .yes ∧
    e.recorded check_11b3d906f18f_49.office check_11b3d906f18f_49.task = .yes ∧ routeCheck check_11b3d906f18f_49.route e = .yes :=
  completed_iff check_11b3d906f18f_49 e
example : tests check_11b3d906f18f_49 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
