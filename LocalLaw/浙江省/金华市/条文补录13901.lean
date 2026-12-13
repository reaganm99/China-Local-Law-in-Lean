import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第二十三条（节选）　市人力资源和社会保障部门会同行业主管部门授权具备条件的企业开展职称自主评审和人才职业技能等级自主认定。
指定主体共同办理的核对
-/
def check_c1dca7bc2f89_23 : Rule :=
  ⟨"市人力资源和社会保障部门", "市人力资源和社会保障部门", "会同行业主管部门授权具备条件的企业开展职称自主评审和人才职业技能等级自主认定", .coordination⟩
theorem rule_c1dca7bc2f89_23 (e : Evidence) :
    completed check_c1dca7bc2f89_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_c1dca7bc2f89_23.scope = .yes ∧
    e.identity check_c1dca7bc2f89_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c1dca7bc2f89_23.office check_c1dca7bc2f89_23.task = .yes ∧
    e.recorded check_c1dca7bc2f89_23.office check_c1dca7bc2f89_23.task = .yes ∧ routeCheck check_c1dca7bc2f89_23.route e = .yes :=
  completed_iff check_c1dca7bc2f89_23 e
example : tests check_c1dca7bc2f89_23 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第四条（节选）　生态环境主管部门对本行政区域内的大气污染防治实施统一监督管理，加强专业培训和指导。
指定主体实际经办的核对
-/
def check_ff0cf2901f4f_4 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域内的大气污染防治实施统一监督管理，加强专业培训和指导", .routine⟩
theorem rule_ff0cf2901f4f_4 (e : Evidence) :
    completed check_ff0cf2901f4f_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_ff0cf2901f4f_4.scope = .yes ∧
    e.identity check_ff0cf2901f4f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ff0cf2901f4f_4.office check_ff0cf2901f4f_4.task = .yes ∧
    e.recorded check_ff0cf2901f4f_4.office check_ff0cf2901f4f_4.task = .yes ∧ routeCheck check_ff0cf2901f4f_4.route e = .yes :=
  completed_iff check_ff0cf2901f4f_4 e
example : tests check_ff0cf2901f4f_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第六条（节选）　红色资源保护利用联席会议负责统筹、指导、协调、推动红色资源保护利用工作，研究解决重大问题。
指定主体实际经办的核对
-/
def check_c75a32c3a4b7_6 : Rule :=
  ⟨"红色资源保护利用联席会议", "红色资源保护利用联席会议", "负责统筹、指导、协调、推动红色资源保护利用工作，研究解决重大问题", .routine⟩
theorem rule_c75a32c3a4b7_6 (e : Evidence) :
    completed check_c75a32c3a4b7_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_c75a32c3a4b7_6.scope = .yes ∧
    e.identity check_c75a32c3a4b7_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c75a32c3a4b7_6.office check_c75a32c3a4b7_6.task = .yes ∧
    e.recorded check_c75a32c3a4b7_6.office check_c75a32c3a4b7_6.task = .yes ∧ routeCheck check_c75a32c3a4b7_6.route e = .yes :=
  completed_iff check_c75a32c3a4b7_6 e
example : tests check_c75a32c3a4b7_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
