import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第五十条（节选）　常务委员会对地方性法规、自治条例和单行条例的解释与原法规具有同等效力。
指定主体实际经办的核对
-/
def check_5618bb46c001_50 : Rule :=
  ⟨"常务委员会", "常务委员会", "对地方性法规、自治条例和单行条例的解释与原法规具有同等效力", .routine⟩
theorem rule_5618bb46c001_50 (e : Evidence) :
    completed check_5618bb46c001_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_5618bb46c001_50.scope = .yes ∧
    e.identity check_5618bb46c001_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5618bb46c001_50.office check_5618bb46c001_50.task = .yes ∧
    e.recorded check_5618bb46c001_50.office check_5618bb46c001_50.task = .yes ∧ routeCheck check_5618bb46c001_50.route e = .yes :=
  completed_iff check_5618bb46c001_50 e
example : tests check_5618bb46c001_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第十六条（节选）　主席团主持自治州人民代表大会会议，每次会议主席团人数不超过自治州人民代表大会代表总数的百分之十五。
指定主体实际经办的核对
-/
def check_6c7a4130b23d_16 : Rule :=
  ⟨"主席团", "主席团", "主持自治州人民代表大会会议，每次会议主席团人数不超过自治州人民代表大会代表总数的百分之十五", .routine⟩
theorem rule_6c7a4130b23d_16 (e : Evidence) :
    completed check_6c7a4130b23d_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_6c7a4130b23d_16.scope = .yes ∧
    e.identity check_6c7a4130b23d_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6c7a4130b23d_16.office check_6c7a4130b23d_16.task = .yes ∧
    e.recorded check_6c7a4130b23d_16.office check_6c7a4130b23d_16.task = .yes ∧ routeCheck check_6c7a4130b23d_16.route e = .yes :=
  completed_iff check_6c7a4130b23d_16 e
example : tests check_6c7a4130b23d_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
