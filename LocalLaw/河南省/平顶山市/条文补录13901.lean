import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第三条（节选）　规划区的具体范围由各级人民政府在组织编制的城市总体规划、镇总体规划、乡规划和村庄规划中，根据城乡经济社会发展水平和统筹城乡发展的需要划定。
指定主体实际经办的核对
-/
def check_fc9e81568cf3_3 : Rule :=
  ⟨"规划区的具体范围由", "各级人民政府", "在组织编制的城市总体规划、镇总体规划、乡规划和村庄规划中，根据城乡经济社会发展水平和统筹城乡发展的需要划定", .routine⟩
theorem rule_fc9e81568cf3_3 (e : Evidence) :
    completed check_fc9e81568cf3_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_fc9e81568cf3_3.scope = .yes ∧
    e.identity check_fc9e81568cf3_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fc9e81568cf3_3.office check_fc9e81568cf3_3.task = .yes ∧
    e.recorded check_fc9e81568cf3_3.office check_fc9e81568cf3_3.task = .yes ∧ routeCheck check_fc9e81568cf3_3.route e = .yes :=
  completed_iff check_fc9e81568cf3_3 e
example : tests check_fc9e81568cf3_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第二十一条（节选）　县（市）、石龙区之间需要开通公共汽车客运线路的，由途经地人民政府协调解决，并将确定的线路方案报送市交通运输主管部门。
指定主体实际经办的核对
-/
def check_010104d99d63_21 : Rule :=
  ⟨"县（市）、石龙区之间需要开通公共汽车客运线路的，由", "途经地人民政府", "协调解决，并将确定的线路方案报送市交通运输主管部门", .routine⟩
theorem rule_010104d99d63_21 (e : Evidence) :
    completed check_010104d99d63_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_010104d99d63_21.scope = .yes ∧
    e.identity check_010104d99d63_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_010104d99d63_21.office check_010104d99d63_21.task = .yes ∧
    e.recorded check_010104d99d63_21.office check_010104d99d63_21.task = .yes ∧ routeCheck check_010104d99d63_21.route e = .yes :=
  completed_iff check_010104d99d63_21 e
example : tests check_010104d99d63_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
