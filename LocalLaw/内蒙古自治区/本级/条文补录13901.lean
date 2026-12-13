import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第四条（节选）　自治区人民政府根据主体功能区划、区域大气环境质量状况和大气污染扩散规律，制定乌海市及周边地区大气污染防治规划计划。
指定主体实际经办的核对
-/
def check_53686dbd0bf8_4 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "根据主体功能区划、区域大气环境质量状况和大气污染扩散规律，制定乌海市及周边地区大气污染防治规划计划", .routine⟩
theorem rule_53686dbd0bf8_4 (e : Evidence) :
    completed check_53686dbd0bf8_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_53686dbd0bf8_4.scope = .yes ∧
    e.identity check_53686dbd0bf8_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_53686dbd0bf8_4.office check_53686dbd0bf8_4.task = .yes ∧
    e.recorded check_53686dbd0bf8_4.office check_53686dbd0bf8_4.task = .yes ∧ routeCheck check_53686dbd0bf8_4.route e = .yes :=
  completed_iff check_53686dbd0bf8_4 e
example : tests check_53686dbd0bf8_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第六十五条（节选）　自治区人民代表大会及其常务委员会制定的地方性法规和自治区人民代表大会制定的自治条例和单行条例的解释权属于常务委员会。
指定主体实际经办的核对
-/
def check_da16ed88b4cb_65 : Rule :=
  ⟨"自治区人民代表大会及其常务委员会", "自治区人民代表大会及其常务委员会", "制定的地方性法规和自治区人民代表大会制定的自治条例和单行条例的解释权属于常务委员会", .routine⟩
theorem rule_da16ed88b4cb_65 (e : Evidence) :
    completed check_da16ed88b4cb_65 e = true ↔ e.sameMatter = true ∧ e.conditions check_da16ed88b4cb_65.scope = .yes ∧
    e.identity check_da16ed88b4cb_65.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da16ed88b4cb_65.office check_da16ed88b4cb_65.task = .yes ∧
    e.recorded check_da16ed88b4cb_65.office check_da16ed88b4cb_65.task = .yes ∧ routeCheck check_da16ed88b4cb_65.route e = .yes :=
  completed_iff check_da16ed88b4cb_65 e
example : tests check_da16ed88b4cb_65 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第八条（节选）　常务委员会根据自治区监察委员会主任提名，任免自治区监察委员会副主任、委员，盟监察委员会主任、副主任、委员。
指定主体实际经办的核对
-/
def check_297a9f0ac344_8 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据自治区监察委员会主任提名，任免自治区监察委员会副主任、委员，盟监察委员会主任、副主任、委员", .routine⟩
theorem rule_297a9f0ac344_8 (e : Evidence) :
    completed check_297a9f0ac344_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_297a9f0ac344_8.scope = .yes ∧
    e.identity check_297a9f0ac344_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_297a9f0ac344_8.office check_297a9f0ac344_8.task = .yes ∧
    e.recorded check_297a9f0ac344_8.office check_297a9f0ac344_8.task = .yes ∧ routeCheck check_297a9f0ac344_8.route e = .yes :=
  completed_iff check_297a9f0ac344_8 e
example : tests check_297a9f0ac344_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第九条（节选）　常务委员会根据自治区高级人民法院院长提名，决定铁路运输中级法院院长的任免，任免自治区高级人民法院、盟中级人民法院、铁路运输中级法院副院长、庭长、副庭长、审判委员会委员、审判员，铁路运输基层法院院长、副院长、庭长、副庭长、审判委员会委员、审判员。
指定主体实际经办的核对
-/
def check_297a9f0ac344_9 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据自治区高级人民法院院长提名，决定铁路运输中级法院院长的任免，任免自治区高级人民法院、盟中级人民法院、铁路运输中级法院副院长、庭长、副庭长、审判委员会委员、审判员，铁路运输基层法院院长、副院长、庭长、副庭长、审判委员会委员、审判员", .routine⟩
theorem rule_297a9f0ac344_9 (e : Evidence) :
    completed check_297a9f0ac344_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_297a9f0ac344_9.scope = .yes ∧
    e.identity check_297a9f0ac344_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_297a9f0ac344_9.office check_297a9f0ac344_9.task = .yes ∧
    e.recorded check_297a9f0ac344_9.office check_297a9f0ac344_9.task = .yes ∧ routeCheck check_297a9f0ac344_9.route e = .yes :=
  completed_iff check_297a9f0ac344_9 e
example : tests check_297a9f0ac344_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第十条（节选）　常务委员会根据主任会议提名，决定盟中级人民法院院长的任免。
指定主体实际经办的核对
-/
def check_297a9f0ac344_10 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据主任会议提名，决定盟中级人民法院院长的任免", .routine⟩
theorem rule_297a9f0ac344_10 (e : Evidence) :
    completed check_297a9f0ac344_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_297a9f0ac344_10.scope = .yes ∧
    e.identity check_297a9f0ac344_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_297a9f0ac344_10.office check_297a9f0ac344_10.task = .yes ∧
    e.recorded check_297a9f0ac344_10.office check_297a9f0ac344_10.task = .yes ∧ routeCheck check_297a9f0ac344_10.route e = .yes :=
  completed_iff check_297a9f0ac344_10 e
example : tests check_297a9f0ac344_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第十三条（节选）　常务委员会根据主任会议提名，任免自治区人民代表大会常务委员会副秘书长，办公厅主任、副主任，工作委员会主任、副主任，盟工作委员会主任、副主任、委员。
指定主体实际经办的核对
-/
def check_297a9f0ac344_13 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据主任会议提名，任免自治区人民代表大会常务委员会副秘书长，办公厅主任、副主任，工作委员会主任、副主任，盟工作委员会主任、副主任、委员", .routine⟩
theorem rule_297a9f0ac344_13 (e : Evidence) :
    completed check_297a9f0ac344_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_297a9f0ac344_13.scope = .yes ∧
    e.identity check_297a9f0ac344_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_297a9f0ac344_13.office check_297a9f0ac344_13.task = .yes ∧
    e.recorded check_297a9f0ac344_13.office check_297a9f0ac344_13.task = .yes ∧ routeCheck check_297a9f0ac344_13.route e = .yes :=
  completed_iff check_297a9f0ac344_13 e
example : tests check_297a9f0ac344_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第十七条（节选）　常务委员会根据自治区人民检察院检察长提请，批准设区的市、盟辖旗（县、不设区的市）人民检察院检察长提出的辞职请求。
指定主体实际经办的核对
-/
def check_297a9f0ac344_17 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据自治区人民检察院检察长提请，批准设区的市、盟辖旗（县、不设区的市）人民检察院检察长提出的辞职请求", .routine⟩
theorem rule_297a9f0ac344_17 (e : Evidence) :
    completed check_297a9f0ac344_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_297a9f0ac344_17.scope = .yes ∧
    e.identity check_297a9f0ac344_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_297a9f0ac344_17.office check_297a9f0ac344_17.task = .yes ∧
    e.recorded check_297a9f0ac344_17.office check_297a9f0ac344_17.task = .yes ∧ routeCheck check_297a9f0ac344_17.route e = .yes :=
  completed_iff check_297a9f0ac344_17 e
example : tests check_297a9f0ac344_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第十八条（节选）　常务委员会根据主任会议或者自治区主席提请，决定撤销个别自治区副主席，自治区人民政府秘书长、厅长、委员会主任等政府组成人员的职务。
指定主体实际经办的核对
-/
def check_297a9f0ac344_18 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据主任会议或者自治区主席提请，决定撤销个别自治区副主席，自治区人民政府秘书长、厅长、委员会主任等政府组成人员的职务", .routine⟩
theorem rule_297a9f0ac344_18 (e : Evidence) :
    completed check_297a9f0ac344_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_297a9f0ac344_18.scope = .yes ∧
    e.identity check_297a9f0ac344_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_297a9f0ac344_18.office check_297a9f0ac344_18.task = .yes ∧
    e.recorded check_297a9f0ac344_18.office check_297a9f0ac344_18.task = .yes ∧ routeCheck check_297a9f0ac344_18.route e = .yes :=
  completed_iff check_297a9f0ac344_18 e
example : tests check_297a9f0ac344_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第十九条（节选）　常务委员会根据主任会议或者自治区监察委员会主任提请，决定撤销自治区监察委员会副主任、委员，盟监察委员会主任、副主任、委员的职务。
指定主体实际经办的核对
-/
def check_297a9f0ac344_19 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据主任会议或者自治区监察委员会主任提请，决定撤销自治区监察委员会副主任、委员，盟监察委员会主任、副主任、委员的职务", .routine⟩
theorem rule_297a9f0ac344_19 (e : Evidence) :
    completed check_297a9f0ac344_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_297a9f0ac344_19.scope = .yes ∧
    e.identity check_297a9f0ac344_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_297a9f0ac344_19.office check_297a9f0ac344_19.task = .yes ∧
    e.recorded check_297a9f0ac344_19.office check_297a9f0ac344_19.task = .yes ∧ routeCheck check_297a9f0ac344_19.route e = .yes :=
  completed_iff check_297a9f0ac344_19 e
example : tests check_297a9f0ac344_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第二十条（节选）　常务委员会根据主任会议或者自治区高级人民法院院长提请，决定撤销自治区高级人民法院副院长、庭长、副庭长、审判委员会委员、审判员，盟中级人民法院、铁路运输中级法院、铁路运输基层法院院长、副院长、庭长、副庭长、审判委员会委员、审判员的职务。
指定主体实际经办的核对
-/
def check_297a9f0ac344_20 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据主任会议或者自治区高级人民法院院长提请，决定撤销自治区高级人民法院副院长、庭长、副庭长、审判委员会委员、审判员，盟中级人民法院、铁路运输中级法院、铁路运输基层法院院长、副院长、庭长、副庭长、审判委员会委员、审判员的职务", .routine⟩
theorem rule_297a9f0ac344_20 (e : Evidence) :
    completed check_297a9f0ac344_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_297a9f0ac344_20.scope = .yes ∧
    e.identity check_297a9f0ac344_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_297a9f0ac344_20.office check_297a9f0ac344_20.task = .yes ∧
    e.recorded check_297a9f0ac344_20.office check_297a9f0ac344_20.task = .yes ∧ routeCheck check_297a9f0ac344_20.route e = .yes :=
  completed_iff check_297a9f0ac344_20 e
example : tests check_297a9f0ac344_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第二十一条（节选）　常务委员会根据设区的市、盟辖旗（县、不设区的市）人民代表大会常务委员会报请，批准撤换设区的市中级人民法院、盟辖旗（县、不设区的市）人民法院院长。
指定主体实际经办的核对
-/
def check_297a9f0ac344_21 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据设区的市、盟辖旗（县、不设区的市）人民代表大会常务委员会报请，批准撤换设区的市中级人民法院、盟辖旗（县、不设区的市）人民法院院长", .routine⟩
theorem rule_297a9f0ac344_21 (e : Evidence) :
    completed check_297a9f0ac344_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_297a9f0ac344_21.scope = .yes ∧
    e.identity check_297a9f0ac344_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_297a9f0ac344_21.office check_297a9f0ac344_21.task = .yes ∧
    e.recorded check_297a9f0ac344_21.office check_297a9f0ac344_21.task = .yes ∧ routeCheck check_297a9f0ac344_21.route e = .yes :=
  completed_iff check_297a9f0ac344_21 e
example : tests check_297a9f0ac344_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第二十二条（节选）　常务委员会根据主任会议或者自治区人民检察院检察长提请，决定撤销自治区人民检察院副检察长、检察委员会委员、检察员，自治区人民检察院分院、地区人民检察院、铁路运输基层检察院检察长、副检察长、检察委员会委员、检察员的职务。
指定主体实际经办的核对
-/
def check_297a9f0ac344_22 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据主任会议或者自治区人民检察院检察长提请，决定撤销自治区人民检察院副检察长、检察委员会委员、检察员，自治区人民检察院分院、地区人民检察院、铁路运输基层检察院检察长、副检察长、检察委员会委员、检察员的职务", .routine⟩
theorem rule_297a9f0ac344_22 (e : Evidence) :
    completed check_297a9f0ac344_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_297a9f0ac344_22.scope = .yes ∧
    e.identity check_297a9f0ac344_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_297a9f0ac344_22.office check_297a9f0ac344_22.task = .yes ∧
    e.recorded check_297a9f0ac344_22.office check_297a9f0ac344_22.task = .yes ∧ routeCheck check_297a9f0ac344_22.route e = .yes :=
  completed_iff check_297a9f0ac344_22 e
example : tests check_297a9f0ac344_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第二十四条（节选）　常务委员会根据主任会议提请，决定撤销自治区人民代表大会常务委员会副秘书长，专门委员会个别副主任委员和部分委员，办公厅主任、副主任，工作委员会主任、副主任，代表资格审查委员会主任委员、副主任委员、委员，盟工作委员会主任、副主任、委员的职务。
指定主体实际经办的核对
-/
def check_297a9f0ac344_24 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据主任会议提请，决定撤销自治区人民代表大会常务委员会副秘书长，专门委员会个别副主任委员和部分委员，办公厅主任、副主任，工作委员会主任、副主任，代表资格审查委员会主任委员、副主任委员、委员，盟工作委员会主任、副主任、委员的职务", .routine⟩
theorem rule_297a9f0ac344_24 (e : Evidence) :
    completed check_297a9f0ac344_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_297a9f0ac344_24.scope = .yes ∧
    e.identity check_297a9f0ac344_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_297a9f0ac344_24.office check_297a9f0ac344_24.task = .yes ∧
    e.recorded check_297a9f0ac344_24.office check_297a9f0ac344_24.task = .yes ∧ routeCheck check_297a9f0ac344_24.route e = .yes :=
  completed_iff check_297a9f0ac344_24 e
example : tests check_297a9f0ac344_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第六条（节选）　常务委员会设立办公厅和民族侨务外事工作委员会、内务司法工作委员会、财政经济工作委员会、教育科学文化卫生工作委员会、法制工作委员会、农牧业工作委员会、环境资源城乡建设工作委员会、人事代表选举工作委员会以及常务委员会认为需要设立的其他工作机构。
指定主体实际经办的核对
-/
def check_3f6593e7d9cb_6 : Rule :=
  ⟨"常务委员会", "常务委员会", "设立办公厅和民族侨务外事工作委员会、内务司法工作委员会、财政经济工作委员会、教育科学文化卫生工作委员会、法制工作委员会、农牧业工作委员会、环境资源城乡建设工作委员会、人事代表选举工作委员会以及常务委员会认为需要设立的其他工作机构", .routine⟩
theorem rule_3f6593e7d9cb_6 (e : Evidence) :
    completed check_3f6593e7d9cb_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_3f6593e7d9cb_6.scope = .yes ∧
    e.identity check_3f6593e7d9cb_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3f6593e7d9cb_6.office check_3f6593e7d9cb_6.task = .yes ∧
    e.recorded check_3f6593e7d9cb_6.office check_3f6593e7d9cb_6.task = .yes ∧ routeCheck check_3f6593e7d9cb_6.route e = .yes :=
  completed_iff check_3f6593e7d9cb_6 e
example : tests check_3f6593e7d9cb_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第十条（节选）　常务委员会审议提请自治区人民代表大会制定的自治条例、单行条例和地方性法规。
指定主体实际经办的核对
-/
def check_3f6593e7d9cb_10 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议提请自治区人民代表大会制定的自治条例、单行条例和地方性法规", .routine⟩
theorem rule_3f6593e7d9cb_10 (e : Evidence) :
    completed check_3f6593e7d9cb_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_3f6593e7d9cb_10.scope = .yes ∧
    e.identity check_3f6593e7d9cb_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3f6593e7d9cb_10.office check_3f6593e7d9cb_10.task = .yes ∧
    e.recorded check_3f6593e7d9cb_10.office check_3f6593e7d9cb_10.task = .yes ∧ routeCheck check_3f6593e7d9cb_10.route e = .yes :=
  completed_iff check_3f6593e7d9cb_10 e
example : tests check_3f6593e7d9cb_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第十八条（节选）　常务委员会主持自治区人民代表大会代表的选举，召集自治区人民代表大会会议。
指定主体实际经办的核对
-/
def check_3f6593e7d9cb_18 : Rule :=
  ⟨"常务委员会", "常务委员会", "主持自治区人民代表大会代表的选举，召集自治区人民代表大会会议", .routine⟩
theorem rule_3f6593e7d9cb_18 (e : Evidence) :
    completed check_3f6593e7d9cb_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_3f6593e7d9cb_18.scope = .yes ∧
    e.identity check_3f6593e7d9cb_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3f6593e7d9cb_18.office check_3f6593e7d9cb_18.task = .yes ∧
    e.recorded check_3f6593e7d9cb_18.office check_3f6593e7d9cb_18.task = .yes ∧ routeCheck check_3f6593e7d9cb_18.route e = .yes :=
  completed_iff check_3f6593e7d9cb_18 e
example : tests check_3f6593e7d9cb_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第三条（节选）　盟工作委员会对盟行政公署、盟监察委员会、盟中级人民法院和自治区人民检察院盟分院（包括地区分院）实行法律监督和工作监督。
指定主体实际经办的核对
-/
def check_74bbc57e69f8_3 : Rule :=
  ⟨"盟工作委员会", "盟工作委员会", "对盟行政公署、盟监察委员会、盟中级人民法院和自治区人民检察院盟分院（包括地区分院）实行法律监督和工作监督", .routine⟩
theorem rule_74bbc57e69f8_3 (e : Evidence) :
    completed check_74bbc57e69f8_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_74bbc57e69f8_3.scope = .yes ∧
    e.identity check_74bbc57e69f8_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_74bbc57e69f8_3.office check_74bbc57e69f8_3.task = .yes ∧
    e.recorded check_74bbc57e69f8_3.office check_74bbc57e69f8_3.task = .yes ∧ routeCheck check_74bbc57e69f8_3.route e = .yes :=
  completed_iff check_74bbc57e69f8_3 e
example : tests check_74bbc57e69f8_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第十九条（节选）　企业建立沟通协商机制，通过民主议事会、协商恳谈会、负责人接待日等多种形式，就职工关心的问题和重大事项，与职工开展沟通协商，听取职工意见建议。
指定主体实际经办的核对
-/
def check_29dc5e47fe27_19 : Rule :=
  ⟨"企业", "企业", "建立沟通协商机制，通过民主议事会、协商恳谈会、负责人接待日等多种形式，就职工关心的问题和重大事项，与职工开展沟通协商，听取职工意见建议", .routine⟩
theorem rule_29dc5e47fe27_19 (e : Evidence) :
    completed check_29dc5e47fe27_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_29dc5e47fe27_19.scope = .yes ∧
    e.identity check_29dc5e47fe27_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_29dc5e47fe27_19.office check_29dc5e47fe27_19.task = .yes ∧
    e.recorded check_29dc5e47fe27_19.office check_29dc5e47fe27_19.task = .yes ∧ routeCheck check_29dc5e47fe27_19.route e = .yes :=
  completed_iff check_29dc5e47fe27_19 e
example : tests check_29dc5e47fe27_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第五条（节选）　财政部门负责政府投资资金的预算管理，根据经批准的预算按规定及时足额拨付政府投资资金。
指定主体实际经办的核对
-/
def check_fc13c1e6f29c_5 : Rule :=
  ⟨"财政部门", "财政部门", "负责政府投资资金的预算管理，根据经批准的预算按规定及时足额拨付政府投资资金", .routine⟩
theorem rule_fc13c1e6f29c_5 (e : Evidence) :
    completed check_fc13c1e6f29c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_fc13c1e6f29c_5.scope = .yes ∧
    e.identity check_fc13c1e6f29c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fc13c1e6f29c_5.office check_fc13c1e6f29c_5.task = .yes ∧
    e.recorded check_fc13c1e6f29c_5.office check_fc13c1e6f29c_5.task = .yes ∧ routeCheck check_fc13c1e6f29c_5.route e = .yes :=
  completed_iff check_fc13c1e6f29c_5 e
example : tests check_fc13c1e6f29c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第七条（节选）　自治区人民政府文物行政部门对元上都遗址的保护、管理和利用工作进行指导和监督。
指定主体实际经办的核对
-/
def check_853764cc5acd_7 : Rule :=
  ⟨"自治区人民政府文物行政部门", "自治区人民政府文物行政部门", "对元上都遗址的保护、管理和利用工作进行指导和监督", .routine⟩
theorem rule_853764cc5acd_7 (e : Evidence) :
    completed check_853764cc5acd_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_853764cc5acd_7.scope = .yes ∧
    e.identity check_853764cc5acd_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_853764cc5acd_7.office check_853764cc5acd_7.task = .yes ∧
    e.recorded check_853764cc5acd_7.office check_853764cc5acd_7.task = .yes ∧ routeCheck check_853764cc5acd_7.route e = .yes :=
  completed_iff check_853764cc5acd_7 e
example : tests check_853764cc5acd_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第六条（节选）　苏木乡镇人民政府在旗县级人民政府确定的职责范围内，明确相应的机构或者专职工作人员负责本行政区域内的乡道、村道的相关工作。
指定主体实际经办的核对
-/
def check_96b796410faf_6 : Rule :=
  ⟨"苏木乡镇人民政府", "苏木乡镇人民政府", "在旗县级人民政府确定的职责范围内，明确相应的机构或者专职工作人员负责本行政区域内的乡道、村道的相关工作", .routine⟩
theorem rule_96b796410faf_6 (e : Evidence) :
    completed check_96b796410faf_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_96b796410faf_6.scope = .yes ∧
    e.identity check_96b796410faf_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_96b796410faf_6.office check_96b796410faf_6.task = .yes ∧
    e.recorded check_96b796410faf_6.office check_96b796410faf_6.task = .yes ∧ routeCheck check_96b796410faf_6.route e = .yes :=
  completed_iff check_96b796410faf_6 e
example : tests check_96b796410faf_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第七条（节选）　自治区人民政府司法行政部门和盟行政公署、设区的市人民政府司法行政部门会同办案机关以及相关行政管理部门建立司法鉴定工作协调机制，开展信息交流和情况通报，推动信息共享和数据互联互通，规范和保障司法鉴定活动。
指定主体共同办理的核对
-/
def check_0db48b5bed72_7 : Rule :=
  ⟨"自治区人民政府司法行政部门和盟行政公署、设区的市人民政府司法行政部门", "自治区人民政府司法行政部门和盟行政公署、设区的市人民政府司法行政部门", "会同办案机关以及相关行政管理部门建立司法鉴定工作协调机制，开展信息交流和情况通报，推动信息共享和数据互联互通，规范和保障司法鉴定活动", .coordination⟩
theorem rule_0db48b5bed72_7 (e : Evidence) :
    completed check_0db48b5bed72_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_0db48b5bed72_7.scope = .yes ∧
    e.identity check_0db48b5bed72_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0db48b5bed72_7.office check_0db48b5bed72_7.task = .yes ∧
    e.recorded check_0db48b5bed72_7.office check_0db48b5bed72_7.task = .yes ∧ routeCheck check_0db48b5bed72_7.route e = .yes :=
  completed_iff check_0db48b5bed72_7 e
example : tests check_0db48b5bed72_7 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第七条（节选）　本级地方财政确有困难，由上级财政给予适当补贴。
指定主体实际经办的核对
-/
def check_7af522fa468a_7 : Rule :=
  ⟨"本级地方财政确有困难，由", "上级财政", "给予适当补贴", .routine⟩
theorem rule_7af522fa468a_7 (e : Evidence) :
    completed check_7af522fa468a_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_7af522fa468a_7.scope = .yes ∧
    e.identity check_7af522fa468a_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7af522fa468a_7.office check_7af522fa468a_7.task = .yes ∧
    e.recorded check_7af522fa468a_7.office check_7af522fa468a_7.task = .yes ∧ routeCheck check_7af522fa468a_7.route e = .yes :=
  completed_iff check_7af522fa468a_7 e
example : tests check_7af522fa468a_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第九条（节选）　自治区、设区的市人民代表大会常务委员会主持本级人民代表大会代表的选举。
指定主体实际经办的核对
-/
def check_7af522fa468a_9 : Rule :=
  ⟨"自治区、设区的市人民代表大会常务委员会", "自治区、设区的市人民代表大会常务委员会", "主持本级人民代表大会代表的选举", .routine⟩
theorem rule_7af522fa468a_9 (e : Evidence) :
    completed check_7af522fa468a_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_7af522fa468a_9.scope = .yes ∧
    e.identity check_7af522fa468a_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7af522fa468a_9.office check_7af522fa468a_9.task = .yes ∧
    e.recorded check_7af522fa468a_9.office check_7af522fa468a_9.task = .yes ∧ routeCheck check_7af522fa468a_9.route e = .yes :=
  completed_iff check_7af522fa468a_9 e
example : tests check_7af522fa468a_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第六条（节选）　各级人民政府对本行政区域的声环境质量负责，采取有效措施，改善声环境质量。
指定主体实际经办的核对
-/
def check_66d365ca3cf3_6 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对本行政区域的声环境质量负责，采取有效措施，改善声环境质量", .routine⟩
theorem rule_66d365ca3cf3_6 (e : Evidence) :
    completed check_66d365ca3cf3_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_66d365ca3cf3_6.scope = .yes ∧
    e.identity check_66d365ca3cf3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_66d365ca3cf3_6.office check_66d365ca3cf3_6.task = .yes ∧
    e.recorded check_66d365ca3cf3_6.office check_66d365ca3cf3_6.task = .yes ∧ routeCheck check_66d365ca3cf3_6.route e = .yes :=
  completed_iff check_66d365ca3cf3_6 e
example : tests check_66d365ca3cf3_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第七条（节选）　自治区人民政府、盟行政公署、设区的市人民政府生态环境主管部门对本行政区域内固体废物污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_36263f3e8730_7 : Rule :=
  ⟨"自治区人民政府、盟行政公署、设区的市人民政府生态环境主管部门", "自治区人民政府、盟行政公署、设区的市人民政府生态环境主管部门", "对本行政区域内固体废物污染防治工作实施统一监督管理", .routine⟩
theorem rule_36263f3e8730_7 (e : Evidence) :
    completed check_36263f3e8730_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_36263f3e8730_7.scope = .yes ∧
    e.identity check_36263f3e8730_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_36263f3e8730_7.office check_36263f3e8730_7.task = .yes ∧
    e.recorded check_36263f3e8730_7.office check_36263f3e8730_7.task = .yes ∧ routeCheck check_36263f3e8730_7.route e = .yes :=
  completed_iff check_36263f3e8730_7 e
example : tests check_36263f3e8730_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第五条（节选）　自治区人民政府地方金融监督管理部门负责自治区行政区域内地方金融组织及其活动的监督管理，组织、协调、指导地方金融风险防范与处置、地方金融促进与发展等工作。
指定主体实际经办的核对
-/
def check_a9879d8c88d0_5 : Rule :=
  ⟨"自治区人民政府地方金融监督管理部门", "自治区人民政府地方金融监督管理部门", "负责自治区行政区域内地方金融组织及其活动的监督管理，组织、协调、指导地方金融风险防范与处置、地方金融促进与发展等工作", .routine⟩
theorem rule_a9879d8c88d0_5 (e : Evidence) :
    completed check_a9879d8c88d0_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a9879d8c88d0_5.scope = .yes ∧
    e.identity check_a9879d8c88d0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a9879d8c88d0_5.office check_a9879d8c88d0_5.task = .yes ∧
    e.recorded check_a9879d8c88d0_5.office check_a9879d8c88d0_5.task = .yes ∧ routeCheck check_a9879d8c88d0_5.route e = .yes :=
  completed_iff check_a9879d8c88d0_5 e
example : tests check_a9879d8c88d0_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第三十五条（节选）　起付标准、最高支付限额以及支付比例，由统筹地区人民政府确定。
指定主体实际经办的核对
-/
def check_0900a18a86fb_35 : Rule :=
  ⟨"起付标准、最高支付限额以及支付比例，由", "统筹地区人民政府", "确定", .routine⟩
theorem rule_0900a18a86fb_35 (e : Evidence) :
    completed check_0900a18a86fb_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_0900a18a86fb_35.scope = .yes ∧
    e.identity check_0900a18a86fb_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0900a18a86fb_35.office check_0900a18a86fb_35.task = .yes ∧
    e.recorded check_0900a18a86fb_35.office check_0900a18a86fb_35.task = .yes ∧ routeCheck check_0900a18a86fb_35.route e = .yes :=
  completed_iff check_0900a18a86fb_35 e
example : tests check_0900a18a86fb_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第十二条（节选）　自治区人民政府生态环境主管部门根据主体功能区划、区域大气环境质量状况和大气污染传输扩散规律，划定自治区的大气污染防治重点区域，统筹协调重点区域内的大气污染联防联控工作。
指定主体实际经办的核对
-/
def check_d4b55fb3a4a9_12 : Rule :=
  ⟨"自治区人民政府生态环境主管部门", "自治区人民政府生态环境主管部门", "根据主体功能区划、区域大气环境质量状况和大气污染传输扩散规律，划定自治区的大气污染防治重点区域，统筹协调重点区域内的大气污染联防联控工作", .routine⟩
theorem rule_d4b55fb3a4a9_12 (e : Evidence) :
    completed check_d4b55fb3a4a9_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4b55fb3a4a9_12.scope = .yes ∧
    e.identity check_d4b55fb3a4a9_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4b55fb3a4a9_12.office check_d4b55fb3a4a9_12.task = .yes ∧
    e.recorded check_d4b55fb3a4a9_12.office check_d4b55fb3a4a9_12.task = .yes ∧ routeCheck check_d4b55fb3a4a9_12.route e = .yes :=
  completed_iff check_d4b55fb3a4a9_12 e
example : tests check_d4b55fb3a4a9_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第九条（节选）　各级人民政府对在国家通用语言文字事业发展中做出突出贡献的组织或者个人，给予表彰和奖励。
指定主体实际经办的核对
-/
def check_8b478eeaee30_9 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对在国家通用语言文字事业发展中做出突出贡献的组织或者个人，给予表彰和奖励", .routine⟩
theorem rule_8b478eeaee30_9 (e : Evidence) :
    completed check_8b478eeaee30_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_8b478eeaee30_9.scope = .yes ∧
    e.identity check_8b478eeaee30_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8b478eeaee30_9.office check_8b478eeaee30_9.task = .yes ∧
    e.recorded check_8b478eeaee30_9.office check_8b478eeaee30_9.task = .yes ∧ routeCheck check_8b478eeaee30_9.route e = .yes :=
  completed_iff check_8b478eeaee30_9 e
example : tests check_8b478eeaee30_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第二十五条（节选）　在国土空间规划确定的城市和村庄、集镇建设用地规模范围内，为实施该规划而将基本农田以外的农用地转为建设用地的，由盟行政公署、设区的市人民政府、旗县级人民政府组织自然资源等部门拟订农用地转用方案，按土地利用年度计划分批次报有批准权的人民政府或者其授权的机关批准。
指定主体实际经办的核对
-/
def check_6e04ed47fe64_25 : Rule :=
  ⟨"在国土空间规划确定的城市和村庄、集镇建设用地规模范围内，为实施该规划而将基本农田以外的农用地转为建设用地的，由", "盟行政公署、设区的市人民政府、旗县级人民政府", "组织自然资源等部门拟订农用地转用方案，按土地利用年度计划分批次报有批准权的人民政府或者其授权的机关批准", .routine⟩
theorem rule_6e04ed47fe64_25 (e : Evidence) :
    completed check_6e04ed47fe64_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_6e04ed47fe64_25.scope = .yes ∧
    e.identity check_6e04ed47fe64_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6e04ed47fe64_25.office check_6e04ed47fe64_25.task = .yes ∧
    e.recorded check_6e04ed47fe64_25.office check_6e04ed47fe64_25.task = .yes ∧ routeCheck check_6e04ed47fe64_25.route e = .yes :=
  completed_iff check_6e04ed47fe64_25 e
example : tests check_6e04ed47fe64_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第八条（节选）　嘎查村民委员会向嘎查村民会议、嘎查村民代表会议负责并报告工作。
指定主体实际经办的核对
-/
def check_701d4899eb57_8 : Rule :=
  ⟨"嘎查村民委员会", "嘎查村民委员会", "向嘎查村民会议、嘎查村民代表会议负责并报告工作", .routine⟩
theorem rule_701d4899eb57_8 (e : Evidence) :
    completed check_701d4899eb57_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_701d4899eb57_8.scope = .yes ∧
    e.identity check_701d4899eb57_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_701d4899eb57_8.office check_701d4899eb57_8.task = .yes ∧
    e.recorded check_701d4899eb57_8.office check_701d4899eb57_8.task = .yes ∧ routeCheck check_701d4899eb57_8.route e = .yes :=
  completed_iff check_701d4899eb57_8 e
example : tests check_701d4899eb57_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第六条（节选）　林长制成员单位按照分工履行职责，落实林长制有关工作。
指定主体实际经办的核对
-/
def check_b5fc6387a56f_6 : Rule :=
  ⟨"林长制成员单位", "林长制成员单位", "按照分工履行职责，落实林长制有关工作", .routine⟩
theorem rule_b5fc6387a56f_6 (e : Evidence) :
    completed check_b5fc6387a56f_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_b5fc6387a56f_6.scope = .yes ∧
    e.identity check_b5fc6387a56f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b5fc6387a56f_6.office check_b5fc6387a56f_6.task = .yes ∧
    e.recorded check_b5fc6387a56f_6.office check_b5fc6387a56f_6.task = .yes ∧ routeCheck check_b5fc6387a56f_6.route e = .yes :=
  completed_iff check_b5fc6387a56f_6 e
example : tests check_b5fc6387a56f_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第三十九条（节选）　各级审计、财政部门对就业补助资金的使用情况进行监督检查，确保资金专款专用。
指定主体实际经办的核对
-/
def check_2f69495977ac_39 : Rule :=
  ⟨"各级审计、财政部门", "各级审计、财政部门", "对就业补助资金的使用情况进行监督检查，确保资金专款专用", .routine⟩
theorem rule_2f69495977ac_39 (e : Evidence) :
    completed check_2f69495977ac_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_2f69495977ac_39.scope = .yes ∧
    e.identity check_2f69495977ac_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2f69495977ac_39.office check_2f69495977ac_39.task = .yes ∧
    e.recorded check_2f69495977ac_39.office check_2f69495977ac_39.task = .yes ∧ routeCheck check_2f69495977ac_39.route e = .yes :=
  completed_iff check_2f69495977ac_39 e
example : tests check_2f69495977ac_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第七十六条（节选）　民办学校中的中国共产党基层组织依照法律、行政法规和国家有关规定参与民办学校重大决策并实施监督。
指定主体实际经办的核对
-/
def check_b3f9693070ff_76 : Rule :=
  ⟨"民办学校中的中国共产党基层组织", "民办学校中的中国共产党基层组织", "依照法律、行政法规和国家有关规定参与民办学校重大决策并实施监督", .routine⟩
theorem rule_b3f9693070ff_76 (e : Evidence) :
    completed check_b3f9693070ff_76 e = true ↔ e.sameMatter = true ∧ e.conditions check_b3f9693070ff_76.scope = .yes ∧
    e.identity check_b3f9693070ff_76.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b3f9693070ff_76.office check_b3f9693070ff_76.task = .yes ∧
    e.recorded check_b3f9693070ff_76.office check_b3f9693070ff_76.task = .yes ∧ routeCheck check_b3f9693070ff_76.route e = .yes :=
  completed_iff check_b3f9693070ff_76 e
example : tests check_b3f9693070ff_76 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第二十四条（节选）　常务委员会决定授予旗县级的荣誉称号。
指定主体作出决定的核对
-/
def check_af4a7468d5b3_24 : Rule :=
  ⟨"常务委员会", "常务委员会", "决定授予旗县级的荣誉称号", .decision⟩
theorem rule_af4a7468d5b3_24 (e : Evidence) :
    completed check_af4a7468d5b3_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_af4a7468d5b3_24.scope = .yes ∧
    e.identity check_af4a7468d5b3_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_af4a7468d5b3_24.office check_af4a7468d5b3_24.task = .yes ∧
    e.recorded check_af4a7468d5b3_24.office check_af4a7468d5b3_24.task = .yes ∧ routeCheck check_af4a7468d5b3_24.route e = .yes :=
  completed_iff check_af4a7468d5b3_24 e
example : tests check_af4a7468d5b3_24 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第三条（节选）　常务委员会审议议案、决定事项，实行民主集中制原则，集体行使职权。
指定主体实际经办的核对
-/
def check_875b7914b391_3 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定事项，实行民主集中制原则，集体行使职权", .routine⟩
theorem rule_875b7914b391_3 (e : Evidence) :
    completed check_875b7914b391_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_875b7914b391_3.scope = .yes ∧
    e.identity check_875b7914b391_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_875b7914b391_3.office check_875b7914b391_3.task = .yes ∧
    e.recorded check_875b7914b391_3.office check_875b7914b391_3.task = .yes ∧ routeCheck check_875b7914b391_3.route e = .yes :=
  completed_iff check_875b7914b391_3 e
example : tests check_875b7914b391_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第三十七条（节选）　自治区鼓励民营经济组织开展或者参与标准化工作，制定高于推荐性标准相关技术要求和具有国际先进水平的企业标准，引导民营经济组织将科技创新成果转化为企业标准。
指定主体实际经办的核对
-/
def check_0905180b55ea_37 : Rule :=
  ⟨"自治区鼓励民营经济组织", "自治区鼓励民营经济组织", "开展或者参与标准化工作，制定高于推荐性标准相关技术要求和具有国际先进水平的企业标准，引导民营经济组织将科技创新成果转化为企业标准", .routine⟩
theorem rule_0905180b55ea_37 (e : Evidence) :
    completed check_0905180b55ea_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_0905180b55ea_37.scope = .yes ∧
    e.identity check_0905180b55ea_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0905180b55ea_37.office check_0905180b55ea_37.task = .yes ∧
    e.recorded check_0905180b55ea_37.office check_0905180b55ea_37.task = .yes ∧ routeCheck check_0905180b55ea_37.route e = .yes :=
  completed_iff check_0905180b55ea_37 e
example : tests check_0905180b55ea_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第二十七条（节选）　市场监督管理部门对法定、授权的计量检定机构进行监督管理。
指定主体实际经办的核对
-/
def check_67c8054eef66_27 : Rule :=
  ⟨"市场监督管理部门", "市场监督管理部门", "对法定、授权的计量检定机构进行监督管理", .routine⟩
theorem rule_67c8054eef66_27 (e : Evidence) :
    completed check_67c8054eef66_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_67c8054eef66_27.scope = .yes ∧
    e.identity check_67c8054eef66_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_67c8054eef66_27.office check_67c8054eef66_27.task = .yes ∧
    e.recorded check_67c8054eef66_27.office check_67c8054eef66_27.task = .yes ∧ routeCheck check_67c8054eef66_27.route e = .yes :=
  completed_iff check_67c8054eef66_27 e
example : tests check_67c8054eef66_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第十条（节选）　各级人民政府负责本行政区域内革命文物保护利用工作，承担革命文物保护利用的主体责任。
指定主体实际经办的核对
-/
def check_2076cf565ee9_10 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "负责本行政区域内革命文物保护利用工作，承担革命文物保护利用的主体责任", .routine⟩
theorem rule_2076cf565ee9_10 (e : Evidence) :
    completed check_2076cf565ee9_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_2076cf565ee9_10.scope = .yes ∧
    e.identity check_2076cf565ee9_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2076cf565ee9_10.office check_2076cf565ee9_10.task = .yes ∧
    e.recorded check_2076cf565ee9_10.office check_2076cf565ee9_10.task = .yes ∧ routeCheck check_2076cf565ee9_10.route e = .yes :=
  completed_iff check_2076cf565ee9_10 e
example : tests check_2076cf565ee9_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第八条（节选）　自治区人民代表大会常务委员会盟工作委员会听取和审查本盟财政预算决算草案及相关报告，提出意见，并监督其执行情况。
指定主体实际经办的核对
-/
def check_2d1d29bf5950_8 : Rule :=
  ⟨"自治区人民代表大会常务委员会盟工作委员会", "自治区人民代表大会常务委员会盟工作委员会", "听取和审查本盟财政预算决算草案及相关报告，提出意见，并监督其执行情况", .routine⟩
theorem rule_2d1d29bf5950_8 (e : Evidence) :
    completed check_2d1d29bf5950_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_2d1d29bf5950_8.scope = .yes ∧
    e.identity check_2d1d29bf5950_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2d1d29bf5950_8.office check_2d1d29bf5950_8.task = .yes ∧
    e.recorded check_2d1d29bf5950_8.office check_2d1d29bf5950_8.task = .yes ∧ routeCheck check_2d1d29bf5950_8.route e = .yes :=
  completed_iff check_2d1d29bf5950_8 e
example : tests check_2d1d29bf5950_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
