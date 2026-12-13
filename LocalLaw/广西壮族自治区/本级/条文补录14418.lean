import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第十条（节选）　自然保护区的管理机构属于事业单位，其人员编制、基建投资、事业经费等，经有关主管部门批准后，分别纳入国家和地方的计划，由林业主管部门统一安排。
指定主体实际经办的核对
-/
def check_ad12079c27ff_10 : Rule :=
  ⟨"自然保护区的管理机构属于事业单位，其人员编制、基建投资、事业经费等，经有关主管部门批准后，分别纳入国家和地方的计划，由", "林业主管部门", "统一安排", .routine⟩
theorem rule_ad12079c27ff_10 (e : Evidence) :
    completed check_ad12079c27ff_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_ad12079c27ff_10.scope = .yes ∧
    e.identity check_ad12079c27ff_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ad12079c27ff_10.office check_ad12079c27ff_10.task = .yes ∧
    e.recorded check_ad12079c27ff_10.office check_ad12079c27ff_10.task = .yes ∧ routeCheck check_ad12079c27ff_10.route e = .yes :=
  completed_iff check_ad12079c27ff_10 e
example : tests check_ad12079c27ff_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第十五条（节选）　自然保护区内的自然环境和自然资源，由自然保护区管理机构统一管理。
指定主体实际经办的核对
-/
def check_ad12079c27ff_15 : Rule :=
  ⟨"自然保护区内的自然环境和自然资源，由", "自然保护区管理机构", "统一管理", .routine⟩
theorem rule_ad12079c27ff_15 (e : Evidence) :
    completed check_ad12079c27ff_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_ad12079c27ff_15.scope = .yes ∧
    e.identity check_ad12079c27ff_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ad12079c27ff_15.office check_ad12079c27ff_15.task = .yes ∧
    e.recorded check_ad12079c27ff_15.office check_ad12079c27ff_15.task = .yes ∧ routeCheck check_ad12079c27ff_15.route e = .yes :=
  completed_iff check_ad12079c27ff_15 e
example : tests check_ad12079c27ff_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第二十三条（节选）　本条例由各级人民政府组织实施。
指定主体实际经办的核对
-/
def check_ad12079c27ff_23 : Rule :=
  ⟨"本条例由", "各级人民政府", "组织实施", .routine⟩
theorem rule_ad12079c27ff_23 (e : Evidence) :
    completed check_ad12079c27ff_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_ad12079c27ff_23.scope = .yes ∧
    e.identity check_ad12079c27ff_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ad12079c27ff_23.office check_ad12079c27ff_23.task = .yes ∧
    e.recorded check_ad12079c27ff_23.office check_ad12079c27ff_23.task = .yes ∧ routeCheck check_ad12079c27ff_23.route e = .yes :=
  completed_iff check_ad12079c27ff_23 e
example : tests check_ad12079c27ff_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第二十四条（节选）　本条例具体应用中的问题，由自治区林业主管部门解释。
指定主体实际经办的核对
-/
def check_ad12079c27ff_24 : Rule :=
  ⟨"本条例具体应用中的问题，由", "自治区林业主管部门", "解释", .routine⟩
theorem rule_ad12079c27ff_24 (e : Evidence) :
    completed check_ad12079c27ff_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_ad12079c27ff_24.scope = .yes ∧
    e.identity check_ad12079c27ff_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ad12079c27ff_24.office check_ad12079c27ff_24.task = .yes ∧
    e.recorded check_ad12079c27ff_24.office check_ad12079c27ff_24.task = .yes ∧ routeCheck check_ad12079c27ff_24.route e = .yes :=
  completed_iff check_ad12079c27ff_24 e
example : tests check_ad12079c27ff_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第二十条（节选）　擅自提高预防接种收费标准或者增设收费项目的，由物价部门依法查处。
指定主体实际经办的核对
-/
def check_bb4dc76cee02_20 : Rule :=
  ⟨"擅自提高预防接种收费标准或者增设收费项目的，由", "物价部门", "依法查处", .routine⟩
theorem rule_bb4dc76cee02_20 (e : Evidence) :
    completed check_bb4dc76cee02_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_bb4dc76cee02_20.scope = .yes ∧
    e.identity check_bb4dc76cee02_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bb4dc76cee02_20.office check_bb4dc76cee02_20.task = .yes ∧
    e.recorded check_bb4dc76cee02_20.office check_bb4dc76cee02_20.task = .yes ∧ routeCheck check_bb4dc76cee02_20.route e = .yes :=
  completed_iff check_bb4dc76cee02_20 e
example : tests check_bb4dc76cee02_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第十五条（节选）　具体补偿办法由自治区人民政府制定并公布。
指定主体实际经办的核对
-/
def check_f0b12360e673_15 : Rule :=
  ⟨"具体补偿办法由", "自治区人民政府", "制定并公布", .routine⟩
theorem rule_f0b12360e673_15 (e : Evidence) :
    completed check_f0b12360e673_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_f0b12360e673_15.scope = .yes ∧
    e.identity check_f0b12360e673_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f0b12360e673_15.office check_f0b12360e673_15.task = .yes ∧
    e.recorded check_f0b12360e673_15.office check_f0b12360e673_15.task = .yes ∧ routeCheck check_f0b12360e673_15.route e = .yes :=
  completed_iff check_f0b12360e673_15 e
example : tests check_f0b12360e673_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第八条（节选）　其他农业合作园区，由园区所在地的县（市、区）人民政府管理，并接受管委会的指导、协调。
指定主体实际经办的核对
-/
def check_f121466f2ac8_8 : Rule :=
  ⟨"其他农业合作园区，由", "园区所在地的县（市、区）人民政府", "管理，并接受管委会的指导、协调", .routine⟩
theorem rule_f121466f2ac8_8 (e : Evidence) :
    completed check_f121466f2ac8_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_f121466f2ac8_8.scope = .yes ∧
    e.identity check_f121466f2ac8_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f121466f2ac8_8.office check_f121466f2ac8_8.task = .yes ∧
    e.recorded check_f121466f2ac8_8.office check_f121466f2ac8_8.task = .yes ∧ routeCheck check_f121466f2ac8_8.route e = .yes :=
  completed_iff check_f121466f2ac8_8 e
example : tests check_f121466f2ac8_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
