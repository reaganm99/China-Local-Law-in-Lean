import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第九条（节选）　养犬监督管理工作所需经费由各级财政予以保障。
指定主体实际经办的核对
-/
def check_f2baaa8d7e87_9 : Rule :=
  ⟨"养犬监督管理工作所需经费由", "各级财政", "予以保障", .routine⟩
theorem rule_f2baaa8d7e87_9 (e : Evidence) :
    completed check_f2baaa8d7e87_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_f2baaa8d7e87_9.scope = .yes ∧
    e.identity check_f2baaa8d7e87_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f2baaa8d7e87_9.office check_f2baaa8d7e87_9.task = .yes ∧
    e.recorded check_f2baaa8d7e87_9.office check_f2baaa8d7e87_9.task = .yes ∧ routeCheck check_f2baaa8d7e87_9.route e = .yes :=
  completed_iff check_f2baaa8d7e87_9 e
example : tests check_f2baaa8d7e87_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第五条（节选）　市、县（区）民政部门主管本行政区域内养老服务工作，负责养老服务工作的协调、指导和监督管理。
指定主体实际经办的核对
-/
def check_e0f019f0edb5_5 : Rule :=
  ⟨"市、县（区）民政部门", "市、县（区）民政部门", "主管本行政区域内养老服务工作，负责养老服务工作的协调、指导和监督管理", .routine⟩
theorem rule_e0f019f0edb5_5 (e : Evidence) :
    completed check_e0f019f0edb5_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e0f019f0edb5_5.scope = .yes ∧
    e.identity check_e0f019f0edb5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e0f019f0edb5_5.office check_e0f019f0edb5_5.task = .yes ∧
    e.recorded check_e0f019f0edb5_5.office check_e0f019f0edb5_5.task = .yes ∧ routeCheck check_e0f019f0edb5_5.route e = .yes :=
  completed_iff check_e0f019f0edb5_5 e
example : tests check_e0f019f0edb5_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第五条（节选）　市、县（区）人民政府对市政设施管理工作实行统一领导，将市政设施建设和管理纳入国民经济和社会发展规划，指导协调解决重大问题。
指定主体实际经办的核对
-/
def check_2d08586e9de8_5 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "对市政设施管理工作实行统一领导，将市政设施建设和管理纳入国民经济和社会发展规划，指导协调解决重大问题", .routine⟩
theorem rule_2d08586e9de8_5 (e : Evidence) :
    completed check_2d08586e9de8_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_2d08586e9de8_5.scope = .yes ∧
    e.identity check_2d08586e9de8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2d08586e9de8_5.office check_2d08586e9de8_5.task = .yes ∧
    e.recorded check_2d08586e9de8_5.office check_2d08586e9de8_5.task = .yes ∧ routeCheck check_2d08586e9de8_5.route e = .yes :=
  completed_iff check_2d08586e9de8_5 e
example : tests check_2d08586e9de8_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文节选
第十九条（节选）　红古区、榆中县、永登县、皋兰县的限制燃放区域，由县（区）人民政府确定并公告。
指定主体实际经办的核对
-/
def check_ce5c991bd739_19 : Rule :=
  ⟨"红古区、榆中县、永登县、皋兰县的限制燃放区域，由", "县（区）人民政府", "确定并公告", .routine⟩
theorem rule_ce5c991bd739_19 (e : Evidence) :
    completed check_ce5c991bd739_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_ce5c991bd739_19.scope = .yes ∧
    e.identity check_ce5c991bd739_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ce5c991bd739_19.office check_ce5c991bd739_19.task = .yes ∧
    e.recorded check_ce5c991bd739_19.office check_ce5c991bd739_19.task = .yes ∧ routeCheck check_ce5c991bd739_19.route e = .yes :=
  completed_iff check_ce5c991bd739_19 e
example : tests check_ce5c991bd739_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第四条（节选）　市、县（区）人民政府统一领导本行政区域内的爱国卫生工作，将爱国卫生工作纳入国民经济和社会发展规划，并将爱国卫生工作所需经费列入本级财政预算。
指定主体实际经办的核对
-/
def check_8633607682b5_4 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "统一领导本行政区域内的爱国卫生工作，将爱国卫生工作纳入国民经济和社会发展规划，并将爱国卫生工作所需经费列入本级财政预算", .routine⟩
theorem rule_8633607682b5_4 (e : Evidence) :
    completed check_8633607682b5_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_8633607682b5_4.scope = .yes ∧
    e.identity check_8633607682b5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8633607682b5_4.office check_8633607682b5_4.task = .yes ∧
    e.recorded check_8633607682b5_4.office check_8633607682b5_4.task = .yes ∧ routeCheck check_8633607682b5_4.route e = .yes :=
  completed_iff check_8633607682b5_4 e
example : tests check_8633607682b5_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第二十八条（节选）　道路交通影响评价制度的具体办法由市人民政府另行制定。
指定主体实际经办的核对
-/
def check_8e6dd975685d_28 : Rule :=
  ⟨"道路交通影响评价制度的具体办法由", "市人民政府", "另行制定", .routine⟩
theorem rule_8e6dd975685d_28 (e : Evidence) :
    completed check_8e6dd975685d_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_8e6dd975685d_28.scope = .yes ∧
    e.identity check_8e6dd975685d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8e6dd975685d_28.office check_8e6dd975685d_28.task = .yes ∧
    e.recorded check_8e6dd975685d_28.office check_8e6dd975685d_28.task = .yes ∧ routeCheck check_8e6dd975685d_28.route e = .yes :=
  completed_iff check_8e6dd975685d_28 e
example : tests check_8e6dd975685d_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
