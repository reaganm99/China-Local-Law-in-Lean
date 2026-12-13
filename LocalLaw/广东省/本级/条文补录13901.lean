import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第十五条（节选）　省人民政府对本省获得中国专利奖的企业事业单位或者个人给予奖励。
指定主体实际经办的核对
-/
def check_507b1c70ffe5_15 : Rule :=
  ⟨"省人民政府", "省人民政府", "对本省获得中国专利奖的企业事业单位或者个人给予奖励", .routine⟩
theorem rule_507b1c70ffe5_15 (e : Evidence) :
    completed check_507b1c70ffe5_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_507b1c70ffe5_15.scope = .yes ∧
    e.identity check_507b1c70ffe5_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_507b1c70ffe5_15.office check_507b1c70ffe5_15.task = .yes ∧
    e.recorded check_507b1c70ffe5_15.office check_507b1c70ffe5_15.task = .yes ∧ routeCheck check_507b1c70ffe5_15.route e = .yes :=
  completed_iff check_507b1c70ffe5_15 e
example : tests check_507b1c70ffe5_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第四条（节选）　常务委员会审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_b244498400a5_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_b244498400a5_4 (e : Evidence) :
    completed check_b244498400a5_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_b244498400a5_4.scope = .yes ∧
    e.identity check_b244498400a5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b244498400a5_4.office check_b244498400a5_4.task = .yes ∧
    e.recorded check_b244498400a5_4.office check_b244498400a5_4.task = .yes ∧ routeCheck check_b244498400a5_4.route e = .yes :=
  completed_iff check_b244498400a5_4 e
example : tests check_b244498400a5_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第五十九条（节选）　代表在每次全体会议上的发言时间由主席团在每次会议上确定。
指定主体实际经办的核对
-/
def check_716516e12e56_59 : Rule :=
  ⟨"代表在每次全体会议上的发言时间由", "主席团", "在每次会议上确定", .routine⟩
theorem rule_716516e12e56_59 (e : Evidence) :
    completed check_716516e12e56_59 e = true ↔ e.sameMatter = true ∧ e.conditions check_716516e12e56_59.scope = .yes ∧
    e.identity check_716516e12e56_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_716516e12e56_59.office check_716516e12e56_59.task = .yes ∧
    e.recorded check_716516e12e56_59.office check_716516e12e56_59.task = .yes ∧ routeCheck check_716516e12e56_59.route e = .yes :=
  completed_iff check_716516e12e56_59 e
example : tests check_716516e12e56_59 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第六条（节选）　地方总工会依法组织、指导、协调企业工会开展集体协商和签订、履行集体合同。
指定主体实际经办的核对
-/
def check_bc12a371715c_6 : Rule :=
  ⟨"地方总工会", "地方总工会", "依法组织、指导、协调企业工会开展集体协商和签订、履行集体合同", .routine⟩
theorem rule_bc12a371715c_6 (e : Evidence) :
    completed check_bc12a371715c_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc12a371715c_6.scope = .yes ∧
    e.identity check_bc12a371715c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc12a371715c_6.office check_bc12a371715c_6.task = .yes ∧
    e.recorded check_bc12a371715c_6.office check_bc12a371715c_6.task = .yes ∧ routeCheck check_bc12a371715c_6.route e = .yes :=
  completed_iff check_bc12a371715c_6 e
example : tests check_bc12a371715c_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第四条（节选）　省人民政府交通运输主管部门负责本省行政区域内地方铁路建设、运营的管理工作，以及城市轨道交通运营管理的指导工作。
指定主体实际经办的核对
-/
def check_aa3c24ee55fb_4 : Rule :=
  ⟨"省人民政府交通运输主管部门", "省人民政府交通运输主管部门", "负责本省行政区域内地方铁路建设、运营的管理工作，以及城市轨道交通运营管理的指导工作", .routine⟩
theorem rule_aa3c24ee55fb_4 (e : Evidence) :
    completed check_aa3c24ee55fb_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_aa3c24ee55fb_4.scope = .yes ∧
    e.identity check_aa3c24ee55fb_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aa3c24ee55fb_4.office check_aa3c24ee55fb_4.task = .yes ∧
    e.recorded check_aa3c24ee55fb_4.office check_aa3c24ee55fb_4.task = .yes ∧ routeCheck check_aa3c24ee55fb_4.route e = .yes :=
  completed_iff check_aa3c24ee55fb_4 e
example : tests check_aa3c24ee55fb_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第五条（节选）　国务院铁路行业监督管理部门设立的地区铁路监督管理机构依法负责本省行政区域内铁路监督管理工作。
指定主体实际经办的核对
-/
def check_aa3c24ee55fb_5 : Rule :=
  ⟨"国务院铁路行业监督管理部门设立的地区铁路监督管理机构", "国务院铁路行业监督管理部门设立的地区铁路监督管理机构", "依法负责本省行政区域内铁路监督管理工作", .routine⟩
theorem rule_aa3c24ee55fb_5 (e : Evidence) :
    completed check_aa3c24ee55fb_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_aa3c24ee55fb_5.scope = .yes ∧
    e.identity check_aa3c24ee55fb_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aa3c24ee55fb_5.office check_aa3c24ee55fb_5.task = .yes ∧
    e.recorded check_aa3c24ee55fb_5.office check_aa3c24ee55fb_5.task = .yes ∧ routeCheck check_aa3c24ee55fb_5.route e = .yes :=
  completed_iff check_aa3c24ee55fb_5 e
example : tests check_aa3c24ee55fb_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第十条（节选）　超出技术标准或者要求增加项目的，由提出单位提供土地和建设、养护资金。
指定主体实际经办的核对
-/
def check_98c9515980b5_10 : Rule :=
  ⟨"超出技术标准或者要求增加项目的，由", "提出单位", "提供土地和建设、养护资金", .routine⟩
theorem rule_98c9515980b5_10 (e : Evidence) :
    completed check_98c9515980b5_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_98c9515980b5_10.scope = .yes ∧
    e.identity check_98c9515980b5_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_98c9515980b5_10.office check_98c9515980b5_10.task = .yes ∧
    e.recorded check_98c9515980b5_10.office check_98c9515980b5_10.task = .yes ∧ routeCheck check_98c9515980b5_10.route e = .yes :=
  completed_iff check_98c9515980b5_10 e
example : tests check_98c9515980b5_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第七条（节选）　村民委员会在乡镇人民政府的指导下，协助做好乡道、村道的建设和养护等相关工作，将村道的保护纳入村规民约，增强村民爱路、养路、护路意识。
指定主体实际经办的核对
-/
def check_03304b9e1c24_7 : Rule :=
  ⟨"村民委员会", "村民委员会", "在乡镇人民政府的指导下，协助做好乡道、村道的建设和养护等相关工作，将村道的保护纳入村规民约，增强村民爱路、养路、护路意识", .routine⟩
theorem rule_03304b9e1c24_7 (e : Evidence) :
    completed check_03304b9e1c24_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_03304b9e1c24_7.scope = .yes ∧
    e.identity check_03304b9e1c24_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_03304b9e1c24_7.office check_03304b9e1c24_7.task = .yes ∧
    e.recorded check_03304b9e1c24_7.office check_03304b9e1c24_7.task = .yes ∧ routeCheck check_03304b9e1c24_7.route e = .yes :=
  completed_iff check_03304b9e1c24_7 e
example : tests check_03304b9e1c24_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第五条（节选）　各级人力资源社会保障行政部门主管本行政区域内的劳动保障监察工作。
指定主体实际经办的核对
-/
def check_65bb8addd3c0_5 : Rule :=
  ⟨"各级人力资源社会保障行政部门", "各级人力资源社会保障行政部门", "主管本行政区域内的劳动保障监察工作", .routine⟩
theorem rule_65bb8addd3c0_5 (e : Evidence) :
    completed check_65bb8addd3c0_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_65bb8addd3c0_5.scope = .yes ∧
    e.identity check_65bb8addd3c0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_65bb8addd3c0_5.office check_65bb8addd3c0_5.task = .yes ∧
    e.recorded check_65bb8addd3c0_5.office check_65bb8addd3c0_5.task = .yes ∧ routeCheck check_65bb8addd3c0_5.route e = .yes :=
  completed_iff check_65bb8addd3c0_5 e
example : tests check_65bb8addd3c0_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第八条（节选）　省人民政府侨务主管部门会同有关部门制定华侨回国定居办理工作具体规定。
指定主体共同办理的核对
-/
def check_09e86461a432_8 : Rule :=
  ⟨"省人民政府侨务主管部门", "省人民政府侨务主管部门", "会同有关部门制定华侨回国定居办理工作具体规定", .coordination⟩
theorem rule_09e86461a432_8 (e : Evidence) :
    completed check_09e86461a432_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_09e86461a432_8.scope = .yes ∧
    e.identity check_09e86461a432_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_09e86461a432_8.office check_09e86461a432_8.task = .yes ∧
    e.recorded check_09e86461a432_8.office check_09e86461a432_8.task = .yes ∧ routeCheck check_09e86461a432_8.route e = .yes :=
  completed_iff check_09e86461a432_8 e
example : tests check_09e86461a432_8 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第五条（节选）　人民代表大会常务委员会根据本级监察委员会主任的提名，任免监察委员会副主任、委员。
指定主体实际经办的核对
-/
def check_a81b6e60a31f_5 : Rule :=
  ⟨"人民代表大会常务委员会", "人民代表大会常务委员会", "根据本级监察委员会主任的提名，任免监察委员会副主任、委员", .routine⟩
theorem rule_a81b6e60a31f_5 (e : Evidence) :
    completed check_a81b6e60a31f_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a81b6e60a31f_5.scope = .yes ∧
    e.identity check_a81b6e60a31f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a81b6e60a31f_5.office check_a81b6e60a31f_5.task = .yes ∧
    e.recorded check_a81b6e60a31f_5.office check_a81b6e60a31f_5.task = .yes ∧ routeCheck check_a81b6e60a31f_5.route e = .yes :=
  completed_iff check_a81b6e60a31f_5 e
example : tests check_a81b6e60a31f_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第七条（节选）　省、设区的市人民代表大会常务委员会主持本级人民代表大会代表的选举，指导本行政区域内不设区的市、市辖区、县、自治县、乡、民族乡、镇人民代表大会代表的选举工作。
指定主体实际经办的核对
-/
def check_de57a38d7235_7 : Rule :=
  ⟨"省、设区的市人民代表大会常务委员会", "省、设区的市人民代表大会常务委员会", "主持本级人民代表大会代表的选举，指导本行政区域内不设区的市、市辖区、县、自治县、乡、民族乡、镇人民代表大会代表的选举工作", .routine⟩
theorem rule_de57a38d7235_7 (e : Evidence) :
    completed check_de57a38d7235_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_de57a38d7235_7.scope = .yes ∧
    e.identity check_de57a38d7235_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_de57a38d7235_7.office check_de57a38d7235_7.task = .yes ∧
    e.recorded check_de57a38d7235_7.office check_de57a38d7235_7.task = .yes ∧ routeCheck check_de57a38d7235_7.route e = .yes :=
  completed_iff check_de57a38d7235_7 e
example : tests check_de57a38d7235_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第十三条（节选）　房屋租金由当事人在租赁合同中约定。
指定主体实际经办的核对
-/
def check_82befb60cb79_13 : Rule :=
  ⟨"房屋租金由", "当事人", "在租赁合同中约定", .routine⟩
theorem rule_82befb60cb79_13 (e : Evidence) :
    completed check_82befb60cb79_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_82befb60cb79_13.scope = .yes ∧
    e.identity check_82befb60cb79_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_82befb60cb79_13.office check_82befb60cb79_13.task = .yes ∧
    e.recorded check_82befb60cb79_13.office check_82befb60cb79_13.task = .yes ∧ routeCheck check_82befb60cb79_13.route e = .yes :=
  completed_iff check_82befb60cb79_13 e
example : tests check_82befb60cb79_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第二十八条（节选）　社会保险行政部门依法对用人单位和个人遵守社会保险法律、法规情况，以及社会保险基金的收支、管理和投资运营情况进行监督检查。
指定主体实际经办的核对
-/
def check_9a248f14b8e5_28 : Rule :=
  ⟨"社会保险行政部门", "社会保险行政部门", "依法对用人单位和个人遵守社会保险法律、法规情况，以及社会保险基金的收支、管理和投资运营情况进行监督检查", .routine⟩
theorem rule_9a248f14b8e5_28 (e : Evidence) :
    completed check_9a248f14b8e5_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_9a248f14b8e5_28.scope = .yes ∧
    e.identity check_9a248f14b8e5_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9a248f14b8e5_28.office check_9a248f14b8e5_28.task = .yes ∧
    e.recorded check_9a248f14b8e5_28.office check_9a248f14b8e5_28.task = .yes ∧ routeCheck check_9a248f14b8e5_28.route e = .yes :=
  completed_iff check_9a248f14b8e5_28 e
example : tests check_9a248f14b8e5_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第三十一条（节选）　县级以上的地方各级人民代表大会及其常务委员会或者乡、民族乡、镇的人民代表大会的会议经费，代表视察、专题调研、执法检查、代表小组活动、代表履职学习的经费，无固定工资收入、生活困难的代表依法执行代表职务的补贴经费，由本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会编制年度预算，交本级人民政府财政部门编入年度财政预算草案，经本级人民代表大会批准执行，专款专用。
指定主体实际经办的核对
-/
def check_50cc24033005_31 : Rule :=
  ⟨"县级以上的地方各级人民代表大会及其常务委员会或者乡、民族乡、镇的人民代表大会的会议经费，代表视察、专题调研、执法检查、代表小组活动、代表履职学习的经费，无固定工资收入、生活困难的代表依法执行代表职务的补贴经费，由", "本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会", "编制年度预算，交本级人民政府财政部门编入年度财政预算草案，经本级人民代表大会批准执行，专款专用", .routine⟩
theorem rule_50cc24033005_31 (e : Evidence) :
    completed check_50cc24033005_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_50cc24033005_31.scope = .yes ∧
    e.identity check_50cc24033005_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_50cc24033005_31.office check_50cc24033005_31.task = .yes ∧
    e.recorded check_50cc24033005_31.office check_50cc24033005_31.task = .yes ∧ routeCheck check_50cc24033005_31.route e = .yes :=
  completed_iff check_50cc24033005_31 e
example : tests check_50cc24033005_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128371c4876a1
原文节选
第十四条（节选）　不设区的市（县）、市辖区的人民政府及其有关部门需要居民委员会协助进行工作的，所需的专项费用由安排工作的部门负担。
指定主体实际经办的核对
-/
def check_abc328e3d9af_14 : Rule :=
  ⟨"不设区的市（县）、市辖区的人民政府及其有关部门需要居民委员会协助进行工作的，所需的专项费用由", "安排工作的部门", "负担", .routine⟩
theorem rule_abc328e3d9af_14 (e : Evidence) :
    completed check_abc328e3d9af_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_abc328e3d9af_14.scope = .yes ∧
    e.identity check_abc328e3d9af_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_abc328e3d9af_14.office check_abc328e3d9af_14.task = .yes ∧
    e.recorded check_abc328e3d9af_14.office check_abc328e3d9af_14.task = .yes ∧ routeCheck check_abc328e3d9af_14.route e = .yes :=
  completed_iff check_abc328e3d9af_14 e
example : tests check_abc328e3d9af_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第十二条（节选）　各级工会建立经费审查委员会，经费审查委员会由工会会员大会或者会员代表大会选举产生。
指定主体实际经办的核对
-/
def check_9aa041a76dfb_12 : Rule :=
  ⟨"各级工会建立经费审查委员会，经费审查委员会由", "工会会员大会或者会员代表大会", "选举产生", .routine⟩
theorem rule_9aa041a76dfb_12 (e : Evidence) :
    completed check_9aa041a76dfb_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_9aa041a76dfb_12.scope = .yes ∧
    e.identity check_9aa041a76dfb_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9aa041a76dfb_12.office check_9aa041a76dfb_12.task = .yes ∧
    e.recorded check_9aa041a76dfb_12.office check_9aa041a76dfb_12.task = .yes ∧ routeCheck check_9aa041a76dfb_12.route e = .yes :=
  completed_iff check_9aa041a76dfb_12 e
example : tests check_9aa041a76dfb_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第九条（节选）　（三）尊重、支持集体经济组织和其他经济组织依法独立进行经济活动的自主权，维护以家庭承包经营为基础、统分结合的双层经营体制，保障集体经济组织和村民、承包经营户、联户或者合伙的合法财产权和其他合法利益。
指定主体实际经办的核对
-/
def check_232e4e643036_9 : Rule :=
  ⟨"（三）尊重、支持集体经济组织和其他经济组织", "（三）尊重、支持集体经济组织和其他经济组织", "依法独立进行经济活动的自主权，维护以家庭承包经营为基础、统分结合的双层经营体制，保障集体经济组织和村民、承包经营户、联户或者合伙的合法财产权和其他合法利益", .routine⟩
theorem rule_232e4e643036_9 (e : Evidence) :
    completed check_232e4e643036_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_232e4e643036_9.scope = .yes ∧
    e.identity check_232e4e643036_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_232e4e643036_9.office check_232e4e643036_9.task = .yes ∧
    e.recorded check_232e4e643036_9.office check_232e4e643036_9.task = .yes ∧ routeCheck check_232e4e643036_9.route e = .yes :=
  completed_iff check_232e4e643036_9 e
example : tests check_232e4e643036_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第十一条（节选）　省、市人民政府及其财政部门设立并安排少数民族发展资金和民族工作经费，资金规模随着经济发展和本级财政收入的增长逐步增加。
指定主体实际经办的核对
-/
def check_20b9e05bf9b0_11 : Rule :=
  ⟨"省、市人民政府及其财政部门", "省、市人民政府及其财政部门", "设立并安排少数民族发展资金和民族工作经费，资金规模随着经济发展和本级财政收入的增长逐步增加", .routine⟩
theorem rule_20b9e05bf9b0_11 (e : Evidence) :
    completed check_20b9e05bf9b0_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_20b9e05bf9b0_11.scope = .yes ∧
    e.identity check_20b9e05bf9b0_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_20b9e05bf9b0_11.office check_20b9e05bf9b0_11.task = .yes ∧
    e.recorded check_20b9e05bf9b0_11.office check_20b9e05bf9b0_11.task = .yes ∧ routeCheck check_20b9e05bf9b0_11.route e = .yes :=
  completed_iff check_20b9e05bf9b0_11 e
example : tests check_20b9e05bf9b0_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第二十八条（节选）　省、市人民政府及其有关部门对民族自治地方的社会保障事业给予重点扶持。
指定主体实际经办的核对
-/
def check_20b9e05bf9b0_28 : Rule :=
  ⟨"省、市人民政府及其有关部门", "省、市人民政府及其有关部门", "对民族自治地方的社会保障事业给予重点扶持", .routine⟩
theorem rule_20b9e05bf9b0_28 (e : Evidence) :
    completed check_20b9e05bf9b0_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_20b9e05bf9b0_28.scope = .yes ∧
    e.identity check_20b9e05bf9b0_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_20b9e05bf9b0_28.office check_20b9e05bf9b0_28.task = .yes ∧
    e.recorded check_20b9e05bf9b0_28.office check_20b9e05bf9b0_28.task = .yes ∧ routeCheck check_20b9e05bf9b0_28.route e = .yes :=
  completed_iff check_20b9e05bf9b0_28 e
example : tests check_20b9e05bf9b0_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第三十一条（节选）　省、市人民政府民族工作部门对本办法的执行情况实施监督检查，每年将监督检查的情况向同级人民政府报告，并提出意见和建议。
指定主体实际经办的核对
-/
def check_20b9e05bf9b0_31 : Rule :=
  ⟨"省、市人民政府民族工作部门", "省、市人民政府民族工作部门", "对本办法的执行情况实施监督检查，每年将监督检查的情况向同级人民政府报告，并提出意见和建议", .routine⟩
theorem rule_20b9e05bf9b0_31 (e : Evidence) :
    completed check_20b9e05bf9b0_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_20b9e05bf9b0_31.scope = .yes ∧
    e.identity check_20b9e05bf9b0_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_20b9e05bf9b0_31.office check_20b9e05bf9b0_31.task = .yes ∧
    e.recorded check_20b9e05bf9b0_31.office check_20b9e05bf9b0_31.task = .yes ∧ routeCheck check_20b9e05bf9b0_31.route e = .yes :=
  completed_iff check_20b9e05bf9b0_31 e
example : tests check_20b9e05bf9b0_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第四条（节选）　省人民政府安全生产监督管理部门对全省矿山安全工作实施统一监督。
指定主体实际经办的核对
-/
def check_0450a1482a92_4 : Rule :=
  ⟨"省人民政府安全生产监督管理部门", "省人民政府安全生产监督管理部门", "对全省矿山安全工作实施统一监督", .routine⟩
theorem rule_0450a1482a92_4 (e : Evidence) :
    completed check_0450a1482a92_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_0450a1482a92_4.scope = .yes ∧
    e.identity check_0450a1482a92_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0450a1482a92_4.office check_0450a1482a92_4.task = .yes ∧
    e.recorded check_0450a1482a92_4.office check_0450a1482a92_4.task = .yes ∧ routeCheck check_0450a1482a92_4.route e = .yes :=
  completed_iff check_0450a1482a92_4 e
example : tests check_0450a1482a92_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第十四条（节选）　职工或者其近亲属、工会组织认为是工伤，用人单位不认为是工伤的，由用人单位承担举证责任。
指定主体实际经办的核对
-/
def check_bc79c915c2e6_14 : Rule :=
  ⟨"职工或者其近亲属、工会组织认为是工伤，用人单位不认为是工伤的，由", "用人单位", "承担举证责任", .routine⟩
theorem rule_bc79c915c2e6_14 (e : Evidence) :
    completed check_bc79c915c2e6_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc79c915c2e6_14.scope = .yes ∧
    e.identity check_bc79c915c2e6_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc79c915c2e6_14.office check_bc79c915c2e6_14.task = .yes ∧
    e.recorded check_bc79c915c2e6_14.office check_bc79c915c2e6_14.task = .yes ∧ routeCheck check_bc79c915c2e6_14.route e = .yes :=
  completed_iff check_bc79c915c2e6_14 e
example : tests check_bc79c915c2e6_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第三十四条（节选）　建设工程领域用工实名管理和工资支付专户管理的具体办法由省人民政府在一年内另行制定。
指定主体实际经办的核对
-/
def check_f9550d03b971_34 : Rule :=
  ⟨"建设工程领域用工实名管理和工资支付专户管理的具体办法由", "省人民政府", "在一年内另行制定", .routine⟩
theorem rule_f9550d03b971_34 (e : Evidence) :
    completed check_f9550d03b971_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_f9550d03b971_34.scope = .yes ∧
    e.identity check_f9550d03b971_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f9550d03b971_34.office check_f9550d03b971_34.task = .yes ∧
    e.recorded check_f9550d03b971_34.office check_f9550d03b971_34.task = .yes ∧ routeCheck check_f9550d03b971_34.route e = .yes :=
  completed_iff check_f9550d03b971_34 e
example : tests check_f9550d03b971_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第五条（节选）　县级以上人民政府成品油流通主管部门由本级人民政府确定并向社会公布。
指定主体实际经办的核对
-/
def check_c1cb9277218b_5 : Rule :=
  ⟨"县级以上人民政府成品油流通主管部门由", "本级人民政府", "确定并向社会公布", .routine⟩
theorem rule_c1cb9277218b_5 (e : Evidence) :
    completed check_c1cb9277218b_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_c1cb9277218b_5.scope = .yes ∧
    e.identity check_c1cb9277218b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c1cb9277218b_5.office check_c1cb9277218b_5.task = .yes ∧
    e.recorded check_c1cb9277218b_5.office check_c1cb9277218b_5.task = .yes ∧ routeCheck check_c1cb9277218b_5.route e = .yes :=
  completed_iff check_c1cb9277218b_5 e
example : tests check_c1cb9277218b_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第四条（节选）　省、市、县人民政府的住房城乡建设主管部门在本行政区域内负责本条例的实施。
指定主体实际经办的核对
-/
def check_b412aa7e86aa_4 : Rule :=
  ⟨"省、市、县人民政府的住房城乡建设主管部门", "省、市、县人民政府的住房城乡建设主管部门", "在本行政区域内负责本条例的实施", .routine⟩
theorem rule_b412aa7e86aa_4 (e : Evidence) :
    completed check_b412aa7e86aa_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_b412aa7e86aa_4.scope = .yes ∧
    e.identity check_b412aa7e86aa_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b412aa7e86aa_4.office check_b412aa7e86aa_4.task = .yes ∧
    e.recorded check_b412aa7e86aa_4.office check_b412aa7e86aa_4.task = .yes ∧ routeCheck check_b412aa7e86aa_4.route e = .yes :=
  completed_iff check_b412aa7e86aa_4 e
example : tests check_b412aa7e86aa_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第四条（节选）　各级人民政府民族事务行政主管部门对本条例的实施负有督促、检查的职责。
指定主体实际经办的核对
-/
def check_6476eff2df5f_4 : Rule :=
  ⟨"各级人民政府民族事务行政主管部门", "各级人民政府民族事务行政主管部门", "对本条例的实施负有督促、检查的职责", .routine⟩
theorem rule_6476eff2df5f_4 (e : Evidence) :
    completed check_6476eff2df5f_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_6476eff2df5f_4.scope = .yes ∧
    e.identity check_6476eff2df5f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6476eff2df5f_4.office check_6476eff2df5f_4.task = .yes ∧
    e.recorded check_6476eff2df5f_4.office check_6476eff2df5f_4.task = .yes ∧ routeCheck check_6476eff2df5f_4.route e = .yes :=
  completed_iff check_6476eff2df5f_4 e
example : tests check_6476eff2df5f_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fcd760f9b
原文节选
第七条（节选）　（七）村民委员会协助乡、民族乡、镇人民政府开展工作的情况。
指定主体实际经办的核对
-/
def check_1cfec205f617_7 : Rule :=
  ⟨"（七）村民委员会协助乡、民族乡、镇人民政府", "（七）村民委员会协助乡、民族乡、镇人民政府", "开展工作的情况", .routine⟩
theorem rule_1cfec205f617_7 (e : Evidence) :
    completed check_1cfec205f617_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_1cfec205f617_7.scope = .yes ∧
    e.identity check_1cfec205f617_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1cfec205f617_7.office check_1cfec205f617_7.task = .yes ∧
    e.recorded check_1cfec205f617_7.office check_1cfec205f617_7.task = .yes ∧ routeCheck check_1cfec205f617_7.route e = .yes :=
  completed_iff check_1cfec205f617_7 e
example : tests check_1cfec205f617_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第十八条（节选）　合作区管委会组织编制和实施生态环境保护和建设规划，采取各类措施改善生态环境质量，保障生态环境安全。
指定主体实际经办的核对
-/
def check_4b047e1ff6a9_18 : Rule :=
  ⟨"合作区管委会组织", "合作区管委会组织", "编制和实施生态环境保护和建设规划，采取各类措施改善生态环境质量，保障生态环境安全", .routine⟩
theorem rule_4b047e1ff6a9_18 (e : Evidence) :
    completed check_4b047e1ff6a9_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_4b047e1ff6a9_18.scope = .yes ∧
    e.identity check_4b047e1ff6a9_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4b047e1ff6a9_18.office check_4b047e1ff6a9_18.task = .yes ∧
    e.recorded check_4b047e1ff6a9_18.office check_4b047e1ff6a9_18.task = .yes ∧ routeCheck check_4b047e1ff6a9_18.route e = .yes :=
  completed_iff check_4b047e1ff6a9_18 e
example : tests check_4b047e1ff6a9_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第十七条（节选）　湿地经营者在政府引导下，负责其经营管理范围内湿地资源的保护。
指定主体实际经办的核对
-/
def check_282842e0aa2d_17 : Rule :=
  ⟨"湿地经营者", "湿地经营者", "在政府引导下，负责其经营管理范围内湿地资源的保护", .routine⟩
theorem rule_282842e0aa2d_17 (e : Evidence) :
    completed check_282842e0aa2d_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_282842e0aa2d_17.scope = .yes ∧
    e.identity check_282842e0aa2d_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_282842e0aa2d_17.office check_282842e0aa2d_17.task = .yes ∧
    e.recorded check_282842e0aa2d_17.office check_282842e0aa2d_17.task = .yes ∧ routeCheck check_282842e0aa2d_17.route e = .yes :=
  completed_iff check_282842e0aa2d_17 e
example : tests check_282842e0aa2d_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第五条（节选）　街道办事处、乡镇人民政府会同物业所在地的区、县人民政府住房城乡建设主管部门对设立业主大会和选举业主委员会给予指导和协助，协调处理物业管理中的纠纷。
指定主体共同办理的核对
-/
def check_ed8512bba398_5 : Rule :=
  ⟨"街道办事处、乡镇人民政府", "街道办事处、乡镇人民政府", "会同物业所在地的区、县人民政府住房城乡建设主管部门对设立业主大会和选举业主委员会给予指导和协助，协调处理物业管理中的纠纷", .coordination⟩
theorem rule_ed8512bba398_5 (e : Evidence) :
    completed check_ed8512bba398_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_ed8512bba398_5.scope = .yes ∧
    e.identity check_ed8512bba398_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ed8512bba398_5.office check_ed8512bba398_5.task = .yes ∧
    e.recorded check_ed8512bba398_5.office check_ed8512bba398_5.task = .yes ∧ routeCheck check_ed8512bba398_5.route e = .yes :=
  completed_iff check_ed8512bba398_5 e
example : tests check_ed8512bba398_5 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文节选
第七条（节选）　省人民政府人力资源社会保障、交通运输等部门按照国家规定推进一卡通在高速铁路、民航等领域的应用。
指定主体实际经办的核对
-/
def check_c0f52610da60_7 : Rule :=
  ⟨"省人民政府人力资源社会保障、交通运输等部门", "省人民政府人力资源社会保障、交通运输等部门", "按照国家规定推进一卡通在高速铁路、民航等领域的应用", .routine⟩
theorem rule_c0f52610da60_7 (e : Evidence) :
    completed check_c0f52610da60_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_c0f52610da60_7.scope = .yes ∧
    e.identity check_c0f52610da60_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c0f52610da60_7.office check_c0f52610da60_7.task = .yes ∧
    e.recorded check_c0f52610da60_7.office check_c0f52610da60_7.task = .yes ∧ routeCheck check_c0f52610da60_7.route e = .yes :=
  completed_iff check_c0f52610da60_7 e
example : tests check_c0f52610da60_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第十六条（节选）　法人和非法人组织公共信用信息的归集以统一社会信用代码作为关联匹配的唯一标识。
指定主体实际经办的核对
-/
def check_f33edbcd2fa9_16 : Rule :=
  ⟨"法人和非法人", "法人和非法人", "组织公共信用信息的归集以统一社会信用代码作为关联匹配的唯一标识", .routine⟩
theorem rule_f33edbcd2fa9_16 (e : Evidence) :
    completed check_f33edbcd2fa9_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_f33edbcd2fa9_16.scope = .yes ∧
    e.identity check_f33edbcd2fa9_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f33edbcd2fa9_16.office check_f33edbcd2fa9_16.task = .yes ∧
    e.recorded check_f33edbcd2fa9_16.office check_f33edbcd2fa9_16.task = .yes ∧ routeCheck check_f33edbcd2fa9_16.route e = .yes :=
  completed_iff check_f33edbcd2fa9_16 e
example : tests check_f33edbcd2fa9_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第二十条（节选）　被保险人退休后死亡的丧葬费、供养直系亲属救济费、生活困难补助费由社会保险经办机构按国家和省有关规定发给。
指定主体实际经办的核对
-/
def check_dbc68c29efae_20 : Rule :=
  ⟨"被保险人退休后死亡的丧葬费、供养直系亲属救济费、生活困难补助费由", "社会保险经办机构", "按国家和省有关规定发给", .routine⟩
theorem rule_dbc68c29efae_20 (e : Evidence) :
    completed check_dbc68c29efae_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_dbc68c29efae_20.scope = .yes ∧
    e.identity check_dbc68c29efae_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dbc68c29efae_20.office check_dbc68c29efae_20.task = .yes ∧
    e.recorded check_dbc68c29efae_20.office check_dbc68c29efae_20.task = .yes ∧ routeCheck check_dbc68c29efae_20.route e = .yes :=
  completed_iff check_dbc68c29efae_20 e
example : tests check_dbc68c29efae_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第七条（节选）　道路运输相关行业协会依照章程，建立健全行业自律制度，组织会员开展诚信建设，规范和指导会员经营行为，提高会员的服务质量，维护会员合法权益，促进道路运输业健康发展。
指定主体实际经办的核对
-/
def check_853061e5b1f4_7 : Rule :=
  ⟨"道路运输相关行业协会", "道路运输相关行业协会", "依照章程，建立健全行业自律制度，组织会员开展诚信建设，规范和指导会员经营行为，提高会员的服务质量，维护会员合法权益，促进道路运输业健康发展", .routine⟩
theorem rule_853061e5b1f4_7 (e : Evidence) :
    completed check_853061e5b1f4_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_853061e5b1f4_7.scope = .yes ∧
    e.identity check_853061e5b1f4_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_853061e5b1f4_7.office check_853061e5b1f4_7.task = .yes ∧
    e.recorded check_853061e5b1f4_7.office check_853061e5b1f4_7.task = .yes ∧ routeCheck check_853061e5b1f4_7.route e = .yes :=
  completed_iff check_853061e5b1f4_7 e
example : tests check_853061e5b1f4_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第七条（节选）　铁路监督管理机构依法履行铁路安全监督管理职责。
指定主体实际经办的核对
-/
def check_e0da50bc38ba_7 : Rule :=
  ⟨"铁路监督管理机构", "铁路监督管理机构", "依法履行铁路安全监督管理职责", .routine⟩
theorem rule_e0da50bc38ba_7 (e : Evidence) :
    completed check_e0da50bc38ba_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_e0da50bc38ba_7.scope = .yes ∧
    e.identity check_e0da50bc38ba_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e0da50bc38ba_7.office check_e0da50bc38ba_7.task = .yes ∧
    e.recorded check_e0da50bc38ba_7.office check_e0da50bc38ba_7.task = .yes ∧ routeCheck check_e0da50bc38ba_7.route e = .yes :=
  completed_iff check_e0da50bc38ba_7 e
example : tests check_e0da50bc38ba_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第三十九条（节选）　铁路食品安全监督管理机构承担铁路运营食品安全监督管理责任，并接受省人民政府市场监管部门的业务指导。
指定主体实际经办的核对
-/
def check_e0da50bc38ba_39 : Rule :=
  ⟨"铁路食品安全监督管理机构", "铁路食品安全监督管理机构", "承担铁路运营食品安全监督管理责任，并接受省人民政府市场监管部门的业务指导", .routine⟩
theorem rule_e0da50bc38ba_39 (e : Evidence) :
    completed check_e0da50bc38ba_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_e0da50bc38ba_39.scope = .yes ∧
    e.identity check_e0da50bc38ba_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e0da50bc38ba_39.office check_e0da50bc38ba_39.task = .yes ∧
    e.recorded check_e0da50bc38ba_39.office check_e0da50bc38ba_39.task = .yes ∧ routeCheck check_e0da50bc38ba_39.route e = .yes :=
  completed_iff check_e0da50bc38ba_39 e
example : tests check_e0da50bc38ba_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
