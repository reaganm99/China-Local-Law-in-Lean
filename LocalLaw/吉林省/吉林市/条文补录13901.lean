import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第三条（节选）　市人民代表大会常务委员会监督本市国民经济和社会发展计划的执行，审查、批准年度计划的调整方案。
指定主体实际经办的核对
-/
def check_23b58d4111ba_3 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "监督本市国民经济和社会发展计划的执行，审查、批准年度计划的调整方案", .routine⟩
theorem rule_23b58d4111ba_3 (e : Evidence) :
    completed check_23b58d4111ba_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_23b58d4111ba_3.scope = .yes ∧
    e.identity check_23b58d4111ba_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_23b58d4111ba_3.office check_23b58d4111ba_3.task = .yes ∧
    e.recorded check_23b58d4111ba_3.office check_23b58d4111ba_3.task = .yes ∧ routeCheck check_23b58d4111ba_3.route e = .yes :=
  completed_iff check_23b58d4111ba_3 e
example : tests check_23b58d4111ba_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第四十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规，一般至少在提交常务委员会审议通过前三十日，将法规草案修改稿及其合法性说明报送省人大常委会法制工作机构征求意见，并附立法依据对照表等相关资料。
指定主体实际经办的核对
-/
def check_e18200e5f990_44 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "制定的地方性法规，一般至少在提交常务委员会审议通过前三十日，将法规草案修改稿及其合法性说明报送省人大常委会法制工作机构征求意见，并附立法依据对照表等相关资料", .routine⟩
theorem rule_e18200e5f990_44 (e : Evidence) :
    completed check_e18200e5f990_44 e = true ↔ e.sameMatter = true ∧ e.conditions check_e18200e5f990_44.scope = .yes ∧
    e.identity check_e18200e5f990_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e18200e5f990_44.office check_e18200e5f990_44.task = .yes ∧
    e.recorded check_e18200e5f990_44.office check_e18200e5f990_44.task = .yes ∧ routeCheck check_e18200e5f990_44.route e = .yes :=
  completed_iff check_e18200e5f990_44 e
example : tests check_e18200e5f990_44 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第七条（节选）　达不到以上标准的，实行差额补偿，统一易地建设，具体办法由市人民政府规定。
指定主体实际经办的核对
-/
def check_64316005f936_7 : Rule :=
  ⟨"达不到以上标准的，实行差额补偿，统一易地建设，具体办法由", "市人民政府", "规定", .routine⟩
theorem rule_64316005f936_7 (e : Evidence) :
    completed check_64316005f936_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_64316005f936_7.scope = .yes ∧
    e.identity check_64316005f936_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_64316005f936_7.office check_64316005f936_7.task = .yes ∧
    e.recorded check_64316005f936_7.office check_64316005f936_7.task = .yes ∧ routeCheck check_64316005f936_7.route e = .yes :=
  completed_iff check_64316005f936_7 e
example : tests check_64316005f936_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第四条（节选）　市、县级自然资源主管部门统一主管辖区内的国有土地有偿使用工作，并依法对土地使用权的转让、出租、抵押、终止活动进行监督检查。
指定主体实际经办的核对
-/
def check_a7efacf4f037_4 : Rule :=
  ⟨"市、县级自然资源主管部门", "市、县级自然资源主管部门", "统一主管辖区内的国有土地有偿使用工作，并依法对土地使用权的转让、出租、抵押、终止活动进行监督检查", .routine⟩
theorem rule_a7efacf4f037_4 (e : Evidence) :
    completed check_a7efacf4f037_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_a7efacf4f037_4.scope = .yes ∧
    e.identity check_a7efacf4f037_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a7efacf4f037_4.office check_a7efacf4f037_4.task = .yes ∧
    e.recorded check_a7efacf4f037_4.office check_a7efacf4f037_4.task = .yes ∧ routeCheck check_a7efacf4f037_4.route e = .yes :=
  completed_iff check_a7efacf4f037_4 e
example : tests check_a7efacf4f037_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf9ba50024d7
原文节选
第三条（节选）　市人民政府统一领导本市行政区域内的献血工作，保证采供血技术人员配备符合国家规定，将献血工作经费纳入预算管理，制定献血工作规划，加强献血宣传，组织有关部门共同做好献血工作。
指定主体实际经办的核对
-/
def check_1a8e3840936e_3 : Rule :=
  ⟨"市人民政府", "市人民政府", "统一领导本市行政区域内的献血工作，保证采供血技术人员配备符合国家规定，将献血工作经费纳入预算管理，制定献血工作规划，加强献血宣传，组织有关部门共同做好献血工作", .routine⟩
theorem rule_1a8e3840936e_3 (e : Evidence) :
    completed check_1a8e3840936e_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_1a8e3840936e_3.scope = .yes ∧
    e.identity check_1a8e3840936e_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1a8e3840936e_3.office check_1a8e3840936e_3.task = .yes ∧
    e.recorded check_1a8e3840936e_3.office check_1a8e3840936e_3.task = .yes ∧ routeCheck check_1a8e3840936e_3.route e = .yes :=
  completed_iff check_1a8e3840936e_3 e
example : tests check_1a8e3840936e_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林市烟草专卖管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a
原文节选
第三条（节选）　市、县（市）人民政府依法领导本行政区域内烟草专卖行政管理工作，组织有关部门贯彻实施烟草专卖法律、法规，治理、整顿和规范烟草专卖市场秩序。
指定主体实际经办的核对
-/
def check_6625d9a90b9b_3 : Rule :=
  ⟨"市、县（市）人民政府", "市、县（市）人民政府", "依法领导本行政区域内烟草专卖行政管理工作，组织有关部门贯彻实施烟草专卖法律、法规，治理、整顿和规范烟草专卖市场秩序", .routine⟩
theorem rule_6625d9a90b9b_3 (e : Evidence) :
    completed check_6625d9a90b9b_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_6625d9a90b9b_3.scope = .yes ∧
    e.identity check_6625d9a90b9b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6625d9a90b9b_3.office check_6625d9a90b9b_3.task = .yes ∧
    e.recorded check_6625d9a90b9b_3.office check_6625d9a90b9b_3.task = .yes ∧ routeCheck check_6625d9a90b9b_3.route e = .yes :=
  completed_iff check_6625d9a90b9b_3 e
example : tests check_6625d9a90b9b_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第六十七条（节选）　物业管理区域或者原有住宅物业（单体栋号）规划红线以外的道路（含方砖）、绿地及通过物业管理区域或者原有住宅物业（单体栋号）的市政道路（含方砖）、绿化，由设施管理单位按职责分工进行管理维护。
指定主体实际经办的核对
-/
def check_eb7a7c354e0f_67 : Rule :=
  ⟨"物业管理区域或者原有住宅物业（单体栋号）规划红线以外的道路（含方砖）、绿地及通过物业管理区域或者原有住宅物业（单体栋号）的市政道路（含方砖）、绿化，由", "设施管理单位", "按职责分工进行管理维护", .routine⟩
theorem rule_eb7a7c354e0f_67 (e : Evidence) :
    completed check_eb7a7c354e0f_67 e = true ↔ e.sameMatter = true ∧ e.conditions check_eb7a7c354e0f_67.scope = .yes ∧
    e.identity check_eb7a7c354e0f_67.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eb7a7c354e0f_67.office check_eb7a7c354e0f_67.task = .yes ∧
    e.recorded check_eb7a7c354e0f_67.office check_eb7a7c354e0f_67.task = .yes ∧ routeCheck check_eb7a7c354e0f_67.route e = .yes :=
  completed_iff check_eb7a7c354e0f_67 e
example : tests check_eb7a7c354e0f_67 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
