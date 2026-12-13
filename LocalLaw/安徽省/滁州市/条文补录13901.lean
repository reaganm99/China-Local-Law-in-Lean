import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第三十六条（节选）　有关部门在用地、规划、施工、验收、不动产登记等阶段，实行工程项目测绘一次委托、联合测绘、成果共享，避免重复测绘。
指定主体实际经办的核对
-/
def check_3a4a2cfe2c46_36 : Rule :=
  ⟨"有关部门", "有关部门", "在用地、规划、施工、验收、不动产登记等阶段，实行工程项目测绘一次委托、联合测绘、成果共享，避免重复测绘", .routine⟩
theorem rule_3a4a2cfe2c46_36 (e : Evidence) :
    completed check_3a4a2cfe2c46_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_3a4a2cfe2c46_36.scope = .yes ∧
    e.identity check_3a4a2cfe2c46_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3a4a2cfe2c46_36.office check_3a4a2cfe2c46_36.task = .yes ∧
    e.recorded check_3a4a2cfe2c46_36.office check_3a4a2cfe2c46_36.task = .yes ∧ routeCheck check_3a4a2cfe2c46_36.route e = .yes :=
  completed_iff check_3a4a2cfe2c46_36 e
example : tests check_3a4a2cfe2c46_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第十七条（节选）　科技部门会同企业定期发布光伏产业领域技术攻关目录，支持技术研发，推动技术创新，突破关键技术瓶颈，以技术优势扩大市场优势。
指定主体共同办理的核对
-/
def check_b70f48f99b83_17 : Rule :=
  ⟨"科技部门", "科技部门", "会同企业定期发布光伏产业领域技术攻关目录，支持技术研发，推动技术创新，突破关键技术瓶颈，以技术优势扩大市场优势", .coordination⟩
theorem rule_b70f48f99b83_17 (e : Evidence) :
    completed check_b70f48f99b83_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_b70f48f99b83_17.scope = .yes ∧
    e.identity check_b70f48f99b83_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b70f48f99b83_17.office check_b70f48f99b83_17.task = .yes ∧
    e.recorded check_b70f48f99b83_17.office check_b70f48f99b83_17.task = .yes ∧ routeCheck check_b70f48f99b83_17.route e = .yes :=
  completed_iff check_b70f48f99b83_17 e
example : tests check_b70f48f99b83_17 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
