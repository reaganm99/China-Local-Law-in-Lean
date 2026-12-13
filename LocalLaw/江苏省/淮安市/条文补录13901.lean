import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第三条（节选）　养犬管理实行养犬人自律、政府依法监管、基层组织参与、社会公众监督相结合的原则。
指定主体实际经办的核对
-/
def check_325438a1a8eb_3 : Rule :=
  ⟨"养犬管理实行养犬人自律、政府", "养犬管理实行养犬人自律、政府", "依法监管、基层组织参与、社会公众监督相结合的原则", .routine⟩
theorem rule_325438a1a8eb_3 (e : Evidence) :
    completed check_325438a1a8eb_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_325438a1a8eb_3.scope = .yes ∧
    e.identity check_325438a1a8eb_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_325438a1a8eb_3.office check_325438a1a8eb_3.task = .yes ∧
    e.recorded check_325438a1a8eb_3.office check_325438a1a8eb_3.task = .yes ∧ routeCheck check_325438a1a8eb_3.route e = .yes :=
  completed_iff check_325438a1a8eb_3 e
example : tests check_325438a1a8eb_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第四条（节选）　市、县（区）人民政府对本行政区域内的湿地保护负责，将湿地保护纳入国民经济和社会发展规划，加大湿地保护投入，加强湿地保护协调工作，研究解决湿地保护工作中的重大问题，并将开展湿地保护工作所需经费按照事权划分原则列入本级财政预算。
指定主体实际经办的核对
-/
def check_bfc91567ae57_4 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "对本行政区域内的湿地保护负责，将湿地保护纳入国民经济和社会发展规划，加大湿地保护投入，加强湿地保护协调工作，研究解决湿地保护工作中的重大问题，并将开展湿地保护工作所需经费按照事权划分原则列入本级财政预算", .routine⟩
theorem rule_bfc91567ae57_4 (e : Evidence) :
    completed check_bfc91567ae57_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_bfc91567ae57_4.scope = .yes ∧
    e.identity check_bfc91567ae57_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bfc91567ae57_4.office check_bfc91567ae57_4.task = .yes ∧
    e.recorded check_bfc91567ae57_4.office check_bfc91567ae57_4.task = .yes ∧ routeCheck check_bfc91567ae57_4.route e = .yes :=
  completed_iff check_bfc91567ae57_4 e
example : tests check_bfc91567ae57_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第二十八条（节选）　（二）财政部门会同自然资源部门根据湿地保护规划，研究制定湿地保护投入政策。
指定主体共同办理的核对
-/
def check_bfc91567ae57_28 : Rule :=
  ⟨"（二）财政部门", "（二）财政部门", "会同自然资源部门根据湿地保护规划，研究制定湿地保护投入政策", .coordination⟩
theorem rule_bfc91567ae57_28 (e : Evidence) :
    completed check_bfc91567ae57_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_bfc91567ae57_28.scope = .yes ∧
    e.identity check_bfc91567ae57_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bfc91567ae57_28.office check_bfc91567ae57_28.task = .yes ∧
    e.recorded check_bfc91567ae57_28.office check_bfc91567ae57_28.task = .yes ∧ routeCheck check_bfc91567ae57_28.route e = .yes :=
  completed_iff check_bfc91567ae57_28 e
example : tests check_bfc91567ae57_28 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
