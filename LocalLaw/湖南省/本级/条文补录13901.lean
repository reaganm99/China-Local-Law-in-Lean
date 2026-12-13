import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《《湖南省实施<中华人民共和国种子法>办法》》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df6bde4114de1
原文节选
第十四条（节选）　（四）属于认定品种的，由省林木品种审定委员会确认后予以撤销，发布撤销公告。
指定主体实际经办的核对
-/
def check_9e61bd5e16bb_14 : Rule :=
  ⟨"（四）属于认定品种的，由", "省林木品种审定委员会", "确认后予以撤销，发布撤销公告", .routine⟩
theorem rule_9e61bd5e16bb_14 (e : Evidence) :
    completed check_9e61bd5e16bb_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_9e61bd5e16bb_14.scope = .yes ∧
    e.identity check_9e61bd5e16bb_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9e61bd5e16bb_14.office check_9e61bd5e16bb_14.task = .yes ∧
    e.recorded check_9e61bd5e16bb_14.office check_9e61bd5e16bb_14.task = .yes ∧ routeCheck check_9e61bd5e16bb_14.route e = .yes :=
  completed_iff check_9e61bd5e16bb_14 e
example : tests check_9e61bd5e16bb_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第五条（节选）　省人民代表大会常务委员会根据省监察委员会主任的提请，任免省监察委员会副主任、委员。
指定主体实际经办的核对
-/
def check_6b30b4b9e108_5 : Rule :=
  ⟨"省人民代表大会常务委员会", "省人民代表大会常务委员会", "根据省监察委员会主任的提请，任免省监察委员会副主任、委员", .routine⟩
theorem rule_6b30b4b9e108_5 (e : Evidence) :
    completed check_6b30b4b9e108_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b30b4b9e108_5.scope = .yes ∧
    e.identity check_6b30b4b9e108_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b30b4b9e108_5.office check_6b30b4b9e108_5.task = .yes ∧
    e.recorded check_6b30b4b9e108_5.office check_6b30b4b9e108_5.task = .yes ∧ routeCheck check_6b30b4b9e108_5.route e = .yes :=
  completed_iff check_6b30b4b9e108_5 e
example : tests check_6b30b4b9e108_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第六条（节选）　省人民代表大会常务委员会根据省高级人民法院院长的提请，任免省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员以及长沙、衡阳、怀化铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员。
指定主体实际经办的核对
-/
def check_6b30b4b9e108_6 : Rule :=
  ⟨"省人民代表大会常务委员会", "省人民代表大会常务委员会", "根据省高级人民法院院长的提请，任免省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员以及长沙、衡阳、怀化铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员", .routine⟩
theorem rule_6b30b4b9e108_6 (e : Evidence) :
    completed check_6b30b4b9e108_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b30b4b9e108_6.scope = .yes ∧
    e.identity check_6b30b4b9e108_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b30b4b9e108_6.office check_6b30b4b9e108_6.task = .yes ∧
    e.recorded check_6b30b4b9e108_6.office check_6b30b4b9e108_6.task = .yes ∧ routeCheck check_6b30b4b9e108_6.route e = .yes :=
  completed_iff check_6b30b4b9e108_6 e
example : tests check_6b30b4b9e108_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第八条（节选）　省人民代表大会常务委员会根据设区的市、自治州人民代表大会常务委员会的报请，批准撤换设区的市、自治州中级人民法院院长。
指定主体实际经办的核对
-/
def check_6b30b4b9e108_8 : Rule :=
  ⟨"省人民代表大会常务委员会", "省人民代表大会常务委员会", "根据设区的市、自治州人民代表大会常务委员会的报请，批准撤换设区的市、自治州中级人民法院院长", .routine⟩
theorem rule_6b30b4b9e108_8 (e : Evidence) :
    completed check_6b30b4b9e108_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b30b4b9e108_8.scope = .yes ∧
    e.identity check_6b30b4b9e108_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b30b4b9e108_8.office check_6b30b4b9e108_8.task = .yes ∧
    e.recorded check_6b30b4b9e108_8.office check_6b30b4b9e108_8.task = .yes ∧ routeCheck check_6b30b4b9e108_8.route e = .yes :=
  completed_iff check_6b30b4b9e108_8 e
example : tests check_6b30b4b9e108_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第九条（节选）　省人民代表大会常务委员会根据省人民检察院检察长的提请，任免省人民检察院副检察长、检察委员会委员、检察员以及长沙、衡阳、怀化铁路运输检察院检察长、副检察长、检察委员会委员、检察员。
指定主体实际经办的核对
-/
def check_6b30b4b9e108_9 : Rule :=
  ⟨"省人民代表大会常务委员会", "省人民代表大会常务委员会", "根据省人民检察院检察长的提请，任免省人民检察院副检察长、检察委员会委员、检察员以及长沙、衡阳、怀化铁路运输检察院检察长、副检察长、检察委员会委员、检察员", .routine⟩
theorem rule_6b30b4b9e108_9 (e : Evidence) :
    completed check_6b30b4b9e108_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b30b4b9e108_9.scope = .yes ∧
    e.identity check_6b30b4b9e108_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b30b4b9e108_9.office check_6b30b4b9e108_9.task = .yes ∧
    e.recorded check_6b30b4b9e108_9.office check_6b30b4b9e108_9.task = .yes ∧ routeCheck check_6b30b4b9e108_9.route e = .yes :=
  completed_iff check_6b30b4b9e108_9 e
example : tests check_6b30b4b9e108_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第三十六条（节选）　具体差额数由省人民代表大会在选举办法中规定。
指定主体实际经办的核对
-/
def check_af71b7de1f3a_36 : Rule :=
  ⟨"具体差额数由", "省人民代表大会", "在选举办法中规定", .routine⟩
theorem rule_af71b7de1f3a_36 (e : Evidence) :
    completed check_af71b7de1f3a_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_af71b7de1f3a_36.scope = .yes ∧
    e.identity check_af71b7de1f3a_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_af71b7de1f3a_36.office check_af71b7de1f3a_36.task = .yes ∧
    e.recorded check_af71b7de1f3a_36.office check_af71b7de1f3a_36.task = .yes ∧ routeCheck check_af71b7de1f3a_36.route e = .yes :=
  completed_iff check_af71b7de1f3a_36 e
example : tests check_af71b7de1f3a_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第三条（节选）　移民工作实行政府领导、分级负责、县为基础、项目法人参与的管理体制。
指定主体实际经办的核对
-/
def check_154248f7cd84_3 : Rule :=
  ⟨"移民工作实行政府", "移民工作实行政府", "领导、分级负责、县为基础、项目法人参与的管理体制", .routine⟩
theorem rule_154248f7cd84_3 (e : Evidence) :
    completed check_154248f7cd84_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_154248f7cd84_3.scope = .yes ∧
    e.identity check_154248f7cd84_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_154248f7cd84_3.office check_154248f7cd84_3.task = .yes ∧
    e.recorded check_154248f7cd84_3.office check_154248f7cd84_3.task = .yes ∧ routeCheck check_154248f7cd84_3.route e = .yes :=
  completed_iff check_154248f7cd84_3 e
example : tests check_154248f7cd84_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第二条（节选）　其他负责人对各自职责范围内的安全生产工作负责。
指定主体实际经办的核对
-/
def check_a33ab50857a3_2 : Rule :=
  ⟨"其他负责人", "其他负责人", "对各自职责范围内的安全生产工作负责", .routine⟩
theorem rule_a33ab50857a3_2 (e : Evidence) :
    completed check_a33ab50857a3_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_a33ab50857a3_2.scope = .yes ∧
    e.identity check_a33ab50857a3_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a33ab50857a3_2.office check_a33ab50857a3_2.task = .yes ∧
    e.recorded check_a33ab50857a3_2.office check_a33ab50857a3_2.task = .yes ∧ routeCheck check_a33ab50857a3_2.route e = .yes :=
  completed_iff check_a33ab50857a3_2 e
example : tests check_a33ab50857a3_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第三条（节选）　不设区的市、市辖区的人民政府或者街道办事处和乡、民族乡、镇的人民政府对居民委员会的工作给予指导、支持和帮助。
指定主体实际经办的核对
-/
def check_6751b24836d2_3 : Rule :=
  ⟨"不设区的市、市辖区的人民政府或者街道办事处和乡、民族乡、镇的人民政府", "不设区的市、市辖区的人民政府或者街道办事处和乡、民族乡、镇的人民政府", "对居民委员会的工作给予指导、支持和帮助", .routine⟩
theorem rule_6751b24836d2_3 (e : Evidence) :
    completed check_6751b24836d2_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_6751b24836d2_3.scope = .yes ∧
    e.identity check_6751b24836d2_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6751b24836d2_3.office check_6751b24836d2_3.task = .yes ∧
    e.recorded check_6751b24836d2_3.office check_6751b24836d2_3.task = .yes ∧ routeCheck check_6751b24836d2_3.route e = .yes :=
  completed_iff check_6751b24836d2_3 e
example : tests check_6751b24836d2_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第十七条（节选）　工会依法监督企业、事业单位劳动安全卫生措施的落实和经费的提取与使用，监督检查企业、事业单位的职业病防治工作。
指定主体实际经办的核对
-/
def check_5b42be4ab311_17 : Rule :=
  ⟨"工会", "工会", "依法监督企业、事业单位劳动安全卫生措施的落实和经费的提取与使用，监督检查企业、事业单位的职业病防治工作", .routine⟩
theorem rule_5b42be4ab311_17 (e : Evidence) :
    completed check_5b42be4ab311_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b42be4ab311_17.scope = .yes ∧
    e.identity check_5b42be4ab311_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b42be4ab311_17.office check_5b42be4ab311_17.task = .yes ∧
    e.recorded check_5b42be4ab311_17.office check_5b42be4ab311_17.task = .yes ∧ routeCheck check_5b42be4ab311_17.route e = .yes :=
  completed_iff check_5b42be4ab311_17 e
example : tests check_5b42be4ab311_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第二十三条（节选）　地方各级总工会监督涉及职工切身利益的社会保险基金、住房公积金的管理和居民最低生活保障等社会保障制度的实施。
指定主体实际经办的核对
-/
def check_5b42be4ab311_23 : Rule :=
  ⟨"地方各级总工会", "地方各级总工会", "监督涉及职工切身利益的社会保险基金、住房公积金的管理和居民最低生活保障等社会保障制度的实施", .routine⟩
theorem rule_5b42be4ab311_23 (e : Evidence) :
    completed check_5b42be4ab311_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b42be4ab311_23.scope = .yes ∧
    e.identity check_5b42be4ab311_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b42be4ab311_23.office check_5b42be4ab311_23.task = .yes ∧
    e.recorded check_5b42be4ab311_23.office check_5b42be4ab311_23.task = .yes ∧ routeCheck check_5b42be4ab311_23.route e = .yes :=
  completed_iff check_5b42be4ab311_23 e
example : tests check_5b42be4ab311_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第十五条（节选）　依照《母婴保健法》第十九条规定施行终止妊娠或者结扎手术的，接受免费服务，具体办法由自治州、设区的市人民政府或者县级人民政府规定。
指定主体实际经办的核对
-/
def check_d836c11ece02_15 : Rule :=
  ⟨"依照《母婴保健法》第十九条规定施行终止妊娠或者结扎手术的，接受免费服务，具体办法由", "自治州、设区的市人民政府或者县级人民政府", "规定", .routine⟩
theorem rule_d836c11ece02_15 (e : Evidence) :
    completed check_d836c11ece02_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_d836c11ece02_15.scope = .yes ∧
    e.identity check_d836c11ece02_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d836c11ece02_15.office check_d836c11ece02_15.task = .yes ∧
    e.recorded check_d836c11ece02_15.office check_d836c11ece02_15.task = .yes ∧ routeCheck check_d836c11ece02_15.route e = .yes :=
  completed_iff check_d836c11ece02_15 e
example : tests check_d836c11ece02_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第三条（节选）　各级人民政府领导本行政区域内的献血工作，统一规划并组织、协调有关部门共同做好献血工作。
指定主体实际经办的核对
-/
def check_47a5c4ea0190_3 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "领导本行政区域内的献血工作，统一规划并组织、协调有关部门共同做好献血工作", .routine⟩
theorem rule_47a5c4ea0190_3 (e : Evidence) :
    completed check_47a5c4ea0190_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_47a5c4ea0190_3.scope = .yes ∧
    e.identity check_47a5c4ea0190_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_47a5c4ea0190_3.office check_47a5c4ea0190_3.task = .yes ∧
    e.recorded check_47a5c4ea0190_3.office check_47a5c4ea0190_3.task = .yes ∧ routeCheck check_47a5c4ea0190_3.route e = .yes :=
  completed_iff check_47a5c4ea0190_3 e
example : tests check_47a5c4ea0190_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第十条（节选）　矿长和主管安全、生产、技术工作的副矿长，由矿山安全生产监督管理部门会同矿山企业主管部门进行安全技术业务资格考核。
指定主体共同办理的核对
-/
def check_fd41d37ee818_10 : Rule :=
  ⟨"矿长和主管安全、生产、技术工作的副矿长，由", "矿山安全生产监督管理部门", "会同矿山企业主管部门进行安全技术业务资格考核", .coordination⟩
theorem rule_fd41d37ee818_10 (e : Evidence) :
    completed check_fd41d37ee818_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_fd41d37ee818_10.scope = .yes ∧
    e.identity check_fd41d37ee818_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fd41d37ee818_10.office check_fd41d37ee818_10.task = .yes ∧
    e.recorded check_fd41d37ee818_10.office check_fd41d37ee818_10.task = .yes ∧ routeCheck check_fd41d37ee818_10.route e = .yes :=
  completed_iff check_fd41d37ee818_10 e
example : tests check_fd41d37ee818_10 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第三十四条（节选）　具体办法由省人民政府制定。
指定主体实际经办的核对
-/
def check_796b1feae33f_34 : Rule :=
  ⟨"具体办法由", "省人民政府", "制定", .routine⟩
theorem rule_796b1feae33f_34 (e : Evidence) :
    completed check_796b1feae33f_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_796b1feae33f_34.scope = .yes ∧
    e.identity check_796b1feae33f_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_796b1feae33f_34.office check_796b1feae33f_34.task = .yes ∧
    e.recorded check_796b1feae33f_34.office check_796b1feae33f_34.task = .yes ∧ routeCheck check_796b1feae33f_34.route e = .yes :=
  completed_iff check_796b1feae33f_34 e
example : tests check_796b1feae33f_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第十三条（节选）　审计机关对国有独资企业、国有资产占控股地位或者主导地位的企业的资产、负债损益及资产涉及社会公众利益的集体经济组织进行审计监督。
指定主体实际经办的核对
-/
def check_eea4adf1c38c_13 : Rule :=
  ⟨"审计机关", "审计机关", "对国有独资企业、国有资产占控股地位或者主导地位的企业的资产、负债损益及资产涉及社会公众利益的集体经济组织进行审计监督", .routine⟩
theorem rule_eea4adf1c38c_13 (e : Evidence) :
    completed check_eea4adf1c38c_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_eea4adf1c38c_13.scope = .yes ∧
    e.identity check_eea4adf1c38c_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eea4adf1c38c_13.office check_eea4adf1c38c_13.task = .yes ∧
    e.recorded check_eea4adf1c38c_13.office check_eea4adf1c38c_13.task = .yes ∧ routeCheck check_eea4adf1c38c_13.route e = .yes :=
  completed_iff check_eea4adf1c38c_13 e
example : tests check_eea4adf1c38c_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第二十三条（节选）　审计机关对社会会计中介机构从事的资产评估、验资、验证、会计等业务出具的证明文件是否真实、合法进行监督检查。
指定主体实际经办的核对
-/
def check_eea4adf1c38c_23 : Rule :=
  ⟨"审计机关", "审计机关", "对社会会计中介机构从事的资产评估、验资、验证、会计等业务出具的证明文件是否真实、合法进行监督检查", .routine⟩
theorem rule_eea4adf1c38c_23 (e : Evidence) :
    completed check_eea4adf1c38c_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_eea4adf1c38c_23.scope = .yes ∧
    e.identity check_eea4adf1c38c_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eea4adf1c38c_23.office check_eea4adf1c38c_23.task = .yes ∧
    e.recorded check_eea4adf1c38c_23.office check_eea4adf1c38c_23.task = .yes ∧ routeCheck check_eea4adf1c38c_23.route e = .yes :=
  completed_iff check_eea4adf1c38c_23 e
example : tests check_eea4adf1c38c_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第三条（节选）　爱国卫生工作实行政府领导、部门负责、群众参与、科学治理、社会监督的方针。
指定主体实际经办的核对
-/
def check_e37cac71110d_3 : Rule :=
  ⟨"爱国卫生工作实行政府", "爱国卫生工作实行政府", "领导、部门负责、群众参与、科学治理、社会监督的方针", .routine⟩
theorem rule_e37cac71110d_3 (e : Evidence) :
    completed check_e37cac71110d_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_e37cac71110d_3.scope = .yes ∧
    e.identity check_e37cac71110d_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e37cac71110d_3.office check_e37cac71110d_3.task = .yes ∧
    e.recorded check_e37cac71110d_3.office check_e37cac71110d_3.task = .yes ∧ routeCheck check_e37cac71110d_3.route e = .yes :=
  completed_iff check_e37cac71110d_3 e
example : tests check_e37cac71110d_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第三十九条（节选）　电力行政主管部门依法对电力企业和用户遵守电力法律、法规的情况进行监督检查，协调处理电力设施保护和供用电秩序方面的纠纷，维护公共安全、公共利益以及电力企业和用户的合法权益。
指定主体实际经办的核对
-/
def check_bde946273f03_39 : Rule :=
  ⟨"电力行政主管部门", "电力行政主管部门", "依法对电力企业和用户遵守电力法律、法规的情况进行监督检查，协调处理电力设施保护和供用电秩序方面的纠纷，维护公共安全、公共利益以及电力企业和用户的合法权益", .routine⟩
theorem rule_bde946273f03_39 (e : Evidence) :
    completed check_bde946273f03_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_bde946273f03_39.scope = .yes ∧
    e.identity check_bde946273f03_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bde946273f03_39.office check_bde946273f03_39.task = .yes ∧
    e.recorded check_bde946273f03_39.office check_bde946273f03_39.task = .yes ∧ routeCheck check_bde946273f03_39.route e = .yes :=
  completed_iff check_bde946273f03_39 e
example : tests check_bde946273f03_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第二十六条（节选）　检察机关依法在红色资源保护工作中开展公益诉讼。
指定主体实际经办的核对
-/
def check_01b09441d620_26 : Rule :=
  ⟨"检察机关", "检察机关", "依法在红色资源保护工作中开展公益诉讼", .routine⟩
theorem rule_01b09441d620_26 (e : Evidence) :
    completed check_01b09441d620_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_01b09441d620_26.scope = .yes ∧
    e.identity check_01b09441d620_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_01b09441d620_26.office check_01b09441d620_26.task = .yes ∧
    e.recorded check_01b09441d620_26.office check_01b09441d620_26.task = .yes ∧ routeCheck check_01b09441d620_26.route e = .yes :=
  completed_iff check_01b09441d620_26 e
example : tests check_01b09441d620_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b295d5c43
原文节选
第二条（节选）　血防工作实行政府统一领导、部门分工负责、专业机构技术保障、社会广泛参与的工作机制。
指定主体实际经办的核对
-/
def check_1d70a33be870_2 : Rule :=
  ⟨"血防工作实行政府", "血防工作实行政府", "统一领导、部门分工负责、专业机构技术保障、社会广泛参与的工作机制", .routine⟩
theorem rule_1d70a33be870_2 (e : Evidence) :
    completed check_1d70a33be870_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_1d70a33be870_2.scope = .yes ∧
    e.identity check_1d70a33be870_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1d70a33be870_2.office check_1d70a33be870_2.task = .yes ∧
    e.recorded check_1d70a33be870_2.office check_1d70a33be870_2.task = .yes ∧ routeCheck check_1d70a33be870_2.route e = .yes :=
  completed_iff check_1d70a33be870_2 e
example : tests check_1d70a33be870_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第三十一条（节选）　探索建立乡镇人民代表大会对乡镇人民政府规范性文件备案审查制度。
指定主体实际经办的核对
-/
def check_2c926628545b_31 : Rule :=
  ⟨"探索建立乡镇人民代表大会", "探索建立乡镇人民代表大会", "对乡镇人民政府规范性文件备案审查制度", .routine⟩
theorem rule_2c926628545b_31 (e : Evidence) :
    completed check_2c926628545b_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_2c926628545b_31.scope = .yes ∧
    e.identity check_2c926628545b_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2c926628545b_31.office check_2c926628545b_31.task = .yes ∧
    e.recorded check_2c926628545b_31.office check_2c926628545b_31.task = .yes ∧ routeCheck check_2c926628545b_31.route e = .yes :=
  completed_iff check_2c926628545b_31 e
example : tests check_2c926628545b_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第十九条（节选）　省通用航空服务机构对已划定的低空空域，按照常态化使用、调整使用和批准使用等不同情形，实行灵活转换、动态释放，提高空域利用率，满足通用航空飞行需求。
指定主体实际经办的核对
-/
def check_32d2c9be3bea_19 : Rule :=
  ⟨"省通用航空服务机构", "省通用航空服务机构", "对已划定的低空空域，按照常态化使用、调整使用和批准使用等不同情形，实行灵活转换、动态释放，提高空域利用率，满足通用航空飞行需求", .routine⟩
theorem rule_32d2c9be3bea_19 (e : Evidence) :
    completed check_32d2c9be3bea_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_32d2c9be3bea_19.scope = .yes ∧
    e.identity check_32d2c9be3bea_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_32d2c9be3bea_19.office check_32d2c9be3bea_19.task = .yes ∧
    e.recorded check_32d2c9be3bea_19.office check_32d2c9be3bea_19.task = .yes ∧ routeCheck check_32d2c9be3bea_19.route e = .yes :=
  completed_iff check_32d2c9be3bea_19 e
example : tests check_32d2c9be3bea_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第五条（节选）　省人民政府统一领导长株潭城市群区域规划的编制、实施和监督管理工作。
指定主体实际经办的核对
-/
def check_e14b7212c4f1_5 : Rule :=
  ⟨"省人民政府", "省人民政府", "统一领导长株潭城市群区域规划的编制、实施和监督管理工作", .routine⟩
theorem rule_e14b7212c4f1_5 (e : Evidence) :
    completed check_e14b7212c4f1_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e14b7212c4f1_5.scope = .yes ∧
    e.identity check_e14b7212c4f1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e14b7212c4f1_5.office check_e14b7212c4f1_5.task = .yes ∧
    e.recorded check_e14b7212c4f1_5.office check_e14b7212c4f1_5.task = .yes ∧ routeCheck check_e14b7212c4f1_5.route e = .yes :=
  completed_iff check_e14b7212c4f1_5 e
example : tests check_e14b7212c4f1_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
