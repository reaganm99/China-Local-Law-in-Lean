import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第五条（节选）　市生态环境主管部门对本行政区域内的大气污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_0af3265117b0_5 : Rule :=
  ⟨"市生态环境主管部门", "市生态环境主管部门", "对本行政区域内的大气污染防治工作实施统一监督管理", .routine⟩
theorem rule_0af3265117b0_5 (e : Evidence) :
    completed check_0af3265117b0_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_0af3265117b0_5.scope = .yes ∧
    e.identity check_0af3265117b0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0af3265117b0_5.office check_0af3265117b0_5.task = .yes ∧
    e.recorded check_0af3265117b0_5.office check_0af3265117b0_5.task = .yes ∧ routeCheck check_0af3265117b0_5.route e = .yes :=
  completed_iff check_0af3265117b0_5 e
example : tests check_0af3265117b0_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第十一条（节选）　市人民政府根据省人民政府下达的重点大气污染物排放总量控制指标，结合经济社会发展水平、环境质量状况、产业结构，制定全市削减计划。
指定主体实际经办的核对
-/
def check_0af3265117b0_11 : Rule :=
  ⟨"市人民政府", "市人民政府", "根据省人民政府下达的重点大气污染物排放总量控制指标，结合经济社会发展水平、环境质量状况、产业结构，制定全市削减计划", .routine⟩
theorem rule_0af3265117b0_11 (e : Evidence) :
    completed check_0af3265117b0_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_0af3265117b0_11.scope = .yes ∧
    e.identity check_0af3265117b0_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0af3265117b0_11.office check_0af3265117b0_11.task = .yes ∧
    e.recorded check_0af3265117b0_11.office check_0af3265117b0_11.task = .yes ∧ routeCheck check_0af3265117b0_11.route e = .yes :=
  completed_iff check_0af3265117b0_11 e
example : tests check_0af3265117b0_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第十六条（节选）　市、县（区）文化和旅游主管部门根据非物质文化遗产代表性项目的属性、特点以及存续状况，实行分类保护。
指定主体实际经办的核对
-/
def check_9ccd462ab41d_16 : Rule :=
  ⟨"市、县（区）文化和旅游主管部门", "市、县（区）文化和旅游主管部门", "根据非物质文化遗产代表性项目的属性、特点以及存续状况，实行分类保护", .routine⟩
theorem rule_9ccd462ab41d_16 (e : Evidence) :
    completed check_9ccd462ab41d_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_9ccd462ab41d_16.scope = .yes ∧
    e.identity check_9ccd462ab41d_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9ccd462ab41d_16.office check_9ccd462ab41d_16.task = .yes ∧
    e.recorded check_9ccd462ab41d_16.office check_9ccd462ab41d_16.task = .yes ∧ routeCheck check_9ccd462ab41d_16.route e = .yes :=
  completed_iff check_9ccd462ab41d_16 e
example : tests check_9ccd462ab41d_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第六条（节选）　生态环境主管部门对本行政区域内饮用水水源地环境保护实施统一监督管理。
指定主体实际经办的核对
-/
def check_5fac70c1f092_6 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域内饮用水水源地环境保护实施统一监督管理", .routine⟩
theorem rule_5fac70c1f092_6 (e : Evidence) :
    completed check_5fac70c1f092_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_5fac70c1f092_6.scope = .yes ∧
    e.identity check_5fac70c1f092_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5fac70c1f092_6.office check_5fac70c1f092_6.task = .yes ∧
    e.recorded check_5fac70c1f092_6.office check_5fac70c1f092_6.task = .yes ∧ routeCheck check_5fac70c1f092_6.route e = .yes :=
  completed_iff check_5fac70c1f092_6 e
example : tests check_5fac70c1f092_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
