import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第五条（节选）　市人民政府生态环境主管部门对本市行政区域内安肇新河流域水污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_f29a83a2fd30_5 : Rule :=
  ⟨"市人民政府生态环境主管部门", "市人民政府生态环境主管部门", "对本市行政区域内安肇新河流域水污染防治实施统一监督管理", .routine⟩
theorem rule_f29a83a2fd30_5 (e : Evidence) :
    completed check_f29a83a2fd30_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_f29a83a2fd30_5.scope = .yes ∧
    e.identity check_f29a83a2fd30_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f29a83a2fd30_5.office check_f29a83a2fd30_5.task = .yes ∧
    e.recorded check_f29a83a2fd30_5.office check_f29a83a2fd30_5.task = .yes ∧ routeCheck check_f29a83a2fd30_5.route e = .yes :=
  completed_iff check_f29a83a2fd30_5 e
example : tests check_f29a83a2fd30_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第四十九条（节选）　市、县物业行政主管部门制定并发布基本物业服务项目清单，明确服务内容和服务等级标准，供发展和改革行政主管部门定价、业主与物业服务人协商物业服务收费时参考。
指定主体实际经办的核对
-/
def check_cbae8a51b995_49 : Rule :=
  ⟨"市、县物业行政主管部门", "市、县物业行政主管部门", "制定并发布基本物业服务项目清单，明确服务内容和服务等级标准，供发展和改革行政主管部门定价、业主与物业服务人协商物业服务收费时参考", .routine⟩
theorem rule_cbae8a51b995_49 (e : Evidence) :
    completed check_cbae8a51b995_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_cbae8a51b995_49.scope = .yes ∧
    e.identity check_cbae8a51b995_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cbae8a51b995_49.office check_cbae8a51b995_49.task = .yes ∧
    e.recorded check_cbae8a51b995_49.office check_cbae8a51b995_49.task = .yes ∧ routeCheck check_cbae8a51b995_49.route e = .yes :=
  completed_iff check_cbae8a51b995_49 e
example : tests check_cbae8a51b995_49 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
