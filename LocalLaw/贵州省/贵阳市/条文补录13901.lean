import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第六条（节选）　县级人民政府交通运输主管部门及其所属公路管理机构负责具体组织实施本辖区内农村公路养护管理工作，指导乡镇人民政府、街道办事处开展职责范围内农村公路养护管理工作。
指定主体实际经办的核对
-/
def check_a64842f22181_6 : Rule :=
  ⟨"县级人民政府交通运输主管部门及其所属公路管理机构", "县级人民政府交通运输主管部门及其所属公路管理机构", "负责具体组织实施本辖区内农村公路养护管理工作，指导乡镇人民政府、街道办事处开展职责范围内农村公路养护管理工作", .routine⟩
theorem rule_a64842f22181_6 (e : Evidence) :
    completed check_a64842f22181_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_a64842f22181_6.scope = .yes ∧
    e.identity check_a64842f22181_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a64842f22181_6.office check_a64842f22181_6.task = .yes ∧
    e.recorded check_a64842f22181_6.office check_a64842f22181_6.task = .yes ∧ routeCheck check_a64842f22181_6.route e = .yes :=
  completed_iff check_a64842f22181_6 e
example : tests check_a64842f22181_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第十五条（节选）　劳动保障主管部门对劳务派遣单位和用工单位遵守劳务派遣有关规定的情况实施监察。
指定主体实际经办的核对
-/
def check_5978dd261ea6_15 : Rule :=
  ⟨"劳动保障主管部门", "劳动保障主管部门", "对劳务派遣单位和用工单位遵守劳务派遣有关规定的情况实施监察", .routine⟩
theorem rule_5978dd261ea6_15 (e : Evidence) :
    completed check_5978dd261ea6_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_5978dd261ea6_15.scope = .yes ∧
    e.identity check_5978dd261ea6_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5978dd261ea6_15.office check_5978dd261ea6_15.task = .yes ∧
    e.recorded check_5978dd261ea6_15.office check_5978dd261ea6_15.task = .yes ∧ routeCheck check_5978dd261ea6_15.route e = .yes :=
  completed_iff check_5978dd261ea6_15 e
example : tests check_5978dd261ea6_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第十六条（节选）　劳动保障主管部门对推行工资保证金制度的用人单位交纳工资保证金的情况实施监察。
指定主体实际经办的核对
-/
def check_5978dd261ea6_16 : Rule :=
  ⟨"劳动保障主管部门", "劳动保障主管部门", "对推行工资保证金制度的用人单位交纳工资保证金的情况实施监察", .routine⟩
theorem rule_5978dd261ea6_16 (e : Evidence) :
    completed check_5978dd261ea6_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_5978dd261ea6_16.scope = .yes ∧
    e.identity check_5978dd261ea6_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5978dd261ea6_16.office check_5978dd261ea6_16.task = .yes ∧
    e.recorded check_5978dd261ea6_16.office check_5978dd261ea6_16.task = .yes ∧ routeCheck check_5978dd261ea6_16.route e = .yes :=
  completed_iff check_5978dd261ea6_16 e
example : tests check_5978dd261ea6_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第十七条（节选）　劳动保障主管部门对法律、法规规定的其他劳动保障监察内容实施监察。
指定主体实际经办的核对
-/
def check_5978dd261ea6_17 : Rule :=
  ⟨"劳动保障主管部门", "劳动保障主管部门", "对法律、法规规定的其他劳动保障监察内容实施监察", .routine⟩
theorem rule_5978dd261ea6_17 (e : Evidence) :
    completed check_5978dd261ea6_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_5978dd261ea6_17.scope = .yes ∧
    e.identity check_5978dd261ea6_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5978dd261ea6_17.office check_5978dd261ea6_17.task = .yes ∧
    e.recorded check_5978dd261ea6_17.office check_5978dd261ea6_17.task = .yes ∧ routeCheck check_5978dd261ea6_17.route e = .yes :=
  completed_iff check_5978dd261ea6_17 e
example : tests check_5978dd261ea6_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第六条（节选）　常务委员会根据经济社会发展的实际需要和人民群众的立法需求，建立地方立法项目库，按照年度制定立法计划。
指定主体实际经办的核对
-/
def check_01f462d4213f_6 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据经济社会发展的实际需要和人民群众的立法需求，建立地方立法项目库，按照年度制定立法计划", .routine⟩
theorem rule_01f462d4213f_6 (e : Evidence) :
    completed check_01f462d4213f_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_01f462d4213f_6.scope = .yes ∧
    e.identity check_01f462d4213f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_01f462d4213f_6.office check_01f462d4213f_6.task = .yes ∧
    e.recorded check_01f462d4213f_6.office check_01f462d4213f_6.task = .yes ∧ routeCheck check_01f462d4213f_6.route e = .yes :=
  completed_iff check_01f462d4213f_6 e
example : tests check_01f462d4213f_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第八条（节选）　法制工作机构根据专门委员会、常务委员会其他工作机构、市人民政府工作部门以及有关单位的申请立项报告，结合地方立法项目库项目调研起草情况和实际需要，经过调查研究、充分论证和综合协调，提出立法计划草案。
指定主体实际经办的核对
-/
def check_01f462d4213f_8 : Rule :=
  ⟨"法制工作机构", "法制工作机构", "根据专门委员会、常务委员会其他工作机构、市人民政府工作部门以及有关单位的申请立项报告，结合地方立法项目库项目调研起草情况和实际需要，经过调查研究、充分论证和综合协调，提出立法计划草案", .routine⟩
theorem rule_01f462d4213f_8 (e : Evidence) :
    completed check_01f462d4213f_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_01f462d4213f_8.scope = .yes ∧
    e.identity check_01f462d4213f_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_01f462d4213f_8.office check_01f462d4213f_8.task = .yes ∧
    e.recorded check_01f462d4213f_8.office check_01f462d4213f_8.task = .yes ∧ routeCheck check_01f462d4213f_8.route e = .yes :=
  completed_iff check_01f462d4213f_8 e
example : tests check_01f462d4213f_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第五条（节选）　市城乡规划建设委员会统一指导、协调、监督本市城乡规划建设管理工作，并且对重要城乡规划进行论证、审查。
指定主体实际经办的核对
-/
def check_134f0ac6503e_5 : Rule :=
  ⟨"市城乡规划建设委员会", "市城乡规划建设委员会", "统一指导、协调、监督本市城乡规划建设管理工作，并且对重要城乡规划进行论证、审查", .routine⟩
theorem rule_134f0ac6503e_5 (e : Evidence) :
    completed check_134f0ac6503e_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_134f0ac6503e_5.scope = .yes ∧
    e.identity check_134f0ac6503e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_134f0ac6503e_5.office check_134f0ac6503e_5.task = .yes ∧
    e.recorded check_134f0ac6503e_5.office check_134f0ac6503e_5.task = .yes ∧ routeCheck check_134f0ac6503e_5.route e = .yes :=
  completed_iff check_134f0ac6503e_5 e
example : tests check_134f0ac6503e_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文节选
第四条（节选）　市人民政府统一领导本市大数据安全管理工作。
指定主体实际经办的核对
-/
def check_ff4c707c008f_4 : Rule :=
  ⟨"市人民政府", "市人民政府", "统一领导本市大数据安全管理工作", .routine⟩
theorem rule_ff4c707c008f_4 (e : Evidence) :
    completed check_ff4c707c008f_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_ff4c707c008f_4.scope = .yes ∧
    e.identity check_ff4c707c008f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ff4c707c008f_4.office check_ff4c707c008f_4.task = .yes ∧
    e.recorded check_ff4c707c008f_4.office check_ff4c707c008f_4.task = .yes ∧ routeCheck check_ff4c707c008f_4.route e = .yes :=
  completed_iff check_ff4c707c008f_4 e
example : tests check_ff4c707c008f_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文节选
第八条（节选）　市人民政府设立统一的大数据安全监管服务、投诉举报平台，建立相应的工作机制。
指定主体实际经办的核对
-/
def check_ff4c707c008f_8 : Rule :=
  ⟨"市人民政府", "市人民政府", "设立统一的大数据安全监管服务、投诉举报平台，建立相应的工作机制", .routine⟩
theorem rule_ff4c707c008f_8 (e : Evidence) :
    completed check_ff4c707c008f_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_ff4c707c008f_8.scope = .yes ∧
    e.identity check_ff4c707c008f_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ff4c707c008f_8.office check_ff4c707c008f_8.task = .yes ∧
    e.recorded check_ff4c707c008f_8.office check_ff4c707c008f_8.task = .yes ∧ routeCheck check_ff4c707c008f_8.route e = .yes :=
  completed_iff check_ff4c707c008f_8 e
example : tests check_ff4c707c008f_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第三条（节选）　市生态环境主管部门对全市大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_660c78b131a2_3 : Rule :=
  ⟨"市生态环境主管部门", "市生态环境主管部门", "对全市大气污染防治实施统一监督管理", .routine⟩
theorem rule_660c78b131a2_3 (e : Evidence) :
    completed check_660c78b131a2_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_660c78b131a2_3.scope = .yes ∧
    e.identity check_660c78b131a2_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_660c78b131a2_3.office check_660c78b131a2_3.task = .yes ∧
    e.recorded check_660c78b131a2_3.office check_660c78b131a2_3.task = .yes ∧ routeCheck check_660c78b131a2_3.route e = .yes :=
  completed_iff check_660c78b131a2_3 e
example : tests check_660c78b131a2_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵阳市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b
原文节选
第四条（节选）　有关部门管理本部门的普通话和规范汉字的使用。
指定主体实际经办的核对
-/
def check_85adbc4b9672_4 : Rule :=
  ⟨"有关部门", "有关部门", "管理本部门的普通话和规范汉字的使用", .routine⟩
theorem rule_85adbc4b9672_4 (e : Evidence) :
    completed check_85adbc4b9672_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_85adbc4b9672_4.scope = .yes ∧
    e.identity check_85adbc4b9672_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_85adbc4b9672_4.office check_85adbc4b9672_4.task = .yes ∧
    e.recorded check_85adbc4b9672_4.office check_85adbc4b9672_4.task = .yes ∧ routeCheck check_85adbc4b9672_4.route e = .yes :=
  completed_iff check_85adbc4b9672_4 e
example : tests check_85adbc4b9672_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第四条（节选）　市人民政府燃气主管部门负责本市燃气的管理工作，所属市燃气管理机构负责日常管理与监督工作。
指定主体实际经办的核对
-/
def check_2daf069caf0e_4 : Rule :=
  ⟨"市人民政府燃气主管部门", "市人民政府燃气主管部门", "负责本市燃气的管理工作，所属市燃气管理机构负责日常管理与监督工作", .routine⟩
theorem rule_2daf069caf0e_4 (e : Evidence) :
    completed check_2daf069caf0e_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_2daf069caf0e_4.scope = .yes ∧
    e.identity check_2daf069caf0e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2daf069caf0e_4.office check_2daf069caf0e_4.task = .yes ∧
    e.recorded check_2daf069caf0e_4.office check_2daf069caf0e_4.task = .yes ∧ routeCheck check_2daf069caf0e_4.route e = .yes :=
  completed_iff check_2daf069caf0e_4 e
example : tests check_2daf069caf0e_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
