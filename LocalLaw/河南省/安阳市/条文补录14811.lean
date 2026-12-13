import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第四条（节选）　市、县（市、区）人民政府领导和管理中小学校、幼儿园的规划建设工作，将中小学校、幼儿园规划建设纳入国民经济和社会发展规划、国土空间规划，优先安排中小学校、幼儿园的建设用地和建设资金，统筹解决规划建设中的重大事项。
指定主体实际经办的核对
-/
def check_1854fdbb75aa_4 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "领导和管理中小学校、幼儿园的规划建设工作，将中小学校、幼儿园规划建设纳入国民经济和社会发展规划、国土空间规划，优先安排中小学校、幼儿园的建设用地和建设资金，统筹解决规划建设中的重大事项", .routine⟩
theorem rule_1854fdbb75aa_4 (e : Evidence) :
    completed check_1854fdbb75aa_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_1854fdbb75aa_4.scope = .yes ∧
    e.identity check_1854fdbb75aa_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1854fdbb75aa_4.office check_1854fdbb75aa_4.task = .yes ∧
    e.recorded check_1854fdbb75aa_4.office check_1854fdbb75aa_4.task = .yes ∧ routeCheck check_1854fdbb75aa_4.route e = .yes :=
  completed_iff check_1854fdbb75aa_4 e
example : tests check_1854fdbb75aa_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第五条（节选）　财政、规划、市场监督管理、城市综合执法等有关部门按照各自职责做好城镇居民二次供水相关管理工作。
指定主体实际经办的核对
-/
def check_2d399d8d95c9_5 : Rule :=
  ⟨"财政、规划、市场监督管理、城市综合执法等有关部门", "财政、规划、市场监督管理、城市综合执法等有关部门", "按照各自职责做好城镇居民二次供水相关管理工作", .routine⟩
theorem rule_2d399d8d95c9_5 (e : Evidence) :
    completed check_2d399d8d95c9_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_2d399d8d95c9_5.scope = .yes ∧
    e.identity check_2d399d8d95c9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2d399d8d95c9_5.office check_2d399d8d95c9_5.task = .yes ∧
    e.recorded check_2d399d8d95c9_5.office check_2d399d8d95c9_5.task = .yes ∧ routeCheck check_2d399d8d95c9_5.route e = .yes :=
  completed_iff check_2d399d8d95c9_5 e
example : tests check_2d399d8d95c9_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第九条（节选）　新建的城镇居民二次供水设施，由城镇供水主管部门依法组织建设。
指定主体实际经办的核对
-/
def check_2d399d8d95c9_9 : Rule :=
  ⟨"新建的城镇居民二次供水设施，由", "城镇供水主管部门", "依法组织建设", .routine⟩
theorem rule_2d399d8d95c9_9 (e : Evidence) :
    completed check_2d399d8d95c9_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_2d399d8d95c9_9.scope = .yes ∧
    e.identity check_2d399d8d95c9_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2d399d8d95c9_9.office check_2d399d8d95c9_9.task = .yes ∧
    e.recorded check_2d399d8d95c9_9.office check_2d399d8d95c9_9.task = .yes ∧ routeCheck check_2d399d8d95c9_9.route e = .yes :=
  completed_iff check_2d399d8d95c9_9 e
example : tests check_2d399d8d95c9_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第十五条（节选）　城镇居民二次供水设施改造与移交的具体办法，由市、县（市）人民政府制定。
指定主体实际经办的核对
-/
def check_2d399d8d95c9_15 : Rule :=
  ⟨"城镇居民二次供水设施改造与移交的具体办法，由", "市、县（市）人民政府", "制定", .routine⟩
theorem rule_2d399d8d95c9_15 (e : Evidence) :
    completed check_2d399d8d95c9_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_2d399d8d95c9_15.scope = .yes ∧
    e.identity check_2d399d8d95c9_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2d399d8d95c9_15.office check_2d399d8d95c9_15.task = .yes ∧
    e.recorded check_2d399d8d95c9_15.office check_2d399d8d95c9_15.task = .yes ∧ routeCheck check_2d399d8d95c9_15.route e = .yes :=
  completed_iff check_2d399d8d95c9_15 e
example : tests check_2d399d8d95c9_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
