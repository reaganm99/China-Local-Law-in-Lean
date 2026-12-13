import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第四条（节选）　市和区县人民政府中小企业发展促进部门负责本条例的组织实施，
分工和事项分别核对
-/
def check_fd08311c2ccb_4 : Rule :=
  ⟨"市和区县人民政府中小企业发展促进部门", "", .responsible, none, "本条例的组织实施"⟩
theorem rule_fd08311c2ccb_4 (e : Evidence) :
    review check_fd08311c2ccb_4 e = .matched ↔ confirmed check_fd08311c2ccb_4 e :=
  matched_iff check_fd08311c2ccb_4 e
example : tests check_fd08311c2ccb_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第八条（节选）　市互联网信息主管部门负责组织、指导、协调和监督本市政务数据共享和开放工作，
分工和事项分别核对
-/
def check_2523c83fab3b_8 : Rule :=
  ⟨"市互联网信息主管部门", "", .responsible, none, "组织、指导、协调和监督本市政务数据共享和开放工作"⟩
theorem rule_2523c83fab3b_8 (e : Evidence) :
    review check_2523c83fab3b_8 e = .matched ↔ confirmed check_2523c83fab3b_8 e :=
  matched_iff check_2523c83fab3b_8 e
example : tests check_2523c83fab3b_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第四十七条（节选）　互联网信息主管部门负责统筹协调本区域数据安全工作，
分工和事项分别核对
-/
def check_2523c83fab3b_47 : Rule :=
  ⟨"互联网信息主管部门", "", .responsible, none, "统筹协调本区域数据安全工作"⟩
theorem rule_2523c83fab3b_47 (e : Evidence) :
    review check_2523c83fab3b_47 e = .matched ↔ confirmed check_2523c83fab3b_47 e :=
  matched_iff check_2523c83fab3b_47 e
example : tests check_2523c83fab3b_47 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第八条（节选）　天开高教科创园管理委员会负责统筹天开高教科创园的建设和发展工作，
分工和事项分别核对
-/
def check_02801c824f6b_8 : Rule :=
  ⟨"天开高教科创园管理委员会", "", .responsible, none, "统筹天开高教科创园的建设和发展工作"⟩
theorem rule_02801c824f6b_8 (e : Evidence) :
    review check_02801c824f6b_8 e = .matched ↔ confirmed check_02801c824f6b_8 e :=
  matched_iff check_02801c824f6b_8 e
example : tests check_02801c824f6b_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第三十五条（节选）　市科学技术行政部门组织建设科技金融对接平台，
分工和事项分别核对
-/
def check_6fa23c517bf7_35 : Rule :=
  ⟨"市科学技术行政部门", "", .organize, none, "建设科技金融对接平台"⟩
theorem rule_6fa23c517bf7_35 (e : Evidence) :
    review check_6fa23c517bf7_35 e = .matched ↔ confirmed check_6fa23c517bf7_35 e :=
  matched_iff check_6fa23c517bf7_35 e
example : tests check_6fa23c517bf7_35 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第五条（节选）　市和区民政部门负责本行政区域内养老服务指导、监督和管理工作，
分工和明示地域核对
-/
def check_c1f051990a50_5 : Rule :=
  ⟨"市和区民政部门", "", .responsible, (some "本行政区域内"), "养老服务指导、监督和管理工作"⟩
theorem rule_c1f051990a50_5 (e : Evidence) :
    review check_c1f051990a50_5 e = .matched ↔ confirmed check_c1f051990a50_5 e :=
  matched_iff check_c1f051990a50_5 e
example : tests check_c1f051990a50_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第六条（节选）　市人民政府组织规划、房地产等行政主管部门编制本市历史风貌建筑和历史风貌建筑区保护规划。
分工和事项分别核对
-/
def check_69180cb24895_6 : Rule :=
  ⟨"市人民政府", "", .organize, none, "规划、房地产等行政主管部门编制本市历史风貌建筑和历史风貌建筑区保护规划"⟩
theorem rule_69180cb24895_6 (e : Evidence) :
    review check_69180cb24895_6 e = .matched ↔ confirmed check_69180cb24895_6 e :=
  matched_iff check_69180cb24895_6 e
example : tests check_69180cb24895_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第五条（节选）　市司法行政部门负责对本市行政区域内司法鉴定活动的监督管理，
分工和事项分别核对
-/
def check_ee98dc9bc782_5 : Rule :=
  ⟨"市司法行政部门", "", .responsible, none, "对本市行政区域内司法鉴定活动的监督管理"⟩
theorem rule_ee98dc9bc782_5 (e : Evidence) :
    review check_ee98dc9bc782_5 e = .matched ↔ confirmed check_ee98dc9bc782_5 e :=
  matched_iff check_ee98dc9bc782_5 e
example : tests check_ee98dc9bc782_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第六十条（节选）　市和区土地储备机构具体承担土地储备工作。
分工和事项分别核对
-/
def check_a4b35057b5bb_60 : Rule :=
  ⟨"市和区土地储备机构", "具体", .undertake, none, "土地储备工作"⟩
theorem rule_a4b35057b5bb_60 (e : Evidence) :
    review check_a4b35057b5bb_60 e = .matched ↔ confirmed check_a4b35057b5bb_60 e :=
  matched_iff check_a4b35057b5bb_60 e
example : tests check_a4b35057b5bb_60 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第十三条（节选）　市人民政府组织开展土壤污染状况详查。
分工和事项分别核对
-/
def check_3edf90c2581f_13 : Rule :=
  ⟨"市人民政府", "", .organize, none, "开展土壤污染状况详查"⟩
theorem rule_3edf90c2581f_13 (e : Evidence) :
    review check_3edf90c2581f_13 e = .matched ↔ confirmed check_3edf90c2581f_13 e :=
  matched_iff check_3edf90c2581f_13 e
example : tests check_3edf90c2581f_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第五十三条（节选）　市供水管理部门负责对供水企业执行国家和本市城市供水水质标准和技术规范的情况进行检查和监督，
分工和事项分别核对
-/
def check_bbd99c4fbf77_53 : Rule :=
  ⟨"市供水管理部门", "", .responsible, none, "对供水企业执行国家和本市城市供水水质标准和技术规范的情况进行检查和监督"⟩
theorem rule_bbd99c4fbf77_53 (e : Evidence) :
    review check_bbd99c4fbf77_53 e = .matched ↔ confirmed check_bbd99c4fbf77_53 e :=
  matched_iff check_bbd99c4fbf77_53 e
example : tests check_bbd99c4fbf77_53 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第五条（节选）　市城市道路管理部门主管本市城市道路的管理工作。
分工和事项分别核对
-/
def check_8bb03f697d33_5 : Rule :=
  ⟨"市城市道路管理部门", "", .inCharge, none, "本市城市道路的管理工作"⟩
theorem rule_8bb03f697d33_5 (e : Evidence) :
    review check_8bb03f697d33_5 e = .matched ↔ confirmed check_8bb03f697d33_5 e :=
  matched_iff check_8bb03f697d33_5 e
example : tests check_8bb03f697d33_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第七条（节选）　市劳动保障行政部门主管本市城镇企业职工养老保险工作。
分工和事项分别核对
-/
def check_8f06f2d45a09_7 : Rule :=
  ⟨"市劳动保障行政部门", "", .inCharge, none, "本市城镇企业职工养老保险工作"⟩
theorem rule_8f06f2d45a09_7 (e : Evidence) :
    review check_8f06f2d45a09_7 e = .matched ↔ confirmed check_8f06f2d45a09_7 e :=
  matched_iff check_8f06f2d45a09_7 e
example : tests check_8f06f2d45a09_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第十五条（节选）　市生态环境主管部门负责大气环境质量和大气污染源的统一监督监测，
分工和事项分别核对
-/
def check_9a0d228dba15_15 : Rule :=
  ⟨"市生态环境主管部门", "", .responsible, none, "大气环境质量和大气污染源的统一监督监测"⟩
theorem rule_9a0d228dba15_15 (e : Evidence) :
    review check_9a0d228dba15_15 e = .matched ↔ confirmed check_9a0d228dba15_15 e :=
  matched_iff check_9a0d228dba15_15 e
example : tests check_9a0d228dba15_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第二十三条（节选）　市和区人民代表大会常务委员会，组织本级人民代表大会代表和受委托组织上一级人民代表大会代表开展闭会期间的活动。
分工和事项分别核对
-/
def check_05ecc0f8c64e_23 : Rule :=
  ⟨"市和区人民代表大会常务委员会", "", .organize, none, "本级人民代表大会代表和受委托组织上一级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_05ecc0f8c64e_23 (e : Evidence) :
    review check_05ecc0f8c64e_23 e = .matched ↔ confirmed check_05ecc0f8c64e_23 e :=
  matched_iff check_05ecc0f8c64e_23 e
example : tests check_05ecc0f8c64e_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第五条（节选）　市和区农业行政主管部门负责本行政区域内农业技术推广工作的组织协调，
分工和明示地域核对
-/
def check_dbe5e9489fa4_5 : Rule :=
  ⟨"市和区农业行政主管部门", "", .responsible, (some "本行政区域内"), "农业技术推广工作的组织协调"⟩
theorem rule_dbe5e9489fa4_5 (e : Evidence) :
    review check_dbe5e9489fa4_5 e = .matched ↔ confirmed check_dbe5e9489fa4_5 e :=
  matched_iff check_dbe5e9489fa4_5 e
example : tests check_dbe5e9489fa4_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第二条（节选）　居民委员会协助所在地的人民政府或者街道办事处开展工作。
分工和事项分别核对
-/
def check_20c636b1e497_2 : Rule :=
  ⟨"居民委员会", "", .assist, none, "所在地的人民政府或者街道办事处开展工作"⟩
theorem rule_20c636b1e497_2 (e : Evidence) :
    review check_20c636b1e497_2 e = .matched ↔ confirmed check_20c636b1e497_2 e :=
  matched_iff check_20c636b1e497_2 e
example : tests check_20c636b1e497_2 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第三十一条（节选）　国有企业和国有控股企业工会委员会组织职工通过职工代表大会（职工大会），
分工和事项分别核对
-/
def check_e3ecc4fc9aeb_31 : Rule :=
  ⟨"国有企业和国有控股企业工会委员会", "", .organize, none, "职工通过职工代表大会（职工大会）"⟩
theorem rule_e3ecc4fc9aeb_31 (e : Evidence) :
    review check_e3ecc4fc9aeb_31 e = .matched ↔ confirmed check_e3ecc4fc9aeb_31 e :=
  matched_iff check_e3ecc4fc9aeb_31 e
example : tests check_e3ecc4fc9aeb_31 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第三十七条（节选）　各级工会的经费审查委员会负责审查本级工会的经费收支、财产管理以及工会资产投资等情况，
分工和事项分别核对
-/
def check_e3ecc4fc9aeb_37 : Rule :=
  ⟨"各级工会的经费审查委员会", "", .responsible, none, "审查本级工会的经费收支、财产管理以及工会资产投资等情况"⟩
theorem rule_e3ecc4fc9aeb_37 (e : Evidence) :
    review check_e3ecc4fc9aeb_37 e = .matched ↔ confirmed check_e3ecc4fc9aeb_37 e :=
  matched_iff check_e3ecc4fc9aeb_37 e
example : tests check_e3ecc4fc9aeb_37 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第十九条（节选）　村务监督机构负责监督村民委员会对村民会议、村民代表会议的决定或者决议的执行情况，
分工和事项分别核对
-/
def check_0cb8576f97a7_19 : Rule :=
  ⟨"村务监督机构", "", .responsible, none, "监督村民委员会对村民会议、村民代表会议的决定或者决议的执行情况"⟩
theorem rule_0cb8576f97a7_19 (e : Evidence) :
    review check_0cb8576f97a7_19 e = .matched ↔ confirmed check_0cb8576f97a7_19 e :=
  matched_iff check_0cb8576f97a7_19 e
example : tests check_0cb8576f97a7_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第三条（节选）　市人民政府林业行政主管部门主管本市林业工作。
分工和事项分别核对
-/
def check_2e2c415bb730_3 : Rule :=
  ⟨"市人民政府林业行政主管部门", "", .inCharge, none, "本市林业工作"⟩
theorem rule_2e2c415bb730_3 (e : Evidence) :
    review check_2e2c415bb730_3 e = .matched ↔ confirmed check_2e2c415bb730_3 e :=
  matched_iff check_2e2c415bb730_3 e
example : tests check_2e2c415bb730_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第四十三条（节选）　市发展改革部门负责监督检查市级政府投资年度计划的执行情况，
分工和事项分别核对
-/
def check_b1a2fea0e82d_43 : Rule :=
  ⟨"市发展改革部门", "", .responsible, none, "监督检查市级政府投资年度计划的执行情况"⟩
theorem rule_b1a2fea0e82d_43 (e : Evidence) :
    review check_b1a2fea0e82d_43 e = .matched ↔ confirmed check_b1a2fea0e82d_43 e :=
  matched_iff check_b1a2fea0e82d_43 e
example : tests check_b1a2fea0e82d_43 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第五十二条（节选）　文化和旅游部门负责对旅游经营者和旅游从业人员信用信息的采集、归集、公开和共享，
分工和事项分别核对
-/
def check_5945dc7423fb_52 : Rule :=
  ⟨"文化和旅游部门", "", .responsible, none, "对旅游经营者和旅游从业人员信用信息的采集、归集、公开和共享"⟩
theorem rule_5945dc7423fb_52 (e : Evidence) :
    review check_5945dc7423fb_52 e = .matched ↔ confirmed check_5945dc7423fb_52 e :=
  matched_iff check_5945dc7423fb_52 e
example : tests check_5945dc7423fb_52 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第七条（节选）　各级人民政府组织实施村民委员会换届选举工作所需经费，
分工和事项分别核对
-/
def check_86e101a0c174_7 : Rule :=
  ⟨"各级人民政府", "", .organize, none, "实施村民委员会换届选举工作所需经费"⟩
theorem rule_86e101a0c174_7 (e : Evidence) :
    review check_86e101a0c174_7 e = .matched ↔ confirmed check_86e101a0c174_7 e :=
  matched_iff check_86e101a0c174_7 e
example : tests check_86e101a0c174_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第六条（节选）　市教育行政部门主管全市民办教育的统筹规划、综合协调和宏观管理，
分工和明示地域核对
-/
def check_34d0618c519f_6 : Rule :=
  ⟨"市教育行政部门", "", .inCharge, (some "全市"), "民办教育的统筹规划、综合协调和宏观管理"⟩
theorem rule_34d0618c519f_6 (e : Evidence) :
    review check_34d0618c519f_6 e = .matched ↔ confirmed check_34d0618c519f_6 e :=
  matched_iff check_34d0618c519f_6 e
example : tests check_34d0618c519f_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第六条（节选）　发展改革部门负责统筹协调促进民营经济发展工作，
分工和事项分别核对
-/
def check_faf73ea8e947_6 : Rule :=
  ⟨"发展改革部门", "", .responsible, none, "统筹协调促进民营经济发展工作"⟩
theorem rule_faf73ea8e947_6 (e : Evidence) :
    review check_faf73ea8e947_6 e = .matched ↔ confirmed check_faf73ea8e947_6 e :=
  matched_iff check_faf73ea8e947_6 e
example : tests check_faf73ea8e947_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第十七条（节选）　市生态环境主管部门负责全市水环境质量和水污染源的统一监督监测，
分工和明示地域核对
-/
def check_6796228f520e_17 : Rule :=
  ⟨"市生态环境主管部门", "", .responsible, (some "全市"), "水环境质量和水污染源的统一监督监测"⟩
theorem rule_6796228f520e_17 (e : Evidence) :
    review check_6796228f520e_17 e = .matched ↔ confirmed check_6796228f520e_17 e :=
  matched_iff check_6796228f520e_17 e
example : tests check_6796228f520e_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第五条（节选）　市规划资源主管部门负责本市湿地资源的监督管理，
分工和事项分别核对
-/
def check_39ebd596ca3b_5 : Rule :=
  ⟨"市规划资源主管部门", "", .responsible, none, "本市湿地资源的监督管理"⟩
theorem rule_39ebd596ca3b_5 (e : Evidence) :
    review check_39ebd596ca3b_5 e = .matched ↔ confirmed check_39ebd596ca3b_5 e :=
  matched_iff check_39ebd596ca3b_5 e
example : tests check_39ebd596ca3b_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第八条（节选）　精神文明建设指导机构的办事机构负责将生态文明教育情况纳入群众性精神文明创建活动。
分工和事项分别核对
-/
def check_23eba352c589_8 : Rule :=
  ⟨"精神文明建设指导机构的办事机构", "", .responsible, none, "将生态文明教育情况纳入群众性精神文明创建活动"⟩
theorem rule_23eba352c589_8 (e : Evidence) :
    review check_23eba352c589_8 e = .matched ↔ confirmed check_23eba352c589_8 e :=
  matched_iff check_23eba352c589_8 e
example : tests check_23eba352c589_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第五条（节选）　市发展改革部门负责碳达峰、碳中和工作领导机制的日常工作，
分工和事项分别核对
-/
def check_c4127df071bb_5 : Rule :=
  ⟨"市发展改革部门", "", .responsible, none, "碳达峰、碳中和工作领导机制的日常工作"⟩
theorem rule_c4127df071bb_5 (e : Evidence) :
    review check_c4127df071bb_5 e = .matched ↔ confirmed check_c4127df071bb_5 e :=
  matched_iff check_c4127df071bb_5 e
example : tests check_c4127df071bb_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第四十二条（节选）　财政部门负责粮食风险基金的监督管理，
分工和事项分别核对
-/
def check_23a30bbbffe6_42 : Rule :=
  ⟨"财政部门", "", .responsible, none, "粮食风险基金的监督管理"⟩
theorem rule_23a30bbbffe6_42 (e : Evidence) :
    review check_23a30bbbffe6_42 e = .matched ↔ confirmed check_23a30bbbffe6_42 e :=
  matched_iff check_23a30bbbffe6_42 e
example : tests check_23a30bbbffe6_42 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第五条（节选）　联席会议负责统筹、指导、协调、推动红色资源保护与传承工作，
分工和事项分别核对
-/
def check_73ae437a02ae_5 : Rule :=
  ⟨"联席会议", "", .responsible, none, "统筹、指导、协调、推动红色资源保护与传承工作"⟩
theorem rule_73ae437a02ae_5 (e : Evidence) :
    review check_73ae437a02ae_5 e = .matched ↔ confirmed check_73ae437a02ae_5 e :=
  matched_iff check_73ae437a02ae_5 e
example : tests check_73ae437a02ae_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第六条（节选）　市交通运输主管部门主管本市港口行政管理工作，
分工和事项分别核对
-/
def check_82fe368a224f_6 : Rule :=
  ⟨"市交通运输主管部门", "", .inCharge, none, "本市港口行政管理工作"⟩
theorem rule_82fe368a224f_6 (e : Evidence) :
    review check_82fe368a224f_6 e = .matched ↔ confirmed check_82fe368a224f_6 e :=
  matched_iff check_82fe368a224f_6 e
example : tests check_82fe368a224f_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
