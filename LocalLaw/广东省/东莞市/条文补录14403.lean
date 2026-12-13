import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第二十三条（节选）　鼓励并支持村民委员会、居民委员会等基层群众自治组织和物业服务人在出租屋安全秩序维护与文明行为促进的工作中依法发挥指导、协调作用。
指定主体实际经办的核对
-/
def check_c6ed0a405891_23 : Rule :=
  ⟨"鼓励并支持村民委员会、居民委员会等基层群众自治组织和物业服务人", "鼓励并支持村民委员会、居民委员会等基层群众自治组织和物业服务人", "在出租屋安全秩序维护与文明行为促进的工作中依法发挥指导、协调作用", .routine⟩
theorem rule_c6ed0a405891_23 (e : Evidence) :
    completed check_c6ed0a405891_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_c6ed0a405891_23.scope = .yes ∧
    e.identity check_c6ed0a405891_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c6ed0a405891_23.office check_c6ed0a405891_23.task = .yes ∧
    e.recorded check_c6ed0a405891_23.office check_c6ed0a405891_23.task = .yes ∧ routeCheck check_c6ed0a405891_23.route e = .yes :=
  completed_iff check_c6ed0a405891_23 e
example : tests check_c6ed0a405891_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
