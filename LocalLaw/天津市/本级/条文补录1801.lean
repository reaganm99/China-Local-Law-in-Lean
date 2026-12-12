import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第八条（节选）　企业、事业单位应当根据本单位的实际和需要，制定继续教育计划并负责组织实施。
根据实际情况办理
-/
def check_3045d1dfb912_8 : Rule := ⟨"企业、事业单位", .circumstance, "根据本单位的实际和需要", "制定继续教育计划并负责组织实施"⟩
theorem rule_3045d1dfb912_8 (e : Evidence) :
    review check_3045d1dfb912_8 e = .missing ↔ gap check_3045d1dfb912_8 e :=
  gap_iff check_3045d1dfb912_8 e
example : tests check_3045d1dfb912_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第六条（节选）　义务植树主管部门应当根据国家规定及本市国民经济和社会发展计划，确定义务植树的任务和场地，
依明示要求办理
-/
def check_89eb8488d368_6 : Rule := ⟨"义务植树主管部门", .instruction, "根据国家规定及本市国民经济和社会发展计划", "确定义务植树的任务和场地"⟩
theorem rule_89eb8488d368_6 (e : Evidence) :
    review check_89eb8488d368_6 e = .missing ↔ gap check_89eb8488d368_6 e :=
  gap_iff check_89eb8488d368_6 e
example : tests check_89eb8488d368_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第四十条（节选）　相关区人民政府应当根据乡村特色和地域特点，鼓励和引导农民采用新型建造技术和绿色建材，
根据实际情况办理
-/
def check_a8975c7c9aa4_40 : Rule := ⟨"相关区人民政府", .circumstance, "根据乡村特色和地域特点", "鼓励和引导农民采用新型建造技术和绿色建材"⟩
theorem rule_a8975c7c9aa4_40 (e : Evidence) :
    review check_a8975c7c9aa4_40 e = .missing ↔ gap check_a8975c7c9aa4_40 e :=
  gap_iff check_a8975c7c9aa4_40 e
example : tests check_a8975c7c9aa4_40 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文节选
第九条（节选）　生产者、销售者应当根据产品标准，提供详细的安装、维护、使用说明及相应服务。
依明示要求办理
-/
def check_c412e2e5f2d1_9 : Rule := ⟨"生产者、销售者", .instruction, "根据产品标准", "提供详细的安装、维护、使用说明及相应服务"⟩
theorem rule_c412e2e5f2d1_9 (e : Evidence) :
    review check_c412e2e5f2d1_9 e = .missing ↔ gap check_c412e2e5f2d1_9 e :=
  gap_iff check_c412e2e5f2d1_9 e
example : tests check_c412e2e5f2d1_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第九条（节选）　区气象主管机构应当根据当地气候、气象灾害特点、地理、人口密度等情况，提出人工影响天气作业站点的布设意见，
根据实际情况办理
-/
def check_f6cb13ad1e55_9 : Rule := ⟨"区气象主管机构", .circumstance, "根据当地气候、气象灾害特点、地理、人口密度等情况", "提出人工影响天气作业站点的布设意见"⟩
theorem rule_f6cb13ad1e55_9 (e : Evidence) :
    review check_f6cb13ad1e55_9 e = .missing ↔ gap check_f6cb13ad1e55_9 e :=
  gap_iff check_f6cb13ad1e55_9 e
example : tests check_f6cb13ad1e55_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第二十一条（节选）　用人单位应当根据生产经营、科技创新和技术进步的需要，制定职工培训计划，
根据实际情况办理
-/
def check_78f151ec4977_21 : Rule := ⟨"用人单位", .circumstance, "根据生产经营、科技创新和技术进步的需要", "制定职工培训计划"⟩
theorem rule_78f151ec4977_21 (e : Evidence) :
    review check_78f151ec4977_21 e = .missing ↔ gap check_78f151ec4977_21 e :=
  gap_iff check_78f151ec4977_21 e
example : tests check_78f151ec4977_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第十一条（节选）　市人大常委会开展执法检查，应当按照精干、效能的原则，组织执法检查组。
依明示要求办理
-/
def check_9b878f7b56ad_11 : Rule := ⟨"市人大常委会开展执法检查，", .instruction, "按照精干、效能的原则", "组织执法检查组"⟩
theorem rule_9b878f7b56ad_11 (e : Evidence) :
    review check_9b878f7b56ad_11 e = .missing ↔ gap check_9b878f7b56ad_11 e :=
  gap_iff check_9b878f7b56ad_11 e
example : tests check_9b878f7b56ad_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第十八条（节选）　企业应当依照法律和国家有关规定，实行企务公开，
依明示要求办理
-/
def check_4b0d181c5d4e_18 : Rule := ⟨"企业", .instruction, "依照法律和国家有关规定", "实行企务公开"⟩
theorem rule_4b0d181c5d4e_18 (e : Evidence) :
    review check_4b0d181c5d4e_18 e = .missing ↔ gap check_4b0d181c5d4e_18 e :=
  gap_iff check_4b0d181c5d4e_18 e
example : tests check_4b0d181c5d4e_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第五条（节选）　市和区人民政府有关部门、有关单位应当按照各自职责，做好优化营商环境相关工作。
依明示要求办理
-/
def check_f1fa9058ea0b_5 : Rule := ⟨"市和区人民政府有关部门、有关单位", .instruction, "按照各自职责", "做好优化营商环境相关工作"⟩
theorem rule_f1fa9058ea0b_5 (e : Evidence) :
    review check_f1fa9058ea0b_5 e = .missing ↔ gap check_f1fa9058ea0b_5 e :=
  gap_iff check_f1fa9058ea0b_5 e
example : tests check_f1fa9058ea0b_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第五十六条（节选）　市和区人民政府应当根据本行政区域人口、经济社会发展水平，合理设置教育机构、医疗机构、养老机构和托幼机构，
根据实际情况办理
-/
def check_f1fa9058ea0b_56 : Rule := ⟨"市和区人民政府", .circumstance, "根据本行政区域人口、经济社会发展水平", "合理设置教育机构、医疗机构、养老机构和托幼机构"⟩
theorem rule_f1fa9058ea0b_56 (e : Evidence) :
    review check_f1fa9058ea0b_56 e = .missing ↔ gap check_f1fa9058ea0b_56 e :=
  gap_iff check_f1fa9058ea0b_56 e
example : tests check_f1fa9058ea0b_56 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第六条（节选）　市和区人民政府应当按照规划，安排城乡供电线路走廊、电缆通道、区域变电所、区域配电所等基础设施建设用地。
依明示要求办理
-/
def check_1932c9dd51bc_6 : Rule := ⟨"市和区人民政府", .instruction, "按照规划", "安排城乡供电线路走廊、电缆通道、区域变电所、区域配电所等基础设施建设用地"⟩
theorem rule_1932c9dd51bc_6 (e : Evidence) :
    review check_1932c9dd51bc_6 e = .missing ↔ gap check_1932c9dd51bc_6 e :=
  gap_iff check_1932c9dd51bc_6 e
example : tests check_1932c9dd51bc_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第二十七条（节选）　市商务行政管理部门应当根据商业发展需要，建立健全面向全市商业企业的公共服务信息平台，
根据实际情况办理
-/
def check_40171d116b14_27 : Rule := ⟨"市商务行政管理部门", .circumstance, "根据商业发展需要", "建立健全面向全市商业企业的公共服务信息平台"⟩
theorem rule_40171d116b14_27 (e : Evidence) :
    review check_40171d116b14_27 e = .missing ↔ gap check_40171d116b14_27 e :=
  gap_iff check_40171d116b14_27 e
example : tests check_40171d116b14_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第二十九条（节选）　承储企业应当根据市发展改革、商务行政管理部门要求，落实生活必需商品应急储备任务。
依明示要求办理
-/
def check_40171d116b14_29 : Rule := ⟨"承储企业", .instruction, "根据市发展改革、商务行政管理部门要求", "落实生活必需商品应急储备任务"⟩
theorem rule_40171d116b14_29 (e : Evidence) :
    review check_40171d116b14_29 e = .missing ↔ gap check_40171d116b14_29 e :=
  gap_iff check_40171d116b14_29 e
example : tests check_40171d116b14_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第三十一条（节选）　市和区县人民政府有关部门应当按照各自职责分工，加强商业领域行政执法，
依明示要求办理
-/
def check_40171d116b14_31 : Rule := ⟨"市和区县人民政府有关部门", .instruction, "按照各自职责分工", "加强商业领域行政执法"⟩
theorem rule_40171d116b14_31 (e : Evidence) :
    review check_40171d116b14_31 e = .missing ↔ gap check_40171d116b14_31 e :=
  gap_iff check_40171d116b14_31 e
example : tests check_40171d116b14_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第五条（节选）　市人民政府有关部门和区人民政府应当根据全市大数据发展应用规划，编制本部门、本地区的大数据发展应用专项规划，
依明示要求办理
-/
def check_2523c83fab3b_5 : Rule := ⟨"市人民政府有关部门和区人民政府", .instruction, "根据全市大数据发展应用规划", "编制本部门、本地区的大数据发展应用专项规划"⟩
theorem rule_2523c83fab3b_5 (e : Evidence) :
    review check_2523c83fab3b_5 e = .missing ↔ gap check_2523c83fab3b_5 e :=
  gap_iff check_2523c83fab3b_5 e
example : tests check_2523c83fab3b_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第十五条（节选）　海水淡化企业应当按照生态环境保护等法律、法规及标准要求，依法确定海水淡化浓盐水的排放方式和排放去向。
依明示要求办理
-/
def check_7dd19bbaff8f_15 : Rule := ⟨"海水淡化企业", .instruction, "按照生态环境保护等法律、法规及标准要求", "依法确定海水淡化浓盐水的排放方式和排放去向"⟩
theorem rule_7dd19bbaff8f_15 (e : Evidence) :
    review check_7dd19bbaff8f_15 e = .missing ↔ gap check_7dd19bbaff8f_15 e :=
  gap_iff check_7dd19bbaff8f_15 e
example : tests check_7dd19bbaff8f_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第二十五条（节选）　互联网信息主管部门应当按照实施网络强国战略的要求，依法加强网络空间治理，
依明示要求办理
-/
def check_11b3d906f18f_25 : Rule := ⟨"互联网信息主管部门", .instruction, "按照实施网络强国战略的要求", "依法加强网络空间治理"⟩
theorem rule_11b3d906f18f_25 (e : Evidence) :
    review check_11b3d906f18f_25 e = .missing ↔ gap check_11b3d906f18f_25 e :=
  gap_iff check_11b3d906f18f_25 e
example : tests check_11b3d906f18f_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第三十条（节选）　本市社会团体、企业事业单位、基层群众性自治组织和其他组织，应当结合自身特点，发挥各自优势，
结合特定情况办理
-/
def check_11b3d906f18f_30 : Rule := ⟨"本市社会团体、企业事业单位、基层群众性自治组织和其他组织，", .consider, "结合自身特点", "发挥各自优势"⟩
theorem rule_11b3d906f18f_30 (e : Evidence) :
    review check_11b3d906f18f_30 e = .missing ↔ gap check_11b3d906f18f_30 e :=
  gap_iff check_11b3d906f18f_30 e
example : tests check_11b3d906f18f_30 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第三十一条（节选）　工会、共青团、妇联、残联等应当根据各自章程规定，加强精神文明宣传教育，
依明示要求办理
-/
def check_11b3d906f18f_31 : Rule := ⟨"工会、共青团、妇联、残联等", .instruction, "根据各自章程规定", "加强精神文明宣传教育"⟩
theorem rule_11b3d906f18f_31 (e : Evidence) :
    review check_11b3d906f18f_31 e = .missing ↔ gap check_11b3d906f18f_31 e :=
  gap_iff check_11b3d906f18f_31 e
example : tests check_11b3d906f18f_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第六条（节选）　国家机关、企业事业单位和工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织应当结合各自特点，组织开展日常体育锻炼和各级各类体育运动会等全民健身活动。
结合特定情况办理
-/
def check_ccea61a72eec_6 : Rule := ⟨"国家机关、企业事业单位和工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", .consider, "结合各自特点", "组织开展日常体育锻炼和各级各类体育运动会等全民健身活动"⟩
theorem rule_ccea61a72eec_6 (e : Evidence) :
    review check_ccea61a72eec_6 e = .missing ↔ gap check_ccea61a72eec_6 e :=
  gap_iff check_ccea61a72eec_6 e
example : tests check_ccea61a72eec_6 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第三十三条（节选）　地下建设项目应当按照法律、法规规定的抗震设防要求，进行抗震设防。
依明示要求办理
-/
def check_d03b7849f840_33 : Rule := ⟨"地下建设项目", .instruction, "按照法律、法规规定的抗震设防要求", "进行抗震设防"⟩
theorem rule_d03b7849f840_33 (e : Evidence) :
    review check_d03b7849f840_33 e = .missing ↔ gap check_d03b7849f840_33 e :=
  gap_iff check_d03b7849f840_33 e
example : tests check_d03b7849f840_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第十四条（节选）　在各类规划中，应当根据规划内容和深度要求，划定基础设施、轨道交通、道路、河道、绿化用地、历史文化街区以及历史建筑等规划控制线。
依明示要求办理
-/
def check_c2f1437f4504_14 : Rule := ⟨"在各类规划中，", .instruction, "根据规划内容和深度要求", "划定基础设施、轨道交通、道路、河道、绿化用地、历史文化街区以及历史建筑等规划控制线"⟩
theorem rule_c2f1437f4504_14 (e : Evidence) :
    review check_c2f1437f4504_14 e = .missing ↔ gap check_c2f1437f4504_14 e :=
  gap_iff check_c2f1437f4504_14 e
example : tests check_c2f1437f4504_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第二十二条（节选）　城市更新项目实施主体应当依据城市更新片区策划方案，编制城市更新项目实施方案。
依明示要求办理
-/
def check_b8083ba54a43_22 : Rule := ⟨"城市更新项目实施主体", .instruction, "依据城市更新片区策划方案", "编制城市更新项目实施方案"⟩
theorem rule_b8083ba54a43_22 (e : Evidence) :
    review check_b8083ba54a43_22 e = .missing ↔ gap check_b8083ba54a43_22 e :=
  gap_iff check_b8083ba54a43_22 e
example : tests check_b8083ba54a43_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第三十一条（节选）　市医疗保障行政部门应当按照国家规定，制定完善基本医疗保险定点医药机构协议管理办法。
依明示要求办理
-/
def check_83ad3ddb4c04_31 : Rule := ⟨"市医疗保障行政部门", .instruction, "按照国家规定", "制定完善基本医疗保险定点医药机构协议管理办法"⟩
theorem rule_83ad3ddb4c04_31 (e : Evidence) :
    review check_83ad3ddb4c04_31 e = .missing ↔ gap check_83ad3ddb4c04_31 e :=
  gap_iff check_83ad3ddb4c04_31 e
example : tests check_83ad3ddb4c04_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第十四条（节选）　新建排放重点大气污染物的工业项目，应当按照有利于减排、资源循环利用和集中治理的原则，集中安排在工业园区建设。
依明示要求办理
-/
def check_9a0d228dba15_14 : Rule := ⟨"新建排放重点大气污染物的工业项目，", .instruction, "按照有利于减排、资源循环利用和集中治理的原则", "集中安排在工业园区建设"⟩
theorem rule_9a0d228dba15_14 (e : Evidence) :
    review check_9a0d228dba15_14 e = .missing ↔ gap check_9a0d228dba15_14 e :=
  gap_iff check_9a0d228dba15_14 e
example : tests check_9a0d228dba15_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第六十一条（节选）　建设工程、房屋拆除工程、市政道路工程、水务工程、园林绿化工程等施工现场，施工单位应当按照有关规定，采取设置围挡、苫盖、道路硬化、喷淋、冲洗等措施防治扬尘污染。
依明示要求办理
-/
def check_9a0d228dba15_61 : Rule := ⟨"建设工程、房屋拆除工程、市政道路工程、水务工程、园林绿化工程等施工现场，施工单位", .instruction, "按照有关规定", "采取设置围挡、苫盖、道路硬化、喷淋、冲洗等措施防治扬尘污染"⟩
theorem rule_9a0d228dba15_61 (e : Evidence) :
    review check_9a0d228dba15_61 e = .missing ↔ gap check_9a0d228dba15_61 e :=
  gap_iff check_9a0d228dba15_61 e
example : tests check_9a0d228dba15_61 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第五条（节选）　发展改革、教育、工业和信息化、公安、财政、规划资源、生态环境、住房城乡建设、城市管理、交通运输、水务、农业农村、商务、数据、体育等有关部门应当按照各自职责，做好大运河文化遗产保护、传承和利用工作。
依明示要求办理
-/
def check_3456a7933764_5 : Rule := ⟨"发展改革、教育、工业和信息化、公安、财政、规划资源、生态环境、住房城乡建设、城市管理、交通运输、水务、农业农村、商务、数据、体育等有关部门", .instruction, "按照各自职责", "做好大运河文化遗产保护、传承和利用工作"⟩
theorem rule_3456a7933764_5 (e : Evidence) :
    review check_3456a7933764_5 e = .missing ↔ gap check_3456a7933764_5 e :=
  gap_iff check_3456a7933764_5 e
example : tests check_3456a7933764_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第十一条（节选）　区、县教育行政部门应当根据本行政区域内学校布局以及适龄儿童、少年的数量和分布状况，合理确定学校的招生范围和招生办法，
根据实际情况办理
-/
def check_a5d0d9d206bc_11 : Rule := ⟨"区、县教育行政部门", .circumstance, "根据本行政区域内学校布局以及适龄儿童、少年的数量和分布状况", "合理确定学校的招生范围和招生办法"⟩
theorem rule_a5d0d9d206bc_11 (e : Evidence) :
    review check_a5d0d9d206bc_11 e = .missing ↔ gap check_a5d0d9d206bc_11 e :=
  gap_iff check_a5d0d9d206bc_11 e
example : tests check_a5d0d9d206bc_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第十五条（节选）　市教育行政部门应当根据国家有关规定和教育教学的需要，制定本市义务教育学校的办学标准。
根据实际情况办理
-/
def check_a5d0d9d206bc_15 : Rule := ⟨"市教育行政部门", .circumstance, "根据国家有关规定和教育教学的需要", "制定本市义务教育学校的办学标准"⟩
theorem rule_a5d0d9d206bc_15 (e : Evidence) :
    review check_a5d0d9d206bc_15 e = .missing ↔ gap check_a5d0d9d206bc_15 e :=
  gap_iff check_a5d0d9d206bc_15 e
example : tests check_a5d0d9d206bc_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第六条（节选）　市和区农业、水务、林业等部门(统称农业技术推广部门)应当根据国民经济和社会发展规划，制定本系统农业技术推广相关规划、计划，
依明示要求办理
-/
def check_dbe5e9489fa4_6 : Rule := ⟨"市和区农业、水务、林业等部门(统称农业技术推广部门)", .instruction, "根据国民经济和社会发展规划", "制定本系统农业技术推广相关规划、计划"⟩
theorem rule_dbe5e9489fa4_6 (e : Evidence) :
    review check_dbe5e9489fa4_6 e = .missing ↔ gap check_dbe5e9489fa4_6 e :=
  gap_iff check_dbe5e9489fa4_6 e
example : tests check_dbe5e9489fa4_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第十五条（节选）　取得执业资格的人类辅助生殖技术、人类精子库技术的服务机构，应当按照规定的执业范围和国家规定的标准、规范，提供相应的技术服务。
依明示要求办理
-/
def check_2f6c88a4c174_15 : Rule := ⟨"取得执业资格的人类辅助生殖技术、人类精子库技术的服务机构，", .instruction, "按照规定的执业范围和国家规定的标准、规范", "提供相应的技术服务"⟩
theorem rule_2f6c88a4c174_15 (e : Evidence) :
    review check_2f6c88a4c174_15 e = .missing ↔ gap check_2f6c88a4c174_15 e :=
  gap_iff check_2f6c88a4c174_15 e
example : tests check_2f6c88a4c174_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第十六条（节选）　对接触可能导致胎儿发生先天缺陷的有害因素的怀孕女职工，其所在单位应当按照国家和本市的有关规定，安排进行定期健康检查。
依明示要求办理
-/
def check_2f6c88a4c174_16 : Rule := ⟨"对接触可能导致胎儿发生先天缺陷的有害因素的怀孕女职工，其所在单位", .instruction, "按照国家和本市的有关规定", "安排进行定期健康检查"⟩
theorem rule_2f6c88a4c174_16 (e : Evidence) :
    review check_2f6c88a4c174_16 e = .missing ↔ gap check_2f6c88a4c174_16 e :=
  gap_iff check_2f6c88a4c174_16 e
example : tests check_2f6c88a4c174_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第三条（节选）　本市行政区域内的国家机关、社会团体、企业事业组织，应当按照各自的职责，做好敬老、养老工作，
依明示要求办理
-/
def check_cfb3ec064d78_3 : Rule := ⟨"本市行政区域内的国家机关、社会团体、企业事业组织，", .instruction, "按照各自的职责", "做好敬老、养老工作"⟩
theorem rule_cfb3ec064d78_3 (e : Evidence) :
    review check_cfb3ec064d78_3 e = .missing ↔ gap check_cfb3ec064d78_3 e :=
  gap_iff check_cfb3ec064d78_3 e
example : tests check_cfb3ec064d78_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第十二条（节选）　市和区、县人民政府民族事务工作部门，应当按照法律、法规和市人民政府的有关规定，做好清真食品生产经营活动的监督管理工作。
依明示要求办理
-/
def check_ff8bfe264e50_12 : Rule := ⟨"市和区、县人民政府民族事务工作部门，", .instruction, "按照法律、法规和市人民政府的有关规定", "做好清真食品生产经营活动的监督管理工作"⟩
theorem rule_ff8bfe264e50_12 (e : Evidence) :
    review check_ff8bfe264e50_12 e = .missing ↔ gap check_ff8bfe264e50_12 e :=
  gap_iff check_ff8bfe264e50_12 e
example : tests check_ff8bfe264e50_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第二十一条（节选）　市和区人民政府应当按照统一安排、分步实施的原则，推进既有架空管线入地改造。
依明示要求办理
-/
def check_d33e5e249ba3_21 : Rule := ⟨"市和区人民政府", .instruction, "按照统一安排、分步实施的原则", "推进既有架空管线入地改造"⟩
theorem rule_d33e5e249ba3_21 (e : Evidence) :
    review check_d33e5e249ba3_21 e = .missing ↔ gap check_d33e5e249ba3_21 e :=
  gap_iff check_d33e5e249ba3_21 e
example : tests check_d33e5e249ba3_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第五十二条（节选）　教育、市场监管、卫生健康、公安等部门应当按照职责，依法加强对学校食堂、学校校外配餐企业的监督管理，
依明示要求办理
-/
def check_28bde0b0a6f8_52 : Rule := ⟨"教育、市场监管、卫生健康、公安等部门", .instruction, "按照职责", "依法加强对学校食堂、学校校外配餐企业的监督管理"⟩
theorem rule_28bde0b0a6f8_52 (e : Evidence) :
    review check_28bde0b0a6f8_52 e = .missing ↔ gap check_28bde0b0a6f8_52 e :=
  gap_iff check_28bde0b0a6f8_52 e
example : tests check_28bde0b0a6f8_52 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第三十七条（节选）　施工总承包单位、专业承包单位应当按照国家和本市有关规定，督促劳务分包单位落实建筑业劳务用工管理制度。
依明示要求办理
-/
def check_11269947277d_37 : Rule := ⟨"施工总承包单位、专业承包单位", .instruction, "按照国家和本市有关规定", "督促劳务分包单位落实建筑业劳务用工管理制度"⟩
theorem rule_11269947277d_37 (e : Evidence) :
    review check_11269947277d_37 e = .missing ↔ gap check_11269947277d_37 e :=
  gap_iff check_11269947277d_37 e
example : tests check_11269947277d_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第四条（节选）　规划、建设、市容、环保、工商、公安、消防、人防、地震、安全生产监督等有关行政主管部门，应当按照各自职责，做好房屋安全使用的管理工作。
依明示要求办理
-/
def check_e762b438bbcc_4 : Rule := ⟨"规划、建设、市容、环保、工商、公安、消防、人防、地震、安全生产监督等有关行政主管部门，", .instruction, "按照各自职责", "做好房屋安全使用的管理工作"⟩
theorem rule_e762b438bbcc_4 (e : Evidence) :
    review check_e762b438bbcc_4 e = .missing ↔ gap check_e762b438bbcc_4 e :=
  gap_iff check_e762b438bbcc_4 e
example : tests check_e762b438bbcc_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第二十五条（节选）　市发展改革部门应当依据市级政府投资三年滚动计划及国家宏观调控政策，统筹研究各行业主管部门报送的计划建议，
依明示要求办理
-/
def check_b1a2fea0e82d_25 : Rule := ⟨"市发展改革部门", .instruction, "依据市级政府投资三年滚动计划及国家宏观调控政策", "统筹研究各行业主管部门报送的计划建议"⟩
theorem rule_b1a2fea0e82d_25 (e : Evidence) :
    review check_b1a2fea0e82d_25 e = .missing ↔ gap check_b1a2fea0e82d_25 e :=
  gap_iff check_b1a2fea0e82d_25 e
example : tests check_b1a2fea0e82d_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第二十八条（节选）　市和区人民政府应当按照国土空间规划要求，推进城市绿道、骑行专线、登山步道、慢行系统、交通驿站等旅游休闲设施建设。
依明示要求办理
-/
def check_5945dc7423fb_28 : Rule := ⟨"市和区人民政府", .instruction, "按照国土空间规划要求", "推进城市绿道、骑行专线、登山步道、慢行系统、交通驿站等旅游休闲设施建设"⟩
theorem rule_5945dc7423fb_28 (e : Evidence) :
    review check_5945dc7423fb_28 e = .missing ↔ gap check_5945dc7423fb_28 e :=
  gap_iff check_5945dc7423fb_28 e
example : tests check_5945dc7423fb_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第三十九条（节选）　市财政、税务主管部门应当根据国家有关规定，及时制定民办学校享受国家税收优惠政策的具体实施办法，
依明示要求办理
-/
def check_34d0618c519f_39 : Rule := ⟨"市财政、税务主管部门", .instruction, "根据国家有关规定", "及时制定民办学校享受国家税收优惠政策的具体实施办法"⟩
theorem rule_34d0618c519f_39 (e : Evidence) :
    review check_34d0618c519f_39 e = .missing ↔ gap check_34d0618c519f_39 e :=
  gap_iff check_34d0618c519f_39 e
example : tests check_34d0618c519f_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第十二条（节选）　市和区、县人民政府、有关部门和单位，应当根据雨、雪、冰冻等发生的特点，定期组织开展各种排水设施检查，
根据实际情况办理
-/
def check_33053375771f_12 : Rule := ⟨"市和区、县人民政府、有关部门和单位，", .circumstance, "根据雨、雪、冰冻等发生的特点", "定期组织开展各种排水设施检查"⟩
theorem rule_33053375771f_12 (e : Evidence) :
    review check_33053375771f_12 e = .missing ↔ gap check_33053375771f_12 e :=
  gap_iff check_33053375771f_12 e
example : tests check_33053375771f_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第二十五条（节选）　市和区、县人民政府有关部门应当按照气象灾害应急预案的分工，做好主要河流、水库的水量调度，
依明示要求办理
-/
def check_33053375771f_25 : Rule := ⟨"市和区、县人民政府有关部门", .instruction, "按照气象灾害应急预案的分工", "做好主要河流、水库的水量调度"⟩
theorem rule_33053375771f_25 (e : Evidence) :
    review check_33053375771f_25 e = .missing ↔ gap check_33053375771f_25 e :=
  gap_iff check_33053375771f_25 e
example : tests check_33053375771f_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第三十条（节选）　规划资源、水行政、生态环境等部门应当按照职责分工，定期开展地下水资源状况调查评价，
依明示要求办理
-/
def check_1565e1b7abde_30 : Rule := ⟨"规划资源、水行政、生态环境等部门", .instruction, "按照职责分工", "定期开展地下水资源状况调查评价"⟩
theorem rule_1565e1b7abde_30 (e : Evidence) :
    review check_1565e1b7abde_30 e = .missing ↔ gap check_1565e1b7abde_30 e :=
  gap_iff check_1565e1b7abde_30 e
example : tests check_1565e1b7abde_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第四十七条（节选）　市和有关区人民政府及其有关部门应当按照职责分工和分级保护、分类实施的原则，加强监督管理。
依明示要求办理
-/
def check_1565e1b7abde_47 : Rule := ⟨"市和有关区人民政府及其有关部门", .instruction, "按照职责分工和分级保护、分类实施的原则", "加强监督管理"⟩
theorem rule_1565e1b7abde_47 (e : Evidence) :
    review check_1565e1b7abde_47 e = .missing ↔ gap check_1565e1b7abde_47 e :=
  gap_iff check_1565e1b7abde_47 e
example : tests check_1565e1b7abde_47 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第十条（节选）　水行政主管部门应当根据河道专业规划和河道实际状况，制定河道整治与建设的年度计划；
根据实际情况办理
-/
def check_f3f9cd133403_10 : Rule := ⟨"水行政主管部门", .circumstance, "根据河道专业规划和河道实际状况", "制定河道整治与建设的年度计划"⟩
theorem rule_f3f9cd133403_10 (e : Evidence) :
    review check_f3f9cd133403_10 e = .missing ↔ gap check_f3f9cd133403_10 e :=
  gap_iff check_f3f9cd133403_10 e
example : tests check_f3f9cd133403_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第十条（节选）　有关国家机关主要负责人应当按照履行推进法治建设第一责任人职责的要求，组织推动和落实法治宣传教育工作任务。
依明示要求办理
-/
def check_aac27703cae1_10 : Rule := ⟨"有关国家机关主要负责人", .instruction, "按照履行推进法治建设第一责任人职责的要求", "组织推动和落实法治宣传教育工作任务"⟩
theorem rule_aac27703cae1_10 (e : Evidence) :
    review check_aac27703cae1_10 e = .missing ↔ gap check_aac27703cae1_10 e :=
  gap_iff check_aac27703cae1_10 e
example : tests check_aac27703cae1_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第十九条（节选）　企业和其他生产经营者应当结合自身特点，开展法治宣传教育，
结合特定情况办理
-/
def check_aac27703cae1_19 : Rule := ⟨"企业和其他生产经营者", .consider, "结合自身特点", "开展法治宣传教育"⟩
theorem rule_aac27703cae1_19 (e : Evidence) :
    review check_aac27703cae1_19 e = .missing ↔ gap check_aac27703cae1_19 e :=
  gap_iff check_aac27703cae1_19 e
example : tests check_aac27703cae1_19 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第二十七条（节选）　公共图书馆、博物馆、纪念馆、文化馆等应当根据自身特点和条件，开展公益法治宣传教育。
根据实际情况办理
-/
def check_aac27703cae1_27 : Rule := ⟨"公共图书馆、博物馆、纪念馆、文化馆等", .circumstance, "根据自身特点和条件", "开展公益法治宣传教育"⟩
theorem rule_aac27703cae1_27 (e : Evidence) :
    review check_aac27703cae1_27 e = .missing ↔ gap check_aac27703cae1_27 e :=
  gap_iff check_aac27703cae1_27 e
example : tests check_aac27703cae1_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第九条（节选）　国家机关应当结合本单位情况，安排生态文明教育实施计划，
结合特定情况办理
-/
def check_23eba352c589_9 : Rule := ⟨"国家机关", .consider, "结合本单位情况", "安排生态文明教育实施计划"⟩
theorem rule_23eba352c589_9 (e : Evidence) :
    review check_23eba352c589_9 e = .missing ↔ gap check_23eba352c589_9 e :=
  gap_iff check_23eba352c589_9 e
example : tests check_23eba352c589_9 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第十四条（节选）　工会、共青团、妇联等人民团体应当结合工作特点和工作实际，加强对职工、青少年、妇女等群体的生态文明教育，
结合特定情况办理
-/
def check_23eba352c589_14 : Rule := ⟨"工会、共青团、妇联等人民团体", .consider, "结合工作特点和工作实际", "加强对职工、青少年、妇女等群体的生态文明教育"⟩
theorem rule_23eba352c589_14 (e : Evidence) :
    review check_23eba352c589_14 e = .missing ↔ gap check_23eba352c589_14 e :=
  gap_iff check_23eba352c589_14 e
example : tests check_23eba352c589_14 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第十三条（节选）　新建、改建、扩建建设项目应当按照国家和本市相关标准规范，配套建设生活垃圾分类收集设施。
依明示要求办理
-/
def check_97e8557f0368_13 : Rule := ⟨"新建、改建、扩建建设项目", .instruction, "按照国家和本市相关标准规范", "配套建设生活垃圾分类收集设施"⟩
theorem rule_97e8557f0368_13 (e : Evidence) :
    review check_97e8557f0368_13 e = .missing ↔ gap check_97e8557f0368_13 e :=
  gap_iff check_97e8557f0368_13 e
example : tests check_97e8557f0368_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第五条（节选）　发展改革、规划、建设、国土房管、交通、财政、水务、林业、市场监管等相关部门，应当按照各自职责，做好电力设施保护工作。
依明示要求办理
-/
def check_42d4e63e4bc2_5 : Rule := ⟨"发展改革、规划、建设、国土房管、交通、财政、水务、林业、市场监管等相关部门，", .instruction, "按照各自职责", "做好电力设施保护工作"⟩
theorem rule_42d4e63e4bc2_5 (e : Evidence) :
    review check_42d4e63e4bc2_5 e = .missing ↔ gap check_42d4e63e4bc2_5 e :=
  gap_iff check_42d4e63e4bc2_5 e
example : tests check_42d4e63e4bc2_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第四十一条（节选）　公用设施、公共场所的照明和大型建筑物装饰性景观照明，应当按照节能要求，优先使用节电的技术、产品和新能源，
依明示要求办理
-/
def check_c4127df071bb_41 : Rule := ⟨"公用设施、公共场所的照明和大型建筑物装饰性景观照明，", .instruction, "按照节能要求", "优先使用节电的技术、产品和新能源"⟩
theorem rule_c4127df071bb_41 (e : Evidence) :
    review check_c4127df071bb_41 e = .missing ↔ gap check_c4127df071bb_41 e :=
  gap_iff check_c4127df071bb_41 e
example : tests check_c4127df071bb_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第十九条（节选）　工会、共青团、妇联应当结合各自工作对象特点，加强对青少年群体的禁毒宣传教育。
结合特定情况办理
-/
def check_059695ed251c_19 : Rule := ⟨"工会、共青团、妇联", .consider, "结合各自工作对象特点", "加强对青少年群体的禁毒宣传教育"⟩
theorem rule_059695ed251c_19 (e : Evidence) :
    review check_059695ed251c_19 e = .missing ↔ gap check_059695ed251c_19 e :=
  gap_iff check_059695ed251c_19 e
example : tests check_059695ed251c_19 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第二十条（节选）　市和区人民政府应当根据情况变化，及时调整危险源、危险区域的登记。
根据实际情况办理
-/
def check_17aebc376d83_20 : Rule := ⟨"市和区人民政府", .circumstance, "根据情况变化", "及时调整危险源、危险区域的登记"⟩
theorem rule_17aebc376d83_20 (e : Evidence) :
    review check_17aebc376d83_20 e = .missing ↔ gap check_17aebc376d83_20 e :=
  gap_iff check_17aebc376d83_20 e
example : tests check_17aebc376d83_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第十六条（节选）　工会、共青团、妇联、科协、红十字会等团体和组织，应当结合各自职责和工作特点，协助做好突发公共卫生事件应急处置工作。
结合特定情况办理
-/
def check_65f63c8970f6_16 : Rule := ⟨"工会、共青团、妇联、科协、红十字会等团体和组织，", .consider, "结合各自职责和工作特点", "协助做好突发公共卫生事件应急处置工作"⟩
theorem rule_65f63c8970f6_16 (e : Evidence) :
    review check_65f63c8970f6_16 e = .missing ↔ gap check_65f63c8970f6_16 e :=
  gap_iff check_65f63c8970f6_16 e
example : tests check_65f63c8970f6_16 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第三十一条（节选）　市人民政府应当根据国家下达的地方政府粮食储备总量规模，统筹粮食供需形势、调控和应急需要等因素，
根据实际情况办理
-/
def check_23a30bbbffe6_31 : Rule := ⟨"市人民政府", .circumstance, "根据国家下达的地方政府粮食储备总量规模", "统筹粮食供需形势、调控和应急需要等因素"⟩
theorem rule_23a30bbbffe6_31 (e : Evidence) :
    review check_23a30bbbffe6_31 e = .missing ↔ gap check_23a30bbbffe6_31 e :=
  gap_iff check_23a30bbbffe6_31 e
example : tests check_23a30bbbffe6_31 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第五十条（节选）　从事粮食收购、加工、销售的规模以上经营者应当按照市人民政府的规定，执行特定情况下的粮食库存量。
依明示要求办理
-/
def check_23a30bbbffe6_50 : Rule := ⟨"从事粮食收购、加工、销售的规模以上经营者", .instruction, "按照市人民政府的规定", "执行特定情况下的粮食库存量"⟩
theorem rule_23a30bbbffe6_50 (e : Evidence) :
    review check_23a30bbbffe6_50 e = .missing ↔ gap check_23a30bbbffe6_50 e :=
  gap_iff check_23a30bbbffe6_50 e
example : tests check_23a30bbbffe6_50 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第七条（节选）　市和区人民政府以及有关部门、单位应当按照职责分工，做好本行政区域内南水北调、引滦入津等工程的运行和保护工作，
依明示要求办理
-/
def check_4d01c3ceb63c_7 : Rule := ⟨"市和区人民政府以及有关部门、单位", .instruction, "按照职责分工", "做好本行政区域内南水北调、引滦入津等工程的运行和保护工作"⟩
theorem rule_4d01c3ceb63c_7 (e : Evidence) :
    review check_4d01c3ceb63c_7 e = .missing ↔ gap check_4d01c3ceb63c_7 e :=
  gap_iff check_4d01c3ceb63c_7 e
example : tests check_4d01c3ceb63c_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第三十九条（节选）　公用设施、公共场所的照明和大型建筑物装饰性景观照明，应当按照节能要求，优先使用节电的技术、产品和新能源，
依明示要求办理
-/
def check_bd5974a5473a_39 : Rule := ⟨"公用设施、公共场所的照明和大型建筑物装饰性景观照明，", .instruction, "按照节能要求", "优先使用节电的技术、产品和新能源"⟩
theorem rule_bd5974a5473a_39 (e : Evidence) :
    review check_bd5974a5473a_39 e = .missing ↔ gap check_bd5974a5473a_39 e :=
  gap_iff check_bd5974a5473a_39 e
example : tests check_bd5974a5473a_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第十七条（节选）　交通运输、城市管理、公用事业管理、公安机关交通管理等部门，应当按照各自职责，管理维护所辖道路、桥梁、隧道以及道路交通安全设施，
依明示要求办理
-/
def check_a97898b6f428_17 : Rule := ⟨"交通运输、城市管理、公用事业管理、公安机关交通管理等部门，", .instruction, "按照各自职责", "管理维护所辖道路、桥梁、隧道以及道路交通安全设施"⟩
theorem rule_a97898b6f428_17 (e : Evidence) :
    review check_a97898b6f428_17 e = .missing ↔ gap check_a97898b6f428_17 e :=
  gap_iff check_a97898b6f428_17 e
example : tests check_a97898b6f428_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第三十六条（节选）　交通运输、公安、城市管理等部门应当按照规定，加强对互联网租赁自行车投放总量调控、停放秩序管理等监督管理。
依明示要求办理
-/
def check_a97898b6f428_36 : Rule := ⟨"交通运输、公安、城市管理等部门", .instruction, "按照规定", "加强对互联网租赁自行车投放总量调控、停放秩序管理等监督管理"⟩
theorem rule_a97898b6f428_36 (e : Evidence) :
    review check_a97898b6f428_36 e = .missing ↔ gap check_a97898b6f428_36 e :=
  gap_iff check_a97898b6f428_36 e
example : tests check_a97898b6f428_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第十九条（节选）　各级人民政府及其有关部门、人民检察院、人民法院、共产主义青年团、少年先锋队、妇女联合会、残疾人联合会、关心下一代工作委员会等应当结合实际，组织、举办多种形式的预防未成年人犯罪宣传教育活动。
结合特定情况办理
-/
def check_7748fcb17c58_19 : Rule := ⟨"各级人民政府及其有关部门、人民检察院、人民法院、共产主义青年团、少年先锋队、妇女联合会、残疾人联合会、关心下一代工作委员会等", .consider, "结合实际", "组织、举办多种形式的预防未成年人犯罪宣传教育活动"⟩
theorem rule_7748fcb17c58_19 (e : Evidence) :
    review check_7748fcb17c58_19 e = .missing ↔ gap check_7748fcb17c58_19 e :=
  gap_iff check_7748fcb17c58_19 e
example : tests check_7748fcb17c58_19 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第二十二条（节选）　市发展改革、工业和信息化、规划资源、商务、文化和旅游、交通运输等部门以及滨海新区人民政府应当按照职责分工，开展重点临港产业链分析，
依明示要求办理
-/
def check_82fe368a224f_22 : Rule := ⟨"市发展改革、工业和信息化、规划资源、商务、文化和旅游、交通运输等部门以及滨海新区人民政府", .instruction, "按照职责分工", "开展重点临港产业链分析"⟩
theorem rule_82fe368a224f_22 (e : Evidence) :
    review check_82fe368a224f_22 e = .missing ↔ gap check_82fe368a224f_22 e :=
  gap_iff check_82fe368a224f_22 e
example : tests check_82fe368a224f_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第二十五条（节选）　市规划资源、交通运输、发展改革、文化和旅游等部门以及相关区人民政府应当按照职责分工，加强统筹规划，
依明示要求办理
-/
def check_82fe368a224f_25 : Rule := ⟨"市规划资源、交通运输、发展改革、文化和旅游等部门以及相关区人民政府", .instruction, "按照职责分工", "加强统筹规划"⟩
theorem rule_82fe368a224f_25 (e : Evidence) :
    review check_82fe368a224f_25 e = .missing ↔ gap check_82fe368a224f_25 e :=
  gap_iff check_82fe368a224f_25 e
example : tests check_82fe368a224f_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第二十一条（节选）　滨海新区应当按照依法合规、风险可控、商业可持续的原则，推进金融改革创新，
依明示要求办理
-/
def check_3cc4e70e5bb8_21 : Rule := ⟨"滨海新区", .instruction, "按照依法合规、风险可控、商业可持续的原则", "推进金融改革创新"⟩
theorem rule_3cc4e70e5bb8_21 (e : Evidence) :
    review check_3cc4e70e5bb8_21 e = .missing ↔ gap check_3cc4e70e5bb8_21 e :=
  gap_iff check_3cc4e70e5bb8_21 e
example : tests check_3cc4e70e5bb8_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第三十六条（节选）　滨海新区应当按照国家有关规定，支持金融业实施更大力度的对外开放举措，
依明示要求办理
-/
def check_3cc4e70e5bb8_36 : Rule := ⟨"滨海新区", .instruction, "按照国家有关规定", "支持金融业实施更大力度的对外开放举措"⟩
theorem rule_3cc4e70e5bb8_36 (e : Evidence) :
    review check_3cc4e70e5bb8_36 e = .missing ↔ gap check_3cc4e70e5bb8_36 e :=
  gap_iff check_3cc4e70e5bb8_36 e
example : tests check_3cc4e70e5bb8_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
