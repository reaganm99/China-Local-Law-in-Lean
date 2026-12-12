import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第二十四条（节选）　县级以上人民政府财政部门负责国有资本经营预算草案的编制工作，国有资产监督管理机构向财政部门提出国有资本经营预算建议草案。
层级职责核对
-/
def check_d4ffc7ba2a70_24 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "财政部门"), false, .assignment, "国有资本经营预算草案的编制工作，国有资产监督管理机构向财政部门提出国有资本经营预算建议草案"⟩
theorem rule_d4ffc7ba2a70_24 (e : Evidence) :
    review check_d4ffc7ba2a70_24 e = .differentLevel ↔
    (e check_d4ffc7ba2a70_24).area = .yes ∧ ∃ k, (e check_d4ffc7ba2a70_24).category = some k ∧
      k ∉ check_d4ffc7ba2a70_24.named := other_level_iff check_d4ffc7ba2a70_24 e
example : tests check_d4ffc7ba2a70_24 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第十条（节选）　省、设区的市、县（市、区）人民政府应当建立集中提供公共法律服务的场所，统一命名为公共法律服务中心。
层级履行核对
-/
def check_ff516fa19743_10 : Rule :=
  ⟨"省、设区的市、县（市、区）人民政府", [.province, .dividedCity, .county, .countyCity, .district], none, false, .duty, "建立集中提供公共法律服务的场所，统一命名为公共法律服务中心"⟩
theorem rule_ff516fa19743_10 (e : Evidence) :
    review check_ff516fa19743_10 e = .differentLevel ↔
    (e check_ff516fa19743_10).area = .yes ∧ ∃ k, (e check_ff516fa19743_10).category = some k ∧
      k ∉ check_ff516fa19743_10.named := other_level_iff check_ff516fa19743_10 e
example : tests check_ff516fa19743_10 =
    [.fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第十二条（节选）　县（市、区）人民政府司法行政部门应当在村民委员会、居民委员会设立公共法律服务工作室。
层级履行核对
-/
def check_ff516fa19743_12 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "司法行政部门"), false, .duty, "在村民委员会、居民委员会设立公共法律服务工作室"⟩
theorem rule_ff516fa19743_12 (e : Evidence) :
    review check_ff516fa19743_12 e = .differentLevel ↔
    (e check_ff516fa19743_12).area = .yes ∧ ∃ k, (e check_ff516fa19743_12).category = some k ∧
      k ∉ check_ff516fa19743_12.named := other_level_iff check_ff516fa19743_12 e
example : tests check_ff516fa19743_12 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第十六条（节选）　县（市、区）人民政府民政部门应当将城镇居住区配套建设、配置的社区养老服务设施，通过公开竞争等方式无偿或者低偿委托养老服务组织运营。
层级履行核对
-/
def check_04240c5e77a3_16 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "民政部门"), false, .duty, "将城镇居住区配套建设、配置的社区养老服务设施，通过公开竞争等方式无偿或者低偿委托养老服务组织运营"⟩
theorem rule_04240c5e77a3_16 (e : Evidence) :
    review check_04240c5e77a3_16 e = .differentLevel ↔
    (e check_04240c5e77a3_16).area = .yes ∧ ∃ k, (e check_04240c5e77a3_16).category = some k ∧
      k ∉ check_04240c5e77a3_16.named := other_level_iff check_04240c5e77a3_16 e
example : tests check_04240c5e77a3_16 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第四条（节选）　县级以上人民政府负责本行政区域内历史文化名城、名镇、名村的保护和监督管理工作，协调解决工作中的重大问题，将历史文化名城、名镇、名村保护工作纳入国民经济和社会发展规划，安排保护资金列入本级财政预算。
层级职责核对
-/
def check_0e7762a63ea7_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内历史文化名城、名镇、名村的保护和监督管理工作，协调解决工作中的重大问题，将历史文化名城、名镇、名村保护工作纳入国民经济和社会发展规划，安排保护资金列入本级财政预算"⟩
theorem rule_0e7762a63ea7_4 (e : Evidence) :
    review check_0e7762a63ea7_4 e = .differentLevel ↔
    (e check_0e7762a63ea7_4).area = .yes ∧ ∃ k, (e check_0e7762a63ea7_4).category = some k ∧
      k ∉ check_0e7762a63ea7_4.named := other_level_iff check_0e7762a63ea7_4 e
example : tests check_0e7762a63ea7_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第十九条（节选）　县级以上人民政府及其有关部门应当为金融机构和地方金融组织开展相关抵（质）押物融资业务提供便利；
层级履行核对
-/
def check_071ecaa0feff_19 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "为金融机构和地方金融组织开展相关抵（质）押物融资业务提供便利"⟩
theorem rule_071ecaa0feff_19 (e : Evidence) :
    review check_071ecaa0feff_19 e = .differentLevel ↔
    (e check_071ecaa0feff_19).area = .yes ∧ ∃ k, (e check_071ecaa0feff_19).category = some k ∧
      k ∉ check_071ecaa0feff_19.named := other_level_iff check_071ecaa0feff_19 e
example : tests check_071ecaa0feff_19 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第二十三条（节选）　省、设区的市人民政府应当依托对外经济合作基础和区位优势，推进金融合作示范区和金融服务产业园区规划建设，加强与国际金融组织合作与交流，支持企业在国际资本市场直接融资。
层级履行核对
-/
def check_071ecaa0feff_23 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "依托对外经济合作基础和区位优势，推进金融合作示范区和金融服务产业园区规划建设，加强与国际金融组织合作与交流，支持企业在国际资本市场直接融资"⟩
theorem rule_071ecaa0feff_23 (e : Evidence) :
    review check_071ecaa0feff_23 e = .differentLevel ↔
    (e check_071ecaa0feff_23).area = .yes ∧ ∃ k, (e check_071ecaa0feff_23).category = some k ∧
      k ∉ check_071ecaa0feff_23.named := other_level_iff check_071ecaa0feff_23 e
example : tests check_071ecaa0feff_23 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第三十九条（节选）　设区的市人民政府应当按照统一部署，对公共数据进行安全备份。
层级履行核对
-/
def check_039a7bf182e0_39 : Rule :=
  ⟨"设区的市人民政府", [.dividedCity], none, false, .duty, "按照统一部署，对公共数据进行安全备份"⟩
theorem rule_039a7bf182e0_39 (e : Evidence) :
    review check_039a7bf182e0_39 e = .differentLevel ↔
    (e check_039a7bf182e0_39).area = .yes ∧ ∃ k, (e check_039a7bf182e0_39).category = some k ∧
      k ∉ check_039a7bf182e0_39.named := other_level_iff check_039a7bf182e0_39 e
example : tests check_039a7bf182e0_39 =
    [.differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第四十二条（节选）　县级以上人民政府应当根据大气污染防治的需要划定区域和时段，禁止露天烧烤、骑墙（窗）烧烤或者为露天烧烤、骑墙（窗）烧烤提供场地。
层级履行核对
-/
def check_3a96df763123_42 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "根据大气污染防治的需要划定区域和时段，禁止露天烧烤、骑墙（窗）烧烤或者为露天烧烤、骑墙（窗）烧烤提供场地"⟩
theorem rule_3a96df763123_42 (e : Evidence) :
    review check_3a96df763123_42 e = .differentLevel ↔
    (e check_3a96df763123_42).area = .yes ∧ ∃ k, (e check_3a96df763123_42).category = some k ∧
      k ∉ check_3a96df763123_42.named := other_level_iff check_3a96df763123_42 e
example : tests check_3a96df763123_42 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第十一条（节选）　县级以上人民政府应当保障公办学校安全工作所需经费；
层级履行核对
-/
def check_a9a199b748f7_11 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "保障公办学校安全工作所需经费"⟩
theorem rule_a9a199b748f7_11 (e : Evidence) :
    review check_a9a199b748f7_11 e = .differentLevel ↔
    (e check_a9a199b748f7_11).area = .yes ∧ ∃ k, (e check_a9a199b748f7_11).category = some k ∧
      k ∉ check_a9a199b748f7_11.named := other_level_iff check_a9a199b748f7_11 e
example : tests check_a9a199b748f7_11 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第五十九条（节选）　省人民政府负有安全生产监督管理职责的部门可以在其法定职权范围内，将安全生产许可证具体审核工作委托设区的市人民政府负有安全生产监督管理职责的部门实施。
层级权限核对
-/
def check_f2944509df6c_59 : Rule :=
  ⟨"省人民政府", [.province], (some "负有安全生产监督管理职责的部门"), false, .power, "在其法定职权范围内，将安全生产许可证具体审核工作委托设区的市人民政府负有安全生产监督管理职责的部门实施"⟩
theorem rule_f2944509df6c_59 (e : Evidence) :
    review check_f2944509df6c_59 e = .differentLevel ↔
    (e check_f2944509df6c_59).area = .yes ∧ ∃ k, (e check_f2944509df6c_59).category = some k ∧
      k ∉ check_f2944509df6c_59.named := other_level_iff check_f2944509df6c_59 e
example : tests check_f2944509df6c_59 =
    [.empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第四条（节选）　县级以上人民政府发展改革部门负责对本行政区域内的招标投标工作进行指导和协调，并对本级人民政府确定的重大建设项目建设过程中的工程招标投标进行监督检查；
层级职责核对
-/
def check_6abcebca8cd5_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "发展改革部门"), false, .assignment, "对本行政区域内的招标投标工作进行指导和协调，并对本级人民政府确定的重大建设项目建设过程中的工程招标投标进行监督检查"⟩
theorem rule_6abcebca8cd5_4 (e : Evidence) :
    review check_6abcebca8cd5_4 e = .differentLevel ↔
    (e check_6abcebca8cd5_4).area = .yes ∧ ∃ k, (e check_6abcebca8cd5_4).category = some k ∧
      k ∉ check_6abcebca8cd5_4.named := other_level_iff check_6abcebca8cd5_4 e
example : tests check_6abcebca8cd5_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第三十七条（节选）　县级以上人民政府及其有关部门应当确定适合残疾人生产、经营的产品和项目，优先安排残疾人集中就业和残疾人创办的企业以及其他残疾人福利性单位生产或者经营，并将其生产、经营的产品和服务纳入政府集中采购目录；
层级履行核对
-/
def check_e6aa27b1e2a6_37 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "确定适合残疾人生产、经营的产品和项目，优先安排残疾人集中就业和残疾人创办的企业以及其他残疾人福利性单位生产或者经营，并将其生产、经营的产品和服务纳入政府集中采购目录"⟩
theorem rule_e6aa27b1e2a6_37 (e : Evidence) :
    review check_e6aa27b1e2a6_37 e = .differentLevel ↔
    (e check_e6aa27b1e2a6_37).area = .yes ∧ ∃ k, (e check_e6aa27b1e2a6_37).category = some k ∧
      k ∉ check_e6aa27b1e2a6_37.named := other_level_iff check_e6aa27b1e2a6_37 e
example : tests check_e6aa27b1e2a6_37 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第四十四条（节选）　县级以上人民政府可以根据本地区道路和交通流量等情况，划定动力驱动三轮车、四轮车等车辆限制通行、禁止通行的区域和时段，规定运输砂石、渣土、土方、建筑废弃物等散装物料车辆行驶的线路、时段和限速标准，设置交通标志，并向社会公布。
层级权限核对
-/
def check_f8d99323e4e3_44 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "根据本地区道路和交通流量等情况，划定动力驱动三轮车、四轮车等车辆限制通行、禁止通行的区域和时段，规定运输砂石、渣土、土方、建筑废弃物等散装物料车辆行驶的线路、时段和限速标准，设置交通标志，并向社会公布"⟩
theorem rule_f8d99323e4e3_44 (e : Evidence) :
    review check_f8d99323e4e3_44 e = .differentLevel ↔
    (e check_f8d99323e4e3_44).area = .yes ∧ ∃ k, (e check_f8d99323e4e3_44).category = some k ∧
      k ∉ check_f8d99323e4e3_44.named := other_level_iff check_f8d99323e4e3_44 e
example : tests check_f8d99323e4e3_44 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第二十一条（节选）　省、设区的市人民政府应当组织教育、民政、卫生健康以及妇女联合会等部门和单位，根据全国家庭教育指导大纲编写或者采用适合不同年龄段未成年人特点、符合本地实际的家庭教育指导读本，制定相应的家庭教育指导服务工作规范和评估规范。
层级履行核对
-/
def check_472da91e071c_21 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "组织教育、民政、卫生健康以及妇女联合会等部门和单位，根据全国家庭教育指导大纲编写或者采用适合不同年龄段未成年人特点、符合本地实际的家庭教育指导读本，制定相应的家庭教育指导服务工作规范和评估规范"⟩
theorem rule_472da91e071c_21 (e : Evidence) :
    review check_472da91e071c_21 e = .differentLevel ↔
    (e check_472da91e071c_21).area = .yes ∧ ∃ k, (e check_472da91e071c_21).category = some k ∧
      k ∉ check_472da91e071c_21.named := other_level_iff check_472da91e071c_21 e
example : tests check_472da91e071c_21 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文节选
第六条（节选）　县级以上人民政府负责教育督导的机构（以下简称教育督导机构）承担本行政区域的教育督导实施工作，在本级人民政府领导下独立行使教育督导职能，并接受上级教育督导机构的业务指导。
层级职责核对
-/
def check_f565d27448f3_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "教育督导的机构（以下简称教育督导机构）承担本行政区域的教育督导实施工作，在本级人民政府领导下独立行使教育督导职能，并接受上级教育督导机构的业务指导"⟩
theorem rule_f565d27448f3_6 (e : Evidence) :
    review check_f565d27448f3_6 e = .differentLevel ↔
    (e check_f565d27448f3_6).area = .yes ∧ ∃ k, (e check_f565d27448f3_6).category = some k ∧
      k ∉ check_f565d27448f3_6.named := other_level_iff check_f565d27448f3_6 e
example : tests check_f565d27448f3_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第十二条（节选）　县（市、区）人民政府文物行政部门应当至少每五年选择部分未定级不可移动文物，报本级人民政府核定公布为县级文物保护单位。
层级履行核对
-/
def check_bf4fbe9dcf81_12 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "文物行政部门"), false, .duty, "至少每五年选择部分未定级不可移动文物，报本级人民政府核定公布为县级文物保护单位"⟩
theorem rule_bf4fbe9dcf81_12 (e : Evidence) :
    review check_bf4fbe9dcf81_12 e = .differentLevel ↔
    (e check_bf4fbe9dcf81_12).area = .yes ∧ ∃ k, (e check_bf4fbe9dcf81_12).category = some k ∧
      k ∉ check_bf4fbe9dcf81_12.named := other_level_iff check_bf4fbe9dcf81_12 e
example : tests check_bf4fbe9dcf81_12 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第十四条（节选）　省、设区的市人民政府有关部门负责组织对其提出立项申请地方标准的起草、征求意见、技术审查等工作，形成地方标准草案，连同编制说明等相关资料送同级标准化主管部门审查。
层级职责核对
-/
def check_9a2c971c9263_14 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], (some "有关部门"), false, .assignment, "组织对其提出立项申请地方标准的起草、征求意见、技术审查等工作，形成地方标准草案，连同编制说明等相关资料送同级标准化主管部门审查"⟩
theorem rule_9a2c971c9263_14 (e : Evidence) :
    review check_9a2c971c9263_14 e = .differentLevel ↔
    (e check_9a2c971c9263_14).area = .yes ∧ ∃ k, (e check_9a2c971c9263_14).category = some k ∧
      k ∉ check_9a2c971c9263_14.named := other_level_iff check_9a2c971c9263_14 e
example : tests check_9a2c971c9263_14 =
    [.assigned, .differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第十条（节选）　县级以上人民政府应当支持建筑节能新技术、新工艺、新材料、新设备的开发与推广使用，限制或者禁止使用能源消耗高的落后技术、工艺、材料和设备。
层级履行核对
-/
def check_0962f592862f_10 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "支持建筑节能新技术、新工艺、新材料、新设备的开发与推广使用，限制或者禁止使用能源消耗高的落后技术、工艺、材料和设备"⟩
theorem rule_0962f592862f_10 (e : Evidence) :
    review check_0962f592862f_10 e = .differentLevel ↔
    (e check_0962f592862f_10).area = .yes ∧ ∃ k, (e check_0962f592862f_10).category = some k ∧
      k ∉ check_0962f592862f_10.named := other_level_iff check_0962f592862f_10 e
example : tests check_0962f592862f_10 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第二十条（节选）　省、设区的市人民政府生态环境主管部门应当落实水功能区水生态环境质量监测制度。
层级履行核对
-/
def check_c2914e3a6f34_20 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], (some "生态环境主管部门"), false, .duty, "落实水功能区水生态环境质量监测制度"⟩
theorem rule_c2914e3a6f34_20 (e : Evidence) :
    review check_c2914e3a6f34_20 e = .differentLevel ↔
    (e check_c2914e3a6f34_20).area = .yes ∧ ∃ k, (e check_c2914e3a6f34_20).category = some k ∧
      k ∉ check_c2914e3a6f34_20.named := other_level_iff check_c2914e3a6f34_20 e
example : tests check_c2914e3a6f34_20 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第三十六条（节选）　县级以上人民政府可以采取公费教育等措施，鼓励具备条件的高等学校毕业生到特殊教育学校或者其他特殊教育机构任教。
层级权限核对
-/
def check_8055cd1bac91_36 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "采取公费教育等措施，鼓励具备条件的高等学校毕业生到特殊教育学校或者其他特殊教育机构任教"⟩
theorem rule_8055cd1bac91_36 (e : Evidence) :
    review check_8055cd1bac91_36 e = .differentLevel ↔
    (e check_8055cd1bac91_36).area = .yes ∧ ∃ k, (e check_8055cd1bac91_36).category = some k ∧
      k ∉ check_8055cd1bac91_36.named := other_level_iff check_8055cd1bac91_36 e
example : tests check_8055cd1bac91_36 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第二十二条（节选）　县级以上人民政府管理节能工作的部门负责协调推进本行政区域内的节能工作，严格落实节能监督管理，依法查处违法用能行为。
层级职责核对
-/
def check_74e2876335f4_22 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "管理节能工作的部门"), false, .assignment, "协调推进本行政区域内的节能工作，严格落实节能监督管理，依法查处违法用能行为"⟩
theorem rule_74e2876335f4_22 (e : Evidence) :
    review check_74e2876335f4_22 e = .differentLevel ↔
    (e check_74e2876335f4_22).area = .yes ∧ ∃ k, (e check_74e2876335f4_22).category = some k ∧
      k ∉ check_74e2876335f4_22.named := other_level_iff check_74e2876335f4_22 e
example : tests check_74e2876335f4_22 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第十六条（节选）　省人民政府自然资源主管部门应当会同有关部门优化整合东平湖、黄河三角洲等区域内的各类自然保护地，科学定位自然保护地的主体功能、边界范围和保护分区，合理布局自然保护地空间，实现自然保护地统一设置、分级管理、分区管控、严格保护，构建以国家公园为主体、自然保护区为基础、各类自然公园为补充的自然保护地管理体系。
层级履行核对
-/
def check_74cfe4940d55_16 : Rule :=
  ⟨"省人民政府", [.province], (some "自然资源主管部门"), false, .duty, "会同有关部门优化整合东平湖、黄河三角洲等区域内的各类自然保护地，科学定位自然保护地的主体功能、边界范围和保护分区，合理布局自然保护地空间，实现自然保护地统一设置、分级管理、分区管控、严格保护，构建以国家公园为主体、自然保护区为基础、各类自然公园为补充的自然保护地管理体系"⟩
theorem rule_74cfe4940d55_16 (e : Evidence) :
    review check_74cfe4940d55_16 e = .differentLevel ↔
    (e check_74cfe4940d55_16).area = .yes ∧ ∃ k, (e check_74cfe4940d55_16).category = some k ∧
      k ∉ check_74cfe4940d55_16.named := other_level_iff check_74cfe4940d55_16 e
example : tests check_74cfe4940d55_16 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第四十一条（节选）　省人民政府应当组织有关部门和黄河流域设区的市人民政府，推进黄河干支流河道整治，因地制宜采取河道清障、清淤疏浚和水土保持等措施；
层级履行核对
-/
def check_74cfe4940d55_41 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "组织有关部门和黄河流域设区的市人民政府，推进黄河干支流河道整治，因地制宜采取河道清障、清淤疏浚和水土保持等措施"⟩
theorem rule_74cfe4940d55_41 (e : Evidence) :
    review check_74cfe4940d55_41 e = .differentLevel ↔
    (e check_74cfe4940d55_41).area = .yes ∧ ∃ k, (e check_74cfe4940d55_41).category = some k ∧
      k ∉ check_74cfe4940d55_41.named := other_level_iff check_74cfe4940d55_41 e
example : tests check_74cfe4940d55_41 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
