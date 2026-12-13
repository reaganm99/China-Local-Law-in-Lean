import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第七条（节选）　樟江流域内县级人民政府根据樟江流域保护综合规划，编制本行政区域内樟江流域区域保护规划。
指定主体实际经办的核对
-/
def check_8afa5423811a_7 : Rule :=
  ⟨"樟江流域内县级人民政府", "樟江流域内县级人民政府", "根据樟江流域保护综合规划，编制本行政区域内樟江流域区域保护规划", .routine⟩
theorem rule_8afa5423811a_7 (e : Evidence) :
    completed check_8afa5423811a_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_8afa5423811a_7.scope = .yes ∧
    e.identity check_8afa5423811a_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8afa5423811a_7.office check_8afa5423811a_7.task = .yes ∧
    e.recorded check_8afa5423811a_7.office check_8afa5423811a_7.task = .yes ∧ routeCheck check_8afa5423811a_7.route e = .yes :=
  completed_iff check_8afa5423811a_7 e
example : tests check_8afa5423811a_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第十九条（节选）　城镇规划的临河界限，由樟江流域内县级人民政府水行政主管部门会同城乡规划等有关部门确定。
指定主体共同办理的核对
-/
def check_8afa5423811a_19 : Rule :=
  ⟨"城镇规划的临河界限，由", "樟江流域内县级人民政府水行政主管部门", "会同城乡规划等有关部门确定", .coordination⟩
theorem rule_8afa5423811a_19 (e : Evidence) :
    completed check_8afa5423811a_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_8afa5423811a_19.scope = .yes ∧
    e.identity check_8afa5423811a_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8afa5423811a_19.office check_8afa5423811a_19.task = .yes ∧
    e.recorded check_8afa5423811a_19.office check_8afa5423811a_19.task = .yes ∧ routeCheck check_8afa5423811a_19.route e = .yes :=
  completed_iff check_8afa5423811a_19 e
example : tests check_8afa5423811a_19 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第六条（节选）　自治州和相关的县级人民政府文化主管部门负责水书文化保护管理工作。
指定主体实际经办的核对
-/
def check_73beec086c2f_6 : Rule :=
  ⟨"自治州和相关的县级人民政府文化主管部门", "自治州和相关的县级人民政府文化主管部门", "负责水书文化保护管理工作", .routine⟩
theorem rule_73beec086c2f_6 (e : Evidence) :
    completed check_73beec086c2f_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_73beec086c2f_6.scope = .yes ∧
    e.identity check_73beec086c2f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_73beec086c2f_6.office check_73beec086c2f_6.task = .yes ∧
    e.recorded check_73beec086c2f_6.office check_73beec086c2f_6.task = .yes ∧ routeCheck check_73beec086c2f_6.route e = .yes :=
  completed_iff check_73beec086c2f_6 e
example : tests check_73beec086c2f_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第十七条（节选）　自治州和相关的县级人民政府文化主管部门依法开展水书文化代表性项目的代表性传承人的确认工作。
指定主体实际经办的核对
-/
def check_73beec086c2f_17 : Rule :=
  ⟨"自治州和相关的县级人民政府文化主管部门", "自治州和相关的县级人民政府文化主管部门", "依法开展水书文化代表性项目的代表性传承人的确认工作", .routine⟩
theorem rule_73beec086c2f_17 (e : Evidence) :
    completed check_73beec086c2f_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_73beec086c2f_17.scope = .yes ∧
    e.identity check_73beec086c2f_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_73beec086c2f_17.office check_73beec086c2f_17.task = .yes ∧
    e.recorded check_73beec086c2f_17.office check_73beec086c2f_17.task = .yes ∧ routeCheck check_73beec086c2f_17.route e = .yes :=
  completed_iff check_73beec086c2f_17 e
example : tests check_73beec086c2f_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第二十三条（节选）　鼓励民间组织或者个人建设的各类水书文化藏馆纳入政府管理范围，享受政府补贴。
指定主体实际经办的核对
-/
def check_73beec086c2f_23 : Rule :=
  ⟨"鼓励民间组织或者个人建设的各类水书文化藏馆纳入政府", "鼓励民间组织或者个人建设的各类水书文化藏馆纳入政府", "管理范围，享受政府补贴", .routine⟩
theorem rule_73beec086c2f_23 (e : Evidence) :
    completed check_73beec086c2f_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_73beec086c2f_23.scope = .yes ∧
    e.identity check_73beec086c2f_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_73beec086c2f_23.office check_73beec086c2f_23.task = .yes ∧
    e.recorded check_73beec086c2f_23.office check_73beec086c2f_23.task = .yes ∧ routeCheck check_73beec086c2f_23.route e = .yes :=
  completed_iff check_73beec086c2f_23 e
example : tests check_73beec086c2f_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第九条（节选）　县级人民政府对保护涟江流域生态环境作出突出贡献的给予奖励。
指定主体实际经办的核对
-/
def check_045539edf29e_9 : Rule :=
  ⟨"县级人民政府", "县级人民政府", "对保护涟江流域生态环境作出突出贡献的给予奖励", .routine⟩
theorem rule_045539edf29e_9 (e : Evidence) :
    completed check_045539edf29e_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_045539edf29e_9.scope = .yes ∧
    e.identity check_045539edf29e_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_045539edf29e_9.office check_045539edf29e_9.task = .yes ∧
    e.recorded check_045539edf29e_9.office check_045539edf29e_9.task = .yes ∧ routeCheck check_045539edf29e_9.route e = .yes :=
  completed_iff check_045539edf29e_9 e
example : tests check_045539edf29e_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第二十二条（节选）　自治州人民政府对涟江流域内水环境质量负总责，涟江流域内县级人民政府对本行政区域的水环境质量具体负责。
指定主体实际经办的核对
-/
def check_045539edf29e_22 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "对涟江流域内水环境质量负总责，涟江流域内县级人民政府对本行政区域的水环境质量具体负责", .routine⟩
theorem rule_045539edf29e_22 (e : Evidence) :
    completed check_045539edf29e_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_045539edf29e_22.scope = .yes ∧
    e.identity check_045539edf29e_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_045539edf29e_22.office check_045539edf29e_22.task = .yes ∧
    e.recorded check_045539edf29e_22.office check_045539edf29e_22.task = .yes ∧ routeCheck check_045539edf29e_22.route e = .yes :=
  completed_iff check_045539edf29e_22 e
example : tests check_045539edf29e_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
