import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第四条（节选）　设区的市、县（市、区）交通运输主管部门按照职责权限，负责本行政区域内民用航空有关管理和服务工作。
指定主体实际经办的核对
-/
def check_a1ecc1898a52_4 : Rule :=
  ⟨"设区的市、县（市、区）交通运输主管部门", "设区的市、县（市、区）交通运输主管部门", "按照职责权限，负责本行政区域内民用航空有关管理和服务工作", .routine⟩
theorem rule_a1ecc1898a52_4 (e : Evidence) :
    completed check_a1ecc1898a52_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_a1ecc1898a52_4.scope = .yes ∧
    e.identity check_a1ecc1898a52_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a1ecc1898a52_4.office check_a1ecc1898a52_4.task = .yes ∧
    e.recorded check_a1ecc1898a52_4.office check_a1ecc1898a52_4.task = .yes ∧ routeCheck check_a1ecc1898a52_4.route e = .yes :=
  completed_iff check_a1ecc1898a52_4 e
example : tests check_a1ecc1898a52_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
