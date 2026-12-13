import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第五十条（节选）　市人民代表大会及其常务委员会制定的地方性法规的解释权属于常务委员会。
指定主体实际经办的核对
-/
def check_0250b44c6cf1_50 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "制定的地方性法规的解释权属于常务委员会", .routine⟩
theorem rule_0250b44c6cf1_50 (e : Evidence) :
    completed check_0250b44c6cf1_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_0250b44c6cf1_50.scope = .yes ∧
    e.identity check_0250b44c6cf1_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0250b44c6cf1_50.office check_0250b44c6cf1_50.task = .yes ∧
    e.recorded check_0250b44c6cf1_50.office check_0250b44c6cf1_50.task = .yes ∧ routeCheck check_0250b44c6cf1_50.route e = .yes :=
  completed_iff check_0250b44c6cf1_50 e
example : tests check_0250b44c6cf1_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第四条（节选）　市、旗县级人民政府对本行政区域内地膜污染防治负责，组织、协调、督促有关部门履行地膜污染防治监督管理职责，实行地膜污染防治目标责任制和考核评价制度。
指定主体实际经办的核对
-/
def check_011a6b502191_4 : Rule :=
  ⟨"市、旗县级人民政府", "市、旗县级人民政府", "对本行政区域内地膜污染防治负责，组织、协调、督促有关部门履行地膜污染防治监督管理职责，实行地膜污染防治目标责任制和考核评价制度", .routine⟩
theorem rule_011a6b502191_4 (e : Evidence) :
    completed check_011a6b502191_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_011a6b502191_4.scope = .yes ∧
    e.identity check_011a6b502191_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_011a6b502191_4.office check_011a6b502191_4.task = .yes ∧
    e.recorded check_011a6b502191_4.office check_011a6b502191_4.task = .yes ∧ routeCheck check_011a6b502191_4.route e = .yes :=
  completed_iff check_011a6b502191_4 e
example : tests check_011a6b502191_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第三十七条（节选）　未列入改造计划以及未推行物业管理的老旧住宅小区，共用设施设备的维修维护费用，由业主共同承担。
指定主体共同办理的核对
-/
def check_2220f4bfd8f0_37 : Rule :=
  ⟨"未列入改造计划以及未推行物业管理的老旧住宅小区，共用设施设备的维修维护费用，由", "业主", "共同承担", .coordination⟩
theorem rule_2220f4bfd8f0_37 (e : Evidence) :
    completed check_2220f4bfd8f0_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_2220f4bfd8f0_37.scope = .yes ∧
    e.identity check_2220f4bfd8f0_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2220f4bfd8f0_37.office check_2220f4bfd8f0_37.task = .yes ∧
    e.recorded check_2220f4bfd8f0_37.office check_2220f4bfd8f0_37.task = .yes ∧ routeCheck check_2220f4bfd8f0_37.route e = .yes :=
  completed_iff check_2220f4bfd8f0_37 e
example : tests check_2220f4bfd8f0_37 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第六条（节选）　市见义勇为工作主管部门组织成立的见义勇为评定委员会，负责见义勇为行为奖励的具体评定工作。
指定主体实际经办的核对
-/
def check_9905b1f4c055_6 : Rule :=
  ⟨"市见义勇为工作主管部门", "市见义勇为工作主管部门", "组织成立的见义勇为评定委员会，负责见义勇为行为奖励的具体评定工作", .routine⟩
theorem rule_9905b1f4c055_6 (e : Evidence) :
    completed check_9905b1f4c055_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_9905b1f4c055_6.scope = .yes ∧
    e.identity check_9905b1f4c055_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9905b1f4c055_6.office check_9905b1f4c055_6.task = .yes ∧
    e.recorded check_9905b1f4c055_6.office check_9905b1f4c055_6.task = .yes ∧ routeCheck check_9905b1f4c055_6.route e = .yes :=
  completed_iff check_9905b1f4c055_6 e
example : tests check_9905b1f4c055_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
