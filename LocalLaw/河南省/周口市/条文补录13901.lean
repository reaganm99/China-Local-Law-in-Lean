import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第五条（节选）　市人民政府生态环境主管部门对大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_d287388a737c_5 : Rule :=
  ⟨"市人民政府生态环境主管部门", "市人民政府生态环境主管部门", "对大气污染防治实施统一监督管理", .routine⟩
theorem rule_d287388a737c_5 (e : Evidence) :
    completed check_d287388a737c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_d287388a737c_5.scope = .yes ∧
    e.identity check_d287388a737c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d287388a737c_5.office check_d287388a737c_5.task = .yes ∧
    e.recorded check_d287388a737c_5.office check_d287388a737c_5.task = .yes ∧ routeCheck check_d287388a737c_5.route e = .yes :=
  completed_iff check_d287388a737c_5 e
example : tests check_d287388a737c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第十五条（节选）　县（市、区）人民政府根据市人民政府煤炭消费总量控制规划和削减目标，组织制定并实施本行政区域煤炭消费总量控制方案。
指定主体实际经办的核对
-/
def check_d287388a737c_15 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "根据市人民政府煤炭消费总量控制规划和削减目标，组织制定并实施本行政区域煤炭消费总量控制方案", .routine⟩
theorem rule_d287388a737c_15 (e : Evidence) :
    completed check_d287388a737c_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_d287388a737c_15.scope = .yes ∧
    e.identity check_d287388a737c_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d287388a737c_15.office check_d287388a737c_15.task = .yes ∧
    e.recorded check_d287388a737c_15.office check_d287388a737c_15.task = .yes ∧ routeCheck check_d287388a737c_15.route e = .yes :=
  completed_iff check_d287388a737c_15 e
example : tests check_d287388a737c_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第三十六条（节选）　具体办法由市人民政府制定。
指定主体实际经办的核对
-/
def check_d287388a737c_36 : Rule :=
  ⟨"具体办法由", "市人民政府", "制定", .routine⟩
theorem rule_d287388a737c_36 (e : Evidence) :
    completed check_d287388a737c_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_d287388a737c_36.scope = .yes ∧
    e.identity check_d287388a737c_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d287388a737c_36.office check_d287388a737c_36.task = .yes ∧
    e.recorded check_d287388a737c_36.office check_d287388a737c_36.task = .yes ∧ routeCheck check_d287388a737c_36.route e = .yes :=
  completed_iff check_d287388a737c_36 e
example : tests check_d287388a737c_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第十九条（节选）　水行政主管部门对纳入取水许可管理的用水户和达到规定用水规模的用水单位实行计划用水管理，根据本行政区域年度用水总量控制指标、用水定额和用水单位的用水记录、区域用水总量控制指标等因素，核定该用水单位的年度用水计划。
指定主体实际经办的核对
-/
def check_15da487a9699_19 : Rule :=
  ⟨"水行政主管部门", "水行政主管部门", "对纳入取水许可管理的用水户和达到规定用水规模的用水单位实行计划用水管理，根据本行政区域年度用水总量控制指标、用水定额和用水单位的用水记录、区域用水总量控制指标等因素，核定该用水单位的年度用水计划", .routine⟩
theorem rule_15da487a9699_19 (e : Evidence) :
    completed check_15da487a9699_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_15da487a9699_19.scope = .yes ∧
    e.identity check_15da487a9699_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_15da487a9699_19.office check_15da487a9699_19.task = .yes ∧
    e.recorded check_15da487a9699_19.office check_15da487a9699_19.task = .yes ∧ routeCheck check_15da487a9699_19.route e = .yes :=
  completed_iff check_15da487a9699_19 e
example : tests check_15da487a9699_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
