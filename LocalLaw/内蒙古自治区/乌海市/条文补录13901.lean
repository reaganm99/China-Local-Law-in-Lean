import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第五十一条（节选）　市人民代表大会及其常务委员会制定的地方性法规的解释权属于常务委员会。
指定主体实际经办的核对
-/
def check_41f2a22450c3_51 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "制定的地方性法规的解释权属于常务委员会", .routine⟩
theorem rule_41f2a22450c3_51 (e : Evidence) :
    completed check_41f2a22450c3_51 e = true ↔ e.sameMatter = true ∧ e.conditions check_41f2a22450c3_51.scope = .yes ∧
    e.identity check_41f2a22450c3_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_41f2a22450c3_51.office check_41f2a22450c3_51.task = .yes ∧
    e.recorded check_41f2a22450c3_51.office check_41f2a22450c3_51.task = .yes ∧ routeCheck check_41f2a22450c3_51.route e = .yes :=
  completed_iff check_41f2a22450c3_51 e
example : tests check_41f2a22450c3_51 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第五条（节选）　市人民政府领导全市城市综合管理工作，确定住房和城乡建设及有关行政主管部门的工作职责，建立健全综合协调机制，研究解决城市综合管理中的重大问题。
指定主体实际经办的核对
-/
def check_86381279d0c8_5 : Rule :=
  ⟨"市人民政府", "市人民政府", "领导全市城市综合管理工作，确定住房和城乡建设及有关行政主管部门的工作职责，建立健全综合协调机制，研究解决城市综合管理中的重大问题", .routine⟩
theorem rule_86381279d0c8_5 (e : Evidence) :
    completed check_86381279d0c8_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_86381279d0c8_5.scope = .yes ∧
    e.identity check_86381279d0c8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_86381279d0c8_5.office check_86381279d0c8_5.task = .yes ∧
    e.recorded check_86381279d0c8_5.office check_86381279d0c8_5.task = .yes ∧ routeCheck check_86381279d0c8_5.route e = .yes :=
  completed_iff check_86381279d0c8_5 e
example : tests check_86381279d0c8_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第十六条（节选）　区人民政府根据矿山综合治理需要和财力状况，统筹使用本级资金，用于治理历史遗留无责任主体矿山。
指定主体实际经办的核对
-/
def check_57ba10c74ad3_16 : Rule :=
  ⟨"区人民政府", "区人民政府", "根据矿山综合治理需要和财力状况，统筹使用本级资金，用于治理历史遗留无责任主体矿山", .routine⟩
theorem rule_57ba10c74ad3_16 (e : Evidence) :
    completed check_57ba10c74ad3_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_57ba10c74ad3_16.scope = .yes ∧
    e.identity check_57ba10c74ad3_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_57ba10c74ad3_16.office check_57ba10c74ad3_16.task = .yes ∧
    e.recorded check_57ba10c74ad3_16.office check_57ba10c74ad3_16.task = .yes ∧ routeCheck check_57ba10c74ad3_16.route e = .yes :=
  completed_iff check_57ba10c74ad3_16 e
example : tests check_57ba10c74ad3_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
