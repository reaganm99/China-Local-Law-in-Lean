import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第五条（节选）　州、县（市）人民政府住房和城乡建设主管部门按照有关规定，分级负责本行政区域内传统村落保护工作的组织、协调、指导、监督管理等工作，建立与相关部门的沟通协商机制，定期评估传统村落保护状况。
指定主体实际经办的核对
-/
def check_2523b0ec3d4b_5 : Rule :=
  ⟨"州、县（市）人民政府住房和城乡建设主管部门", "州、县（市）人民政府住房和城乡建设主管部门", "按照有关规定，分级负责本行政区域内传统村落保护工作的组织、协调、指导、监督管理等工作，建立与相关部门的沟通协商机制，定期评估传统村落保护状况", .routine⟩
theorem rule_2523b0ec3d4b_5 (e : Evidence) :
    completed check_2523b0ec3d4b_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_2523b0ec3d4b_5.scope = .yes ∧
    e.identity check_2523b0ec3d4b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2523b0ec3d4b_5.office check_2523b0ec3d4b_5.task = .yes ∧
    e.recorded check_2523b0ec3d4b_5.office check_2523b0ec3d4b_5.task = .yes ∧ routeCheck check_2523b0ec3d4b_5.route e = .yes :=
  completed_iff check_2523b0ec3d4b_5 e
example : tests check_2523b0ec3d4b_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第八条（节选）　鼓励和支持公民、法人和其他组织依法参与传统村落保护工作，引导社会资本通过捐赠、捐助、租赁、提供技术服务等方式参与保护。
指定主体实际经办的核对
-/
def check_2523b0ec3d4b_8 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织", "鼓励和支持公民、法人和其他组织", "依法参与传统村落保护工作，引导社会资本通过捐赠、捐助、租赁、提供技术服务等方式参与保护", .routine⟩
theorem rule_2523b0ec3d4b_8 (e : Evidence) :
    completed check_2523b0ec3d4b_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_2523b0ec3d4b_8.scope = .yes ∧
    e.identity check_2523b0ec3d4b_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2523b0ec3d4b_8.office check_2523b0ec3d4b_8.task = .yes ∧
    e.recorded check_2523b0ec3d4b_8.office check_2523b0ec3d4b_8.task = .yes ∧ routeCheck check_2523b0ec3d4b_8.route e = .yes :=
  completed_iff check_2523b0ec3d4b_8 e
example : tests check_2523b0ec3d4b_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第五条（节选）　州、县（市）人民政府文化和旅游主管部门负责本行政区域内国际生态旅游目的地建设的指导、协调、服务和监督管理。
指定主体实际经办的核对
-/
def check_767f05af29a5_5 : Rule :=
  ⟨"州、县（市）人民政府文化和旅游主管部门", "州、县（市）人民政府文化和旅游主管部门", "负责本行政区域内国际生态旅游目的地建设的指导、协调、服务和监督管理", .routine⟩
theorem rule_767f05af29a5_5 (e : Evidence) :
    completed check_767f05af29a5_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_767f05af29a5_5.scope = .yes ∧
    e.identity check_767f05af29a5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_767f05af29a5_5.office check_767f05af29a5_5.task = .yes ∧
    e.recorded check_767f05af29a5_5.office check_767f05af29a5_5.task = .yes ∧ routeCheck check_767f05af29a5_5.route e = .yes :=
  completed_iff check_767f05af29a5_5 e
example : tests check_767f05af29a5_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第二十三条（节选）　停车泊位由城镇管理主管部门负责管理。
指定主体实际经办的核对
-/
def check_925c3ed63582_23 : Rule :=
  ⟨"停车泊位由", "城镇管理主管部门", "负责管理", .routine⟩
theorem rule_925c3ed63582_23 (e : Evidence) :
    completed check_925c3ed63582_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_925c3ed63582_23.scope = .yes ∧
    e.identity check_925c3ed63582_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_925c3ed63582_23.office check_925c3ed63582_23.task = .yes ∧
    e.recorded check_925c3ed63582_23.office check_925c3ed63582_23.task = .yes ∧ routeCheck check_925c3ed63582_23.route e = .yes :=
  completed_iff check_925c3ed63582_23 e
example : tests check_925c3ed63582_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第五十二条（节选）　管辖权有争议的，由上级主管部门指定。
指定主体实际经办的核对
-/
def check_925c3ed63582_52 : Rule :=
  ⟨"管辖权有争议的，由", "上级主管部门", "指定", .routine⟩
theorem rule_925c3ed63582_52 (e : Evidence) :
    completed check_925c3ed63582_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_925c3ed63582_52.scope = .yes ∧
    e.identity check_925c3ed63582_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_925c3ed63582_52.office check_925c3ed63582_52.task = .yes ∧
    e.recorded check_925c3ed63582_52.office check_925c3ed63582_52.task = .yes ∧ routeCheck check_925c3ed63582_52.route e = .yes :=
  completed_iff check_925c3ed63582_52 e
example : tests check_925c3ed63582_52 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第五条（节选）　产业园区管理机构在其管理区域及职责范围内，统筹做好无废城市建设工作。
指定主体实际经办的核对
-/
def check_6fea64d53765_5 : Rule :=
  ⟨"产业园区管理机构", "产业园区管理机构", "在其管理区域及职责范围内，统筹做好无废城市建设工作", .routine⟩
theorem rule_6fea64d53765_5 (e : Evidence) :
    completed check_6fea64d53765_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_6fea64d53765_5.scope = .yes ∧
    e.identity check_6fea64d53765_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6fea64d53765_5.office check_6fea64d53765_5.task = .yes ∧
    e.recorded check_6fea64d53765_5.office check_6fea64d53765_5.task = .yes ∧ routeCheck check_6fea64d53765_5.route e = .yes :=
  completed_iff check_6fea64d53765_5 e
example : tests check_6fea64d53765_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第三十条（节选）　州、县（市）人民政府农牧主管部门负责指导农业固体废物回收利用体系建设，鼓励和引导有关单位以及其他生产经营者依法收集、贮存、运输、利用、处置农业固体废物，加强监督管理，防止污染环境。
指定主体实际经办的核对
-/
def check_6fea64d53765_30 : Rule :=
  ⟨"州、县（市）人民政府农牧主管部门", "州、县（市）人民政府农牧主管部门", "负责指导农业固体废物回收利用体系建设，鼓励和引导有关单位以及其他生产经营者依法收集、贮存、运输、利用、处置农业固体废物，加强监督管理，防止污染环境", .routine⟩
theorem rule_6fea64d53765_30 (e : Evidence) :
    completed check_6fea64d53765_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_6fea64d53765_30.scope = .yes ∧
    e.identity check_6fea64d53765_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6fea64d53765_30.office check_6fea64d53765_30.task = .yes ∧
    e.recorded check_6fea64d53765_30.office check_6fea64d53765_30.task = .yes ∧ routeCheck check_6fea64d53765_30.route e = .yes :=
  completed_iff check_6fea64d53765_30 e
example : tests check_6fea64d53765_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第三十九条（节选）　州、县（市）人民政府及其有关部门依法归集无废城市建设相关信用信息，实施分级分类监管。
指定主体实际经办的核对
-/
def check_6fea64d53765_39 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "州、县（市）人民政府及其有关部门", "依法归集无废城市建设相关信用信息，实施分级分类监管", .routine⟩
theorem rule_6fea64d53765_39 (e : Evidence) :
    completed check_6fea64d53765_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_6fea64d53765_39.scope = .yes ∧
    e.identity check_6fea64d53765_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6fea64d53765_39.office check_6fea64d53765_39.task = .yes ∧
    e.recorded check_6fea64d53765_39.office check_6fea64d53765_39.task = .yes ∧ routeCheck check_6fea64d53765_39.route e = .yes :=
  completed_iff check_6fea64d53765_39 e
example : tests check_6fea64d53765_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第四十三条（节选）　鼓励旅游、建筑、养殖等行业协会依法制定或者完善行业自律规范，引导经营主体落实无废城市建设要求。
指定主体实际经办的核对
-/
def check_6fea64d53765_43 : Rule :=
  ⟨"鼓励旅游、建筑、养殖等行业协会", "鼓励旅游、建筑、养殖等行业协会", "依法制定或者完善行业自律规范，引导经营主体落实无废城市建设要求", .routine⟩
theorem rule_6fea64d53765_43 (e : Evidence) :
    completed check_6fea64d53765_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_6fea64d53765_43.scope = .yes ∧
    e.identity check_6fea64d53765_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6fea64d53765_43.office check_6fea64d53765_43.task = .yes ∧
    e.recorded check_6fea64d53765_43.office check_6fea64d53765_43.task = .yes ∧ routeCheck check_6fea64d53765_43.route e = .yes :=
  completed_iff check_6fea64d53765_43 e
example : tests check_6fea64d53765_43 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第五条（节选）　州、县（市）人民政府水行政主管部门按照规定的权限，负责本行政区域内水资源的统一管理和监督工作。
指定主体实际经办的核对
-/
def check_5548bee23828_5 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门", "州、县（市）人民政府水行政主管部门", "按照规定的权限，负责本行政区域内水资源的统一管理和监督工作", .routine⟩
theorem rule_5548bee23828_5 (e : Evidence) :
    completed check_5548bee23828_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_5548bee23828_5.scope = .yes ∧
    e.identity check_5548bee23828_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5548bee23828_5.office check_5548bee23828_5.task = .yes ∧
    e.recorded check_5548bee23828_5.office check_5548bee23828_5.task = .yes ∧ routeCheck check_5548bee23828_5.route e = .yes :=
  completed_iff check_5548bee23828_5 e
example : tests check_5548bee23828_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
