import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第五条（节选）　开封市历史文化名城保护专家委员会对开封古城保护规划、保护名录、建设管理等重大事项进行论证和评审，提出决策建议。
指定主体实际经办的核对
-/
def check_fdace2a45291_5 : Rule :=
  ⟨"开封市历史文化名城保护专家委员会", "开封市历史文化名城保护专家委员会", "对开封古城保护规划、保护名录、建设管理等重大事项进行论证和评审，提出决策建议", .routine⟩
theorem rule_fdace2a45291_5 (e : Evidence) :
    completed check_fdace2a45291_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_fdace2a45291_5.scope = .yes ∧
    e.identity check_fdace2a45291_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fdace2a45291_5.office check_fdace2a45291_5.task = .yes ∧
    e.recorded check_fdace2a45291_5.office check_fdace2a45291_5.task = .yes ∧ routeCheck check_fdace2a45291_5.route e = .yes :=
  completed_iff check_fdace2a45291_5 e
example : tests check_fdace2a45291_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第二十五条（节选）　市人民政府政务信息管理部门组织实施覆盖全部政务服务事项、被评价对象、服务渠道的政务服务“好差评”制度。
指定主体实际经办的核对
-/
def check_d65569935e14_25 : Rule :=
  ⟨"市人民政府政务信息管理部门", "市人民政府政务信息管理部门", "组织实施覆盖全部政务服务事项、被评价对象、服务渠道的政务服务“好差评”制度", .routine⟩
theorem rule_d65569935e14_25 (e : Evidence) :
    completed check_d65569935e14_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_d65569935e14_25.scope = .yes ∧
    e.identity check_d65569935e14_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d65569935e14_25.office check_d65569935e14_25.task = .yes ∧
    e.recorded check_d65569935e14_25.office check_d65569935e14_25.task = .yes ∧ routeCheck check_d65569935e14_25.route e = .yes :=
  completed_iff check_d65569935e14_25 e
example : tests check_d65569935e14_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第六条（节选）　生态环境主管部门对本行政区域内扬尘污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_c89daa6b24a1_6 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域内扬尘污染防治实施统一监督管理", .routine⟩
theorem rule_c89daa6b24a1_6 (e : Evidence) :
    completed check_c89daa6b24a1_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_c89daa6b24a1_6.scope = .yes ∧
    e.identity check_c89daa6b24a1_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c89daa6b24a1_6.office check_c89daa6b24a1_6.task = .yes ∧
    e.recorded check_c89daa6b24a1_6.office check_c89daa6b24a1_6.task = .yes ∧ routeCheck check_c89daa6b24a1_6.route e = .yes :=
  completed_iff check_c89daa6b24a1_6 e
example : tests check_c89daa6b24a1_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
