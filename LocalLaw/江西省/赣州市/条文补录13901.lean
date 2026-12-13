import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第五条（节选）　（四）林业主管部门负责饮用水水源涵养林、湿地和相关植被的监督管理。
指定主体实际经办的核对
-/
def check_a65a7667c67c_5 : Rule :=
  ⟨"（四）林业主管部门", "（四）林业主管部门", "负责饮用水水源涵养林、湿地和相关植被的监督管理", .routine⟩
theorem rule_a65a7667c67c_5 (e : Evidence) :
    completed check_a65a7667c67c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a65a7667c67c_5.scope = .yes ∧
    e.identity check_a65a7667c67c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a65a7667c67c_5.office check_a65a7667c67c_5.task = .yes ∧
    e.recorded check_a65a7667c67c_5.office check_a65a7667c67c_5.task = .yes ∧ routeCheck check_a65a7667c67c_5.route e = .yes :=
  completed_iff check_a65a7667c67c_5 e
example : tests check_a65a7667c67c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第六条（节选）　村（居）民委员会协助人民政府和有关主管部门依法做好饮用水水源保护工作，以村规民约或者居民公约等形式对村（居）民保护饮用水水源的义务作出约定，落实保护措施。
指定主体实际经办的核对
-/
def check_a65a7667c67c_6 : Rule :=
  ⟨"村（居）民委员会协助人民政府和有关主管部门", "村（居）民委员会协助人民政府和有关主管部门", "依法做好饮用水水源保护工作，以村规民约或者居民公约等形式对村（居）民保护饮用水水源的义务作出约定，落实保护措施", .routine⟩
theorem rule_a65a7667c67c_6 (e : Evidence) :
    completed check_a65a7667c67c_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_a65a7667c67c_6.scope = .yes ∧
    e.identity check_a65a7667c67c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a65a7667c67c_6.office check_a65a7667c67c_6.task = .yes ∧
    e.recorded check_a65a7667c67c_6.office check_a65a7667c67c_6.task = .yes ∧ routeCheck check_a65a7667c67c_6.route e = .yes :=
  completed_iff check_a65a7667c67c_6 e
example : tests check_a65a7667c67c_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
