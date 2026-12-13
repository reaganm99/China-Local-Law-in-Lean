import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第六条（节选）　省人民政府依法组织编制全省乡村振兴规划。
分工和事项分别核对
-/
def check_442e73224606_6 : Rule :=
  ⟨"省人民政府", "依法", .organize, none, "编制全省乡村振兴规划"⟩
theorem rule_442e73224606_6 (e : Evidence) :
    review check_442e73224606_6 e = .matched ↔ confirmed check_442e73224606_6 e :=
  matched_iff check_442e73224606_6 e
example : tests check_442e73224606_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第三十八条（节选）　常务委员会组织开展视察、执法检查和调查工作，
分工和事项分别核对
-/
def check_07c7abefa00e_38 : Rule :=
  ⟨"常务委员会", "", .organize, none, "开展视察、执法检查和调查工作"⟩
theorem rule_07c7abefa00e_38 (e : Evidence) :
    review check_07c7abefa00e_38 e = .matched ↔ confirmed check_07c7abefa00e_38 e :=
  matched_iff check_07c7abefa00e_38 e
example : tests check_07c7abefa00e_38 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《青海省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286165af2081
原文节选
第十七条（节选）　常委会主任会议负责监督本守则的执行。
分工和事项分别核对
-/
def check_d11d357d96b4_17 : Rule :=
  ⟨"常委会主任会议", "", .responsible, none, "监督本守则的执行"⟩
theorem rule_d11d357d96b4_17 (e : Evidence) :
    review check_d11d357d96b4_17 e = .matched ↔ confirmed check_d11d357d96b4_17 e :=
  matched_iff check_d11d357d96b4_17 e
example : tests check_d11d357d96b4_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第八条（节选）　财政部门负责牵头汇总编制国有资产综合报告、地方金融企业国有资产专项报告、行政事业性国有资产专项报告，
分工和事项分别核对
-/
def check_cf03917619ca_8 : Rule :=
  ⟨"财政部门", "", .responsible, none, "牵头汇总编制国有资产综合报告、地方金融企业国有资产专项报告、行政事业性国有资产专项报告"⟩
theorem rule_cf03917619ca_8 (e : Evidence) :
    review check_cf03917619ca_8 e = .matched ↔ confirmed check_cf03917619ca_8 e :=
  matched_iff check_cf03917619ca_8 e
example : tests check_cf03917619ca_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第二十三条（节选）　财政部门牵头负责国有资产综合报告及全省行政事业性国有资产和地方金融企业国有资产管理情况。
分工和事项分别核对
-/
def check_cf03917619ca_23 : Rule :=
  ⟨"财政部门", "牵头", .responsible, none, "国有资产综合报告及全省行政事业性国有资产和地方金融企业国有资产管理情况"⟩
theorem rule_cf03917619ca_23 (e : Evidence) :
    review check_cf03917619ca_23 e = .matched ↔ confirmed check_cf03917619ca_23 e :=
  matched_iff check_cf03917619ca_23 e
example : tests check_cf03917619ca_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第四条（节选）　省人民政府人力资源社会保障部门主管全省的劳动保障监察工作；
分工和明示地域核对
-/
def check_8f6298c8bfef_4 : Rule :=
  ⟨"省人民政府人力资源社会保障部门", "", .inCharge, (some "全省的"), "劳动保障监察工作"⟩
theorem rule_8f6298c8bfef_4 (e : Evidence) :
    review check_8f6298c8bfef_4 e = .matched ↔ confirmed check_8f6298c8bfef_4 e :=
  matched_iff check_8f6298c8bfef_4 e
example : tests check_8f6298c8bfef_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《青海省包虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b09001663f6
原文节选
第五条（节选）　村（居）民委员会协助当地人民政府及其有关部门做好包虫病防治工作。
分工和事项分别核对
-/
def check_98067b9f4748_5 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "当地人民政府及其有关部门做好包虫病防治工作"⟩
theorem rule_98067b9f4748_5 (e : Evidence) :
    review check_98067b9f4748_5 e = .matched ↔ confirmed check_98067b9f4748_5 e :=
  matched_iff check_98067b9f4748_5 e
example : tests check_98067b9f4748_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第四条（节选）　常务委员会主任会议负责处理常务委员会实施监督中的重要日常工作。
分工和事项分别核对
-/
def check_29cdf146ee94_4 : Rule :=
  ⟨"常务委员会主任会议", "", .responsible, none, "处理常务委员会实施监督中的重要日常工作"⟩
theorem rule_29cdf146ee94_4 (e : Evidence) :
    review check_29cdf146ee94_4 e = .matched ↔ confirmed check_29cdf146ee94_4 e :=
  matched_iff check_29cdf146ee94_4 e
example : tests check_29cdf146ee94_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第九条（节选）　省人民政府组织编制省域城镇体系规划，
分工和事项分别核对
-/
def check_06da40a84176_9 : Rule :=
  ⟨"省人民政府", "", .organize, none, "编制省域城镇体系规划"⟩
theorem rule_06da40a84176_9 (e : Evidence) :
    review check_06da40a84176_9 e = .matched ↔ confirmed check_06da40a84176_9 e :=
  matched_iff check_06da40a84176_9 e
example : tests check_06da40a84176_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第三条（节选）　各级人民政府负责本行政区域内的文物保护工作，
分工和明示地域核对
-/
def check_b050fcd417b2_3 : Rule :=
  ⟨"各级人民政府", "", .responsible, (some "本行政区域内的"), "文物保护工作"⟩
theorem rule_b050fcd417b2_3 (e : Evidence) :
    review check_b050fcd417b2_3 e = .matched ↔ confirmed check_b050fcd417b2_3 e :=
  matched_iff check_b050fcd417b2_3 e
example : tests check_b050fcd417b2_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第八条（节选）　省野生动物行政主管部门负责组织野生动物的资源调查，
分工和事项分别核对
-/
def check_af9bf155eacf_8 : Rule :=
  ⟨"省野生动物行政主管部门", "", .responsible, none, "组织野生动物的资源调查"⟩
theorem rule_af9bf155eacf_8 (e : Evidence) :
    review check_af9bf155eacf_8 e = .matched ↔ confirmed check_af9bf155eacf_8 e :=
  matched_iff check_af9bf155eacf_8 e
example : tests check_af9bf155eacf_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第二十条（节选）　省人民政府组织制定促进绿电替代的政策措施，
分工和事项分别核对
-/
def check_949359fca10f_20 : Rule :=
  ⟨"省人民政府", "", .organize, none, "制定促进绿电替代的政策措施"⟩
theorem rule_949359fca10f_20 (e : Evidence) :
    review check_949359fca10f_20 e = .matched ↔ confirmed check_949359fca10f_20 e :=
  matched_iff check_949359fca10f_20 e
example : tests check_949359fca10f_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第四条（节选）　乡（镇）人民政府组织群众做好湿地保护相关工作，
分工和事项分别核对
-/
def check_5b2da4494e73_4 : Rule :=
  ⟨"乡（镇）人民政府", "", .organize, none, "群众做好湿地保护相关工作"⟩
theorem rule_5b2da4494e73_4 (e : Evidence) :
    review check_5b2da4494e73_4 e = .matched ↔ confirmed check_5b2da4494e73_4 e :=
  matched_iff check_5b2da4494e73_4 e
example : tests check_5b2da4494e73_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第四条（节选）　社区居（村）民委员会负责指导、监督业主大会、业主委员会依法开展业主自治管理，
分工和事项分别核对
-/
def check_e5747f0801cf_4 : Rule :=
  ⟨"社区居（村）民委员会", "", .responsible, none, "指导、监督业主大会、业主委员会依法开展业主自治管理"⟩
theorem rule_e5747f0801cf_4 (e : Evidence) :
    review check_e5747f0801cf_4 e = .matched ↔ confirmed check_e5747f0801cf_4 e :=
  matched_iff check_e5747f0801cf_4 e
example : tests check_e5747f0801cf_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第十二条（节选）　省电信管理机构组织编制电信行业发展规划、电信设施建设专项规划，
分工和事项分别核对
-/
def check_78c568db1442_12 : Rule :=
  ⟨"省电信管理机构", "", .organize, none, "编制电信行业发展规划、电信设施建设专项规划"⟩
theorem rule_78c568db1442_12 (e : Evidence) :
    review check_78c568db1442_12 e = .matched ↔ confirmed check_78c568db1442_12 e :=
  matched_iff check_78c568db1442_12 e
example : tests check_78c568db1442_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第十一条（节选）　县级以上人民政府文化和旅游主管部门负责本行政区域内的非物质文化遗产调查，
分工和明示地域核对
-/
def check_5c83bb455641_11 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "", .responsible, (some "本行政区域内的"), "非物质文化遗产调查"⟩
theorem rule_5c83bb455641_11 (e : Evidence) :
    review check_5c83bb455641_11 e = .matched ↔ confirmed check_5c83bb455641_11 e :=
  matched_iff check_5c83bb455641_11 e
example : tests check_5c83bb455641_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
