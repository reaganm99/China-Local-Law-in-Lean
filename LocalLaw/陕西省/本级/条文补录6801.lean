import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第五条（节选）　县级以上地方人民政府人力资源和社会保障行政部门主管继续教育工作，
分工和事项分别核对
-/
def check_83f1a18ed8b6_5 : Rule :=
  ⟨"县级以上地方人民政府人力资源和社会保障行政部门", "", .inCharge, none, "继续教育工作"⟩
theorem rule_83f1a18ed8b6_5 (e : Evidence) :
    review check_83f1a18ed8b6_5 e = .matched ↔ confirmed check_83f1a18ed8b6_5 e :=
  matched_iff check_83f1a18ed8b6_5 e
example : tests check_83f1a18ed8b6_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第十三条（节选）　继续教育培训机构，应当承担相应的培训任务，
分工和事项分别核对
-/
def check_83f1a18ed8b6_13 : Rule :=
  ⟨"继续教育培训机构", "应当", .undertake, none, "相应的培训任务"⟩
theorem rule_83f1a18ed8b6_13 (e : Evidence) :
    review check_83f1a18ed8b6_13 e = .matched ↔ confirmed check_83f1a18ed8b6_13 e :=
  matched_iff check_83f1a18ed8b6_13 e
example : tests check_83f1a18ed8b6_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第四条（节选）　省市场监督管理部门负责组织协调全省的产品质量监督管理工作，
分工和事项分别核对
-/
def check_e3da6f85d14c_4 : Rule :=
  ⟨"省市场监督管理部门", "", .responsible, none, "组织协调全省的产品质量监督管理工作"⟩
theorem rule_e3da6f85d14c_4 (e : Evidence) :
    review check_e3da6f85d14c_4 e = .matched ↔ confirmed check_e3da6f85d14c_4 e :=
  matched_iff check_e3da6f85d14c_4 e
example : tests check_e3da6f85d14c_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第三十八条（节选）　省司法行政部门负责司法鉴定教育培训工作，
分工和事项分别核对
-/
def check_081fce7e2528_38 : Rule :=
  ⟨"省司法行政部门", "", .responsible, none, "司法鉴定教育培训工作"⟩
theorem rule_081fce7e2528_38 (e : Evidence) :
    review check_081fce7e2528_38 e = .matched ↔ confirmed check_081fce7e2528_38 e :=
  matched_iff check_081fce7e2528_38 e
example : tests check_081fce7e2528_38 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第二十六条（节选）　县级以上人民代表大会常务委员会预算工作机构承担对本级人民政府国有资产管理情况监督的具体工作，
分工和事项分别核对
-/
def check_b507347d699a_26 : Rule :=
  ⟨"县级以上人民代表大会常务委员会预算工作机构", "", .undertake, none, "对本级人民政府国有资产管理情况监督的具体工作"⟩
theorem rule_b507347d699a_26 (e : Evidence) :
    review check_b507347d699a_26 e = .matched ↔ confirmed check_b507347d699a_26 e :=
  matched_iff check_b507347d699a_26 e
example : tests check_b507347d699a_26 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第四条（节选）　各级人民政府组织编制城乡规划，
分工和事项分别核对
-/
def check_ec7ce2025d74_4 : Rule :=
  ⟨"各级人民政府", "", .organize, none, "编制城乡规划"⟩
theorem rule_ec7ce2025d74_4 (e : Evidence) :
    review check_ec7ce2025d74_4 e = .matched ↔ confirmed check_ec7ce2025d74_4 e :=
  matched_iff check_ec7ce2025d74_4 e
example : tests check_ec7ce2025d74_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第三十条（节选）　建设单位组织地下管线工程设计、施工、监理和管理等相关单位进行地下管线工程竣工验收。
分工和事项分别核对
-/
def check_9243aba48f93_30 : Rule :=
  ⟨"建设单位", "", .organize, none, "地下管线工程设计、施工、监理和管理等相关单位进行地下管线工程竣工验收"⟩
theorem rule_9243aba48f93_30 (e : Evidence) :
    review check_9243aba48f93_30 e = .matched ↔ confirmed check_9243aba48f93_30 e :=
  matched_iff check_9243aba48f93_30 e
example : tests check_9243aba48f93_30 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第四十四条（节选）　城市城建档案管理机构负责建立城市地下管线信息管理系统，
分工和事项分别核对
-/
def check_9243aba48f93_44 : Rule :=
  ⟨"城市城建档案管理机构", "", .responsible, none, "建立城市地下管线信息管理系统"⟩
theorem rule_9243aba48f93_44 (e : Evidence) :
    review check_9243aba48f93_44 e = .matched ↔ confirmed check_9243aba48f93_44 e :=
  matched_iff check_9243aba48f93_44 e
example : tests check_9243aba48f93_44 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第九条（节选）　建设行政主管部门组织有关部门提出《房地产开发项目建设条件意见书》，
分工和事项分别核对
-/
def check_08a127f5685d_9 : Rule :=
  ⟨"建设行政主管部门", "", .organize, none, "有关部门提出《房地产开发项目建设条件意见书》"⟩
theorem rule_08a127f5685d_9 (e : Evidence) :
    review check_08a127f5685d_9 e = .matched ↔ confirmed check_08a127f5685d_9 e :=
  matched_iff check_08a127f5685d_9 e
example : tests check_08a127f5685d_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第七条（节选）　各级劳动行政部门负责本行政区域内城镇企业职工基本养老保险的行政管理工作，
分工和明示地域核对
-/
def check_2445d4f8a228_7 : Rule :=
  ⟨"各级劳动行政部门", "", .responsible, (some "本行政区域内"), "城镇企业职工基本养老保险的行政管理工作"⟩
theorem rule_2445d4f8a228_7 (e : Evidence) :
    review check_2445d4f8a228_7 e = .matched ↔ confirmed check_2445d4f8a228_7 e :=
  matched_iff check_2445d4f8a228_7 e
example : tests check_2445d4f8a228_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第三十八条（节选）　县级以上人民政府审计部门负责对辖区内企业职工基本养老保险基金收支结余情况实行审计，
分工和事项分别核对
-/
def check_2445d4f8a228_38 : Rule :=
  ⟨"县级以上人民政府审计部门", "", .responsible, none, "对辖区内企业职工基本养老保险基金收支结余情况实行审计"⟩
theorem rule_2445d4f8a228_38 (e : Evidence) :
    review check_2445d4f8a228_38 e = .matched ↔ confirmed check_2445d4f8a228_38 e :=
  matched_iff check_2445d4f8a228_38 e
example : tests check_2445d4f8a228_38 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第十九条（节选）　省大数据主管部门负责规划、建设、管理全省统一的政务云网基础设施、政务数据中心、数据共享交换平台和数据开放平台等政务数据资源共享开放基础设施，
分工和事项分别核对
-/
def check_81c10b79a073_19 : Rule :=
  ⟨"省大数据主管部门", "", .responsible, none, "规划、建设、管理全省统一的政务云网基础设施、政务数据中心、数据共享交换平台和数据开放平台等政务数据资源共享开放基础设施"⟩
theorem rule_81c10b79a073_19 (e : Evidence) :
    review check_81c10b79a073_19 e = .matched ↔ confirmed check_81c10b79a073_19 e :=
  matched_iff check_81c10b79a073_19 e
example : tests check_81c10b79a073_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第十条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内农民专业合作社的指导、扶持、服务等工作，
分工和明示地域核对
-/
def check_b9076149f48b_10 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "", .responsible, (some "本行政区域内"), "农民专业合作社的指导、扶持、服务等工作"⟩
theorem rule_b9076149f48b_10 (e : Evidence) :
    review check_b9076149f48b_10 e = .matched ↔ confirmed check_b9076149f48b_10 e :=
  matched_iff check_b9076149f48b_10 e
example : tests check_b9076149f48b_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第十二条（节选）　居民委员会向居民会议负责并报告工作。
分工和事项分别核对
-/
def check_2d59d7ef1b29_12 : Rule :=
  ⟨"居民委员会向居民会议", "", .responsible, none, "并报告工作"⟩
theorem rule_2d59d7ef1b29_12 (e : Evidence) :
    review check_2d59d7ef1b29_12 e = .matched ↔ confirmed check_2d59d7ef1b29_12 e :=
  matched_iff check_2d59d7ef1b29_12 e
example : tests check_2d59d7ef1b29_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第五条（节选）　县级以上人民政府残疾人工作委员会，负责组织、协调、指导、督促有关单位做好残疾人事业的工作，
分工和事项分别核对
-/
def check_bed25dc007e5_5 : Rule :=
  ⟨"县级以上人民政府残疾人工作委员会", "", .responsible, none, "组织、协调、指导、督促有关单位做好残疾人事业的工作"⟩
theorem rule_bed25dc007e5_5 (e : Evidence) :
    review check_bed25dc007e5_5 e = .matched ↔ confirmed check_bed25dc007e5_5 e :=
  matched_iff check_bed25dc007e5_5 e
example : tests check_bed25dc007e5_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第四条（节选）　省人民政府水行政主管部门依法负责全省水资源的统一管理和监督，
分工和明示地域核对
-/
def check_c8ac1cd755d4_4 : Rule :=
  ⟨"省人民政府水行政主管部门", "依法", .responsible, (some "全省"), "水资源的统一管理和监督"⟩
theorem rule_c8ac1cd755d4_4 (e : Evidence) :
    review check_c8ac1cd755d4_4 e = .matched ↔ confirmed check_c8ac1cd755d4_4 e :=
  matched_iff check_c8ac1cd755d4_4 e
example : tests check_c8ac1cd755d4_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第十九条（节选）　县级以上渔业行政主管部门依法组织渔业资源的调查和评估，
分工和事项分别核对
-/
def check_94e5dbdee1f6_19 : Rule :=
  ⟨"县级以上渔业行政主管部门", "依法", .organize, none, "渔业资源的调查和评估"⟩
theorem rule_94e5dbdee1f6_19 (e : Evidence) :
    review check_94e5dbdee1f6_19 e = .matched ↔ confirmed check_94e5dbdee1f6_19 e :=
  matched_iff check_94e5dbdee1f6_19 e
example : tests check_94e5dbdee1f6_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第七条（节选）　〔应急体系建设规划〕县级以上人民政府负责组织编制突发事件应急体系建设规划，
分工和事项分别核对
-/
def check_8aee92e0b832_7 : Rule :=
  ⟨"〔应急体系建设规划〕县级以上人民政府", "", .responsible, none, "组织编制突发事件应急体系建设规划"⟩
theorem rule_8aee92e0b832_7 (e : Evidence) :
    review check_8aee92e0b832_7 e = .matched ↔ confirmed check_8aee92e0b832_7 e :=
  matched_iff check_8aee92e0b832_7 e
example : tests check_8aee92e0b832_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第二十三条（节选）　〔应急预案指导监督〕县级以上应急管理办公室负责突发事件应急预案制定、修订的指导监督工作。
分工和事项分别核对
-/
def check_8aee92e0b832_23 : Rule :=
  ⟨"〔应急预案指导监督〕县级以上应急管理办公室", "", .responsible, none, "突发事件应急预案制定、修订的指导监督工作"⟩
theorem rule_8aee92e0b832_23 (e : Evidence) :
    review check_8aee92e0b832_23 e = .matched ↔ confirmed check_8aee92e0b832_23 e :=
  matched_iff check_8aee92e0b832_23 e
example : tests check_8aee92e0b832_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第二十条（节选）　县级以上机关事务管理部门负责本级机关保障性住房的统一规划、建设、管理等工作，
分工和事项分别核对
-/
def check_c400b3f14503_20 : Rule :=
  ⟨"县级以上机关事务管理部门", "", .responsible, none, "本级机关保障性住房的统一规划、建设、管理等工作"⟩
theorem rule_c400b3f14503_20 (e : Evidence) :
    review check_c400b3f14503_20 e = .matched ↔ confirmed check_c400b3f14503_20 e :=
  matched_iff check_c400b3f14503_20 e
example : tests check_c400b3f14503_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第七条（节选）　省档案行政管理部门主管本省档案事业，
分工和事项分别核对
-/
def check_39788490fa08_7 : Rule :=
  ⟨"省档案行政管理部门", "", .inCharge, none, "本省档案事业"⟩
theorem rule_39788490fa08_7 (e : Evidence) :
    review check_39788490fa08_7 e = .matched ↔ confirmed check_39788490fa08_7 e :=
  matched_iff check_39788490fa08_7 e
example : tests check_39788490fa08_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第九条（节选）　省气象主管机构负责全省气候资源的综合调查、区划工作，
分工和明示地域核对
-/
def check_b8f78d49542e_9 : Rule :=
  ⟨"省气象主管机构", "", .responsible, (some "全省"), "气候资源的综合调查、区划工作"⟩
theorem rule_b8f78d49542e_9 (e : Evidence) :
    review check_b8f78d49542e_9 e = .matched ↔ confirmed check_b8f78d49542e_9 e :=
  matched_iff check_b8f78d49542e_9 e
example : tests check_b8f78d49542e_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第四条（节选）　省水行政主管部门主管全省的水文工作，
分工和明示地域核对
-/
def check_8b6c80f213af_4 : Rule :=
  ⟨"省水行政主管部门", "", .inCharge, (some "全省的"), "水文工作"⟩
theorem rule_8b6c80f213af_4 (e : Evidence) :
    review check_8b6c80f213af_4 e = .matched ↔ confirmed check_8b6c80f213af_4 e :=
  matched_iff check_8b6c80f213af_4 e
example : tests check_8b6c80f213af_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第四十七条（节选）　省水行政主管部门组织编制渭河防御洪水方案，
分工和事项分别核对
-/
def check_872bf1468634_47 : Rule :=
  ⟨"省水行政主管部门", "", .organize, none, "编制渭河防御洪水方案"⟩
theorem rule_872bf1468634_47 (e : Evidence) :
    review check_872bf1468634_47 e = .matched ↔ confirmed check_872bf1468634_47 e :=
  matched_iff check_872bf1468634_47 e
example : tests check_872bf1468634_47 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第四条（节选）　县级以上生态环境主管部门负责生态环境监测服务活动的监督管理，
分工和事项分别核对
-/
def check_459b02bc5b9d_4 : Rule :=
  ⟨"县级以上生态环境主管部门", "", .responsible, none, "生态环境监测服务活动的监督管理"⟩
theorem rule_459b02bc5b9d_4 (e : Evidence) :
    review check_459b02bc5b9d_4 e = .matched ↔ confirmed check_459b02bc5b9d_4 e :=
  matched_iff check_459b02bc5b9d_4 e
example : tests check_459b02bc5b9d_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第三十四条（节选）　省畜牧兽医主管部门负责全省畜禽屠宰证、章、标志牌的管理工作，
分工和明示地域核对
-/
def check_68a00af2e0b4_34 : Rule :=
  ⟨"省畜牧兽医主管部门", "", .responsible, (some "全省"), "畜禽屠宰证、章、标志牌的管理工作"⟩
theorem rule_68a00af2e0b4_34 (e : Evidence) :
    review check_68a00af2e0b4_34 e = .matched ↔ confirmed check_68a00af2e0b4_34 e :=
  matched_iff check_68a00af2e0b4_34 e
example : tests check_68a00af2e0b4_34 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第十四条（节选）　人力资源和社会保障部门负责监督管理劳动力市场，
分工和事项分别核对
-/
def check_ef23a25d815c_14 : Rule :=
  ⟨"人力资源和社会保障部门", "", .responsible, none, "监督管理劳动力市场"⟩
theorem rule_ef23a25d815c_14 (e : Evidence) :
    review check_ef23a25d815c_14 e = .matched ↔ confirmed check_ef23a25d815c_14 e :=
  matched_iff check_ef23a25d815c_14 e
example : tests check_ef23a25d815c_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第十五条（节选）　教育行政部门负责指导学校管理校园秩序，
分工和事项分别核对
-/
def check_ef23a25d815c_15 : Rule :=
  ⟨"教育行政部门", "", .responsible, none, "指导学校管理校园秩序"⟩
theorem rule_ef23a25d815c_15 (e : Evidence) :
    review check_ef23a25d815c_15 e = .matched ↔ confirmed check_ef23a25d815c_15 e :=
  matched_iff check_ef23a25d815c_15 e
example : tests check_ef23a25d815c_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第二十一条（节选）　县级以上工业和信息化行政主管部门负责工业节能的监督管理工作，
分工和事项分别核对
-/
def check_4c1341e9c87e_21 : Rule :=
  ⟨"县级以上工业和信息化行政主管部门", "", .responsible, none, "工业节能的监督管理工作"⟩
theorem rule_4c1341e9c87e_21 (e : Evidence) :
    review check_4c1341e9c87e_21 e = .matched ↔ confirmed check_4c1341e9c87e_21 e :=
  matched_iff check_4c1341e9c87e_21 e
example : tests check_4c1341e9c87e_21 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第二十五条（节选）　县级以上住房城乡建设行政主管部门负责建筑节能的监督管理工作，
分工和事项分别核对
-/
def check_4c1341e9c87e_25 : Rule :=
  ⟨"县级以上住房城乡建设行政主管部门", "", .responsible, none, "建筑节能的监督管理工作"⟩
theorem rule_4c1341e9c87e_25 (e : Evidence) :
    review check_4c1341e9c87e_25 e = .matched ↔ confirmed check_4c1341e9c87e_25 e :=
  matched_iff check_4c1341e9c87e_25 e
example : tests check_4c1341e9c87e_25 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第二十七条（节选）　县级以上交通运输行政主管部门负责交通运输节能的监督管理工作，
分工和事项分别核对
-/
def check_4c1341e9c87e_27 : Rule :=
  ⟨"县级以上交通运输行政主管部门", "", .responsible, none, "交通运输节能的监督管理工作"⟩
theorem rule_4c1341e9c87e_27 (e : Evidence) :
    review check_4c1341e9c87e_27 e = .matched ↔ confirmed check_4c1341e9c87e_27 e :=
  matched_iff check_4c1341e9c87e_27 e
example : tests check_4c1341e9c87e_27 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第五条（节选）　县级以上人民政府司法行政部门承担本级人民政府行政执法监督的具体工作。
分工和事项分别核对
-/
def check_7a14496b584e_5 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "", .undertake, none, "本级人民政府行政执法监督的具体工作"⟩
theorem rule_7a14496b584e_5 (e : Evidence) :
    review check_7a14496b584e_5 e = .matched ↔ confirmed check_7a14496b584e_5 e :=
  matched_iff check_7a14496b584e_5 e
example : tests check_7a14496b584e_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第七条（节选）　常务委员会预算工作机构协助本级人民代表大会财政经济委员会承担审查预算草案、预算调整方案、决算草案和监督预算执行等方面的具体工作。
分工和事项分别核对
-/
def check_6fa6cdae210a_7 : Rule :=
  ⟨"常务委员会预算工作机构", "", .assist, none, "本级人民代表大会财政经济委员会承担审查预算草案、预算调整方案、决算草案和监督预算执行等方面的具体工作"⟩
theorem rule_6fa6cdae210a_7 (e : Evidence) :
    review check_6fa6cdae210a_7 e = .matched ↔ confirmed check_6fa6cdae210a_7 e :=
  matched_iff check_6fa6cdae210a_7 e
example : tests check_6fa6cdae210a_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第七条（节选）　省黄帝陵文化园区管理委员会负责黄帝陵保护、管理和文化传承利用，
分工和事项分别核对
-/
def check_8a1329c7f4f4_7 : Rule :=
  ⟨"省黄帝陵文化园区管理委员会", "", .responsible, none, "黄帝陵保护、管理和文化传承利用"⟩
theorem rule_8a1329c7f4f4_7 (e : Evidence) :
    review check_8a1329c7f4f4_7 e = .matched ↔ confirmed check_8a1329c7f4f4_7 e :=
  matched_iff check_8a1329c7f4f4_7 e
example : tests check_8a1329c7f4f4_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第十条（节选）　黄陵县人民政府组织编制黄帝陵保护规划，
分工和事项分别核对
-/
def check_8a1329c7f4f4_10 : Rule :=
  ⟨"黄陵县人民政府", "", .organize, none, "编制黄帝陵保护规划"⟩
theorem rule_8a1329c7f4f4_10 (e : Evidence) :
    review check_8a1329c7f4f4_10 e = .matched ↔ confirmed check_8a1329c7f4f4_10 e :=
  matched_iff check_8a1329c7f4f4_10 e
example : tests check_8a1329c7f4f4_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
