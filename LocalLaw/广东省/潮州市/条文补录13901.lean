import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第五条（节选）　市生态环境主管部门对凤凰山区域生态环境保护工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_fcdadaa00a97_5 : Rule :=
  ⟨"市生态环境主管部门", "市生态环境主管部门", "对凤凰山区域生态环境保护工作实施统一监督管理", .routine⟩
theorem rule_fcdadaa00a97_5 (e : Evidence) :
    completed check_fcdadaa00a97_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_fcdadaa00a97_5.scope = .yes ∧
    e.identity check_fcdadaa00a97_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fcdadaa00a97_5.office check_fcdadaa00a97_5.task = .yes ∧
    e.recorded check_fcdadaa00a97_5.office check_fcdadaa00a97_5.task = .yes ∧ routeCheck check_fcdadaa00a97_5.route e = .yes :=
  completed_iff check_fcdadaa00a97_5 e
example : tests check_fcdadaa00a97_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第七十四条（节选）　市人民代表大会常务委员会有关工作委员会根据省人大常委会的部署，支持和指导省人大常委会基层立法联系点开展工作。
指定主体实际经办的核对
-/
def check_03071e0ac407_74 : Rule :=
  ⟨"市人民代表大会常务委员会有关工作委员会", "市人民代表大会常务委员会有关工作委员会", "根据省人大常委会的部署，支持和指导省人大常委会基层立法联系点开展工作", .routine⟩
theorem rule_03071e0ac407_74 (e : Evidence) :
    completed check_03071e0ac407_74 e = true ↔ e.sameMatter = true ∧ e.conditions check_03071e0ac407_74.scope = .yes ∧
    e.identity check_03071e0ac407_74.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_03071e0ac407_74.office check_03071e0ac407_74.task = .yes ∧
    e.recorded check_03071e0ac407_74.office check_03071e0ac407_74.task = .yes ∧ routeCheck check_03071e0ac407_74.route e = .yes :=
  completed_iff check_03071e0ac407_74 e
example : tests check_03071e0ac407_74 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
