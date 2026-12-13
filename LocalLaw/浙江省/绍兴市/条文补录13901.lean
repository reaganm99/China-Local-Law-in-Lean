import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第六条（节选）　生态环境主管部门对本辖区内的大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_94a8a79196ed_6 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本辖区内的大气污染防治实施统一监督管理", .routine⟩
theorem rule_94a8a79196ed_6 (e : Evidence) :
    completed check_94a8a79196ed_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_94a8a79196ed_6.scope = .yes ∧
    e.identity check_94a8a79196ed_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_94a8a79196ed_6.office check_94a8a79196ed_6.task = .yes ∧
    e.recorded check_94a8a79196ed_6.office check_94a8a79196ed_6.task = .yes ∧ routeCheck check_94a8a79196ed_6.route e = .yes :=
  completed_iff check_94a8a79196ed_6 e
example : tests check_94a8a79196ed_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第五条（节选）　市住房和城乡建设行政主管部门负责全市物业管理活动的监督管理和指导工作，开展物业管理信用评价，制定和推行业主大会议事规则、管理规约和临时管理规约、物业服务合同和前期物业服务合同、承接查验协议等示范文本，组织物业管理业务培训，指导物业服务行业协会工作，履行法律、法规规定的其他职责。
指定主体实际经办的核对
-/
def check_c234ef54cf3c_5 : Rule :=
  ⟨"市住房和城乡建设行政主管部门", "市住房和城乡建设行政主管部门", "负责全市物业管理活动的监督管理和指导工作，开展物业管理信用评价，制定和推行业主大会议事规则、管理规约和临时管理规约、物业服务合同和前期物业服务合同、承接查验协议等示范文本，组织物业管理业务培训，指导物业服务行业协会工作，履行法律、法规规定的其他职责", .routine⟩
theorem rule_c234ef54cf3c_5 (e : Evidence) :
    completed check_c234ef54cf3c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_c234ef54cf3c_5.scope = .yes ∧
    e.identity check_c234ef54cf3c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c234ef54cf3c_5.office check_c234ef54cf3c_5.task = .yes ∧
    e.recorded check_c234ef54cf3c_5.office check_c234ef54cf3c_5.task = .yes ∧ routeCheck check_c234ef54cf3c_5.route e = .yes :=
  completed_iff check_c234ef54cf3c_5 e
example : tests check_c234ef54cf3c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
