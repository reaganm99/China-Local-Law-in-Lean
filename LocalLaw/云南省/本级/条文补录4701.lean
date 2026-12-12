import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第二十四条（节选）　省人民政府应当在规定的时间内报告办理结果。
层级履行核对
-/
def check_45e8c844b237_24 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "在规定的时间内报告办理结果"⟩
theorem rule_45e8c844b237_24 (e : Evidence) :
    review check_45e8c844b237_24 e = .differentLevel ↔
    (e check_45e8c844b237_24).area = .yes ∧ ∃ k, (e check_45e8c844b237_24).category = some k ∧
      k ∉ check_45e8c844b237_24.named := other_level_iff check_45e8c844b237_24 e
example : tests check_45e8c844b237_24 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第十一条（节选）　县（市、区）人民政府交通运输主管部门应当根据农村公路规划编制农村公路年度建设计划，并按照规定程序报经批准后组织实施。
层级履行核对
-/
def check_d68e3d3cfcfe_11 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "交通运输主管部门"), false, .duty, "根据农村公路规划编制农村公路年度建设计划，并按照规定程序报经批准后组织实施"⟩
theorem rule_d68e3d3cfcfe_11 (e : Evidence) :
    review check_d68e3d3cfcfe_11 e = .differentLevel ↔
    (e check_d68e3d3cfcfe_11).area = .yes ∧ ∃ k, (e check_d68e3d3cfcfe_11).category = some k ∧
      k ∉ check_d68e3d3cfcfe_11.named := other_level_iff check_d68e3d3cfcfe_11 e
example : tests check_d68e3d3cfcfe_11 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第十三条（节选）　省人民政府口岸主管部门负责对全省口岸功能布局进行分类指导，根据口岸基础设施状况、产业集聚水平和配套服务能力等差异性实施口岸分类管理，加强重点口岸建设，提高口岸开放整体效益。
层级职责核对
-/
def check_0d599cdc0152_13 : Rule :=
  ⟨"省人民政府", [.province], (some "口岸主管部门"), false, .assignment, "对全省口岸功能布局进行分类指导，根据口岸基础设施状况、产业集聚水平和配套服务能力等差异性实施口岸分类管理，加强重点口岸建设，提高口岸开放整体效益"⟩
theorem rule_0d599cdc0152_13 (e : Evidence) :
    review check_0d599cdc0152_13 e = .differentLevel ↔
    (e check_0d599cdc0152_13).area = .yes ∧ ∃ k, (e check_0d599cdc0152_13).category = some k ∧
      k ∉ check_0d599cdc0152_13.named := other_level_iff check_0d599cdc0152_13 e
example : tests check_0d599cdc0152_13 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第四十五条（节选）　县级以上人民政府农业农村主管部门负责指导农业固体废物回收利用体系建设，推动农业固体废物的综合利用、无害化处置，鼓励和引导有关单位和其他生产经营者依法收集、贮存、运输、利用、处置农业固体废物，加强监督管理，防止污染环境。
层级职责核对
-/
def check_88f520676101_45 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "农业农村主管部门"), false, .assignment, "指导农业固体废物回收利用体系建设，推动农业固体废物的综合利用、无害化处置，鼓励和引导有关单位和其他生产经营者依法收集、贮存、运输、利用、处置农业固体废物，加强监督管理，防止污染环境"⟩
theorem rule_88f520676101_45 (e : Evidence) :
    review check_88f520676101_45 e = .differentLevel ↔
    (e check_88f520676101_45).area = .yes ∧ ∃ k, (e check_88f520676101_45).category = some k ∧
      k ∉ check_88f520676101_45.named := other_level_iff check_88f520676101_45 e
example : tests check_88f520676101_45 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第六十二条（节选）　县级以上人民政府应当将土地利用年度计划的执行情况列为国民经济和社会发展年度计划执行情况的内容，向同级人民代表大会报告；
层级履行核对
-/
def check_05f6355fd45e_62 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "将土地利用年度计划的执行情况列为国民经济和社会发展年度计划执行情况的内容，向同级人民代表大会报告"⟩
theorem rule_05f6355fd45e_62 (e : Evidence) :
    review check_05f6355fd45e_62 e = .differentLevel ↔
    (e check_05f6355fd45e_62).area = .yes ∧ ∃ k, (e check_05f6355fd45e_62).category = some k ∧
      k ∉ check_05f6355fd45e_62.named := other_level_iff check_05f6355fd45e_62 e
example : tests check_05f6355fd45e_62 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文节选
第十六条（节选）　乡（镇）人民政府可以根据基本农田保护责任书，对未履行基本农田保护义务的，限期纠正。
层级权限核对
-/
def check_9db4b5cfef9b_16 : Rule :=
  ⟨"乡（镇）人民政府", [.township, .town], none, false, .power, "根据基本农田保护责任书，对未履行基本农田保护义务的，限期纠正"⟩
theorem rule_9db4b5cfef9b_16 (e : Evidence) :
    review check_9db4b5cfef9b_16 e = .differentLevel ↔
    (e check_9db4b5cfef9b_16).area = .yes ∧ ∃ k, (e check_9db4b5cfef9b_16).category = some k ∧
      k ∉ check_9db4b5cfef9b_16.named := other_level_iff check_9db4b5cfef9b_16 e
example : tests check_9db4b5cfef9b_16 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第四条（节选）　省人民政府应当对民族自治地方促进外来投资的工作给予重点支持。
层级履行核对
-/
def check_29ddc9b31494_4 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "对民族自治地方促进外来投资的工作给予重点支持"⟩
theorem rule_29ddc9b31494_4 (e : Evidence) :
    review check_29ddc9b31494_4 e = .differentLevel ↔
    (e check_29ddc9b31494_4).area = .yes ∧ ∃ k, (e check_29ddc9b31494_4).category = some k ∧
      k ∉ check_29ddc9b31494_4.named := other_level_iff check_29ddc9b31494_4 e
example : tests check_29ddc9b31494_4 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第四条（节选）　县级以上人民政府负责本行政区域内学校安全工作，将学校安全工作纳入国民经济和社会发展规划，所需经费按照规定列入本级政府预算，建立健全学校安全风险防控体系，统筹解决学校安全工作中的重大问题，保障学校安全。
层级职责核对
-/
def check_97b28c9ae061_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内学校安全工作，将学校安全工作纳入国民经济和社会发展规划，所需经费按照规定列入本级政府预算，建立健全学校安全风险防控体系，统筹解决学校安全工作中的重大问题，保障学校安全"⟩
theorem rule_97b28c9ae061_4 (e : Evidence) :
    review check_97b28c9ae061_4 e = .differentLevel ↔
    (e check_97b28c9ae061_4).area = .yes ∧ ∃ k, (e check_97b28c9ae061_4).category = some k ∧
      k ∉ check_97b28c9ae061_4.named := other_level_iff check_97b28c9ae061_4 e
example : tests check_97b28c9ae061_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第六条（节选）　县级人民政府农业技术推广行政部门负责乡（镇）农业技术推广机构的编制使用、人员任免调动和业务指导。
层级职责核对
-/
def check_793b1d32662b_6 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], (some "农业技术推广行政部门"), false, .assignment, "乡（镇）农业技术推广机构的编制使用、人员任免调动和业务指导"⟩
theorem rule_793b1d32662b_6 (e : Evidence) :
    review check_793b1d32662b_6 e = .differentLevel ↔
    (e check_793b1d32662b_6).area = .yes ∧ ∃ k, (e check_793b1d32662b_6).category = some k ∧
      k ∉ check_793b1d32662b_6.named := other_level_iff check_793b1d32662b_6 e
example : tests check_793b1d32662b_6 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第十一条（节选）　县级以上人民政府应当划定本行政区域内禁垦坡地及禁止挖砂、采石、取土的范围，并予公告。
层级履行核对
-/
def check_0ce113956418_11 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "划定本行政区域内禁垦坡地及禁止挖砂、采石、取土的范围，并予公告"⟩
theorem rule_0ce113956418_11 (e : Evidence) :
    review check_0ce113956418_11 e = .differentLevel ↔
    (e check_0ce113956418_11).area = .yes ∧ ∃ k, (e check_0ce113956418_11).category = some k ∧
      k ∉ check_0ce113956418_11.named := other_level_iff check_0ce113956418_11 e
example : tests check_0ce113956418_11 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第八条（节选）　省人民政府应当办好示范性省级民族中学、民族中等专业学校和民族高等学校；
层级履行核对
-/
def check_e0f5dbee46f3_8 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "办好示范性省级民族中学、民族中等专业学校和民族高等学校"⟩
theorem rule_e0f5dbee46f3_8 (e : Evidence) :
    review check_e0f5dbee46f3_8 e = .differentLevel ↔
    (e check_e0f5dbee46f3_8).area = .yes ∧ ∃ k, (e check_e0f5dbee46f3_8).category = some k ∧
      k ∉ check_e0f5dbee46f3_8.named := other_level_iff check_e0f5dbee46f3_8 e
example : tests check_e0f5dbee46f3_8 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第十三条（节选）　县级以上人民政府应当对在当地边远贫困地区从事民族教育工作的教师给予生活补助；
层级履行核对
-/
def check_e0f5dbee46f3_13 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "对在当地边远贫困地区从事民族教育工作的教师给予生活补助"⟩
theorem rule_e0f5dbee46f3_13 (e : Evidence) :
    review check_e0f5dbee46f3_13 e = .differentLevel ↔
    (e check_e0f5dbee46f3_13).area = .yes ∧ ∃ k, (e check_e0f5dbee46f3_13).category = some k ∧
      k ∉ check_e0f5dbee46f3_13.named := other_level_iff check_e0f5dbee46f3_13 e
example : tests check_e0f5dbee46f3_13 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第十九条（节选）　县级以上人民政府应当逐步提高寄宿制民族学校贫困学生的生活补助标准；
层级履行核对
-/
def check_e0f5dbee46f3_19 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "逐步提高寄宿制民族学校贫困学生的生活补助标准"⟩
theorem rule_e0f5dbee46f3_19 (e : Evidence) :
    review check_e0f5dbee46f3_19 e = .differentLevel ↔
    (e check_e0f5dbee46f3_19).area = .yes ∧ ∃ k, (e check_e0f5dbee46f3_19).category = some k ∧
      k ∉ check_e0f5dbee46f3_19.named := other_level_iff check_e0f5dbee46f3_19 e
example : tests check_e0f5dbee46f3_19 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第二十二条（节选）　县级以上人民政府应当保障民族地区教师培训经费占学校年度公用经费总额的比例逐年增加；
层级履行核对
-/
def check_e0f5dbee46f3_22 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "保障民族地区教师培训经费占学校年度公用经费总额的比例逐年增加"⟩
theorem rule_e0f5dbee46f3_22 (e : Evidence) :
    review check_e0f5dbee46f3_22 e = .differentLevel ↔
    (e check_e0f5dbee46f3_22).area = .yes ∧ ∃ k, (e check_e0f5dbee46f3_22).category = some k ∧
      k ∉ check_e0f5dbee46f3_22.named := other_level_iff check_e0f5dbee46f3_22 e
example : tests check_e0f5dbee46f3_22 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第二十六条（节选）　县级以上人民政府及其有关部门应当为慈善活动在交通、运输、仓储、场地等方面提供便利措施；
层级履行核对
-/
def check_df51939f6279_26 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "为慈善活动在交通、运输、仓储、场地等方面提供便利措施"⟩
theorem rule_df51939f6279_26 (e : Evidence) :
    review check_df51939f6279_26 e = .differentLevel ↔
    (e check_df51939f6279_26).area = .yes ∧ ∃ k, (e check_df51939f6279_26).category = some k ∧
      k ∉ check_df51939f6279_26.named := other_level_iff check_df51939f6279_26 e
example : tests check_df51939f6279_26 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第二十条（节选）　县级以上人民政府旅游行政主管部门负责组织本行政区域内的旅游资源普查、评价，建立旅游资源数据库，协调旅游资源保护和开发建设。
层级职责核对
-/
def check_2b4b74dd4243_20 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "旅游行政主管部门"), false, .assignment, "组织本行政区域内的旅游资源普查、评价，建立旅游资源数据库，协调旅游资源保护和开发建设"⟩
theorem rule_2b4b74dd4243_20 (e : Evidence) :
    review check_2b4b74dd4243_20 e = .differentLevel ↔
    (e check_2b4b74dd4243_20).area = .yes ∧ ∃ k, (e check_2b4b74dd4243_20).category = some k ∧
      k ∉ check_2b4b74dd4243_20.named := other_level_iff check_2b4b74dd4243_20 e
example : tests check_2b4b74dd4243_20 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第九条（节选）　县级人民政府负责无线电管理工作的机构，负责实施无线电电磁环境保护规划，开展监督检查工作。
层级职责核对
-/
def check_7de1530649c5_9 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], none, false, .assignment, "无线电管理工作的机构，负责实施无线电电磁环境保护规划，开展监督检查工作"⟩
theorem rule_7de1530649c5_9 (e : Evidence) :
    review check_7de1530649c5_9 e = .differentLevel ↔
    (e check_7de1530649c5_9).area = .yes ∧ ∃ k, (e check_7de1530649c5_9).category = some k ∧
      k ∉ check_7de1530649c5_9.named := other_level_iff check_7de1530649c5_9 e
example : tests check_7de1530649c5_9 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第二十二条（节选）　市、区人民政府应当在城市规划区建立森林生态效益补偿机制，激励林权所有者加强对森林的养护和管理。
层级履行核对
-/
def check_9374027db797_22 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "在城市规划区建立森林生态效益补偿机制，激励林权所有者加强对森林的养护和管理"⟩
theorem rule_9374027db797_22 (e : Evidence) :
    review check_9374027db797_22 e = .differentLevel ↔
    (e check_9374027db797_22).area = .yes ∧ ∃ k, (e check_9374027db797_22).category = some k ∧
      k ∉ check_9374027db797_22.named := other_level_iff check_9374027db797_22 e
example : tests check_9374027db797_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第五条（节选）　县级以上人民政府林业草原主管部门负责本行政区域内湿地资源的监督管理，负责湿地保护规划拟定、湿地开发利用的监督管理、湿地生态保护修复等工作。
层级职责核对
-/
def check_bef07a7c59a9_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "林业草原主管部门"), false, .assignment, "本行政区域内湿地资源的监督管理，负责湿地保护规划拟定、湿地开发利用的监督管理、湿地生态保护修复等工作"⟩
theorem rule_bef07a7c59a9_5 (e : Evidence) :
    review check_bef07a7c59a9_5 e = .differentLevel ↔
    (e check_bef07a7c59a9_5).area = .yes ∧ ∃ k, (e check_bef07a7c59a9_5).category = some k ∧
      k ∉ check_bef07a7c59a9_5.named := other_level_iff check_bef07a7c59a9_5 e
example : tests check_bef07a7c59a9_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第十七条（节选）　省人民政府林业草原主管部门应当建立湿地保护专家库，专家库由生态、水文、地质、动物、植物、气象、规划等方面的专家组成。
层级履行核对
-/
def check_bef07a7c59a9_17 : Rule :=
  ⟨"省人民政府", [.province], (some "林业草原主管部门"), false, .duty, "建立湿地保护专家库，专家库由生态、水文、地质、动物、植物、气象、规划等方面的专家组成"⟩
theorem rule_bef07a7c59a9_17 (e : Evidence) :
    review check_bef07a7c59a9_17 e = .differentLevel ↔
    (e check_bef07a7c59a9_17).area = .yes ∧ ∃ k, (e check_bef07a7c59a9_17).category = some k ∧
      k ∉ check_bef07a7c59a9_17.named := other_level_iff check_bef07a7c59a9_17 e
example : tests check_bef07a7c59a9_17 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第十条（节选）　省人民政府应当制定保护目标，负责对昆明市人民政府、曲靖市人民政府、昭通市人民政府进行考核。
层级履行核对
-/
def check_2acda9c27ecf_10 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "制定保护目标，负责对昆明市人民政府、曲靖市人民政府、昭通市人民政府进行考核"⟩
theorem rule_2acda9c27ecf_10 (e : Evidence) :
    review check_2acda9c27ecf_10 e = .differentLevel ↔
    (e check_2acda9c27ecf_10).area = .yes ∧ ∃ k, (e check_2acda9c27ecf_10).category = some k ∧
      k ∉ check_2acda9c27ecf_10.named := other_level_iff check_2acda9c27ecf_10 e
example : tests check_2acda9c27ecf_10 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第二十二条（节选）　县级以上人民政府应当合理规划工业布局，淘汰严重污染水环境的落后工艺和设备，禁止新建、改建、扩建不符合国家产业政策或者严重污染水环境的建设项目。
层级履行核对
-/
def check_2acda9c27ecf_22 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "合理规划工业布局，淘汰严重污染水环境的落后工艺和设备，禁止新建、改建、扩建不符合国家产业政策或者严重污染水环境的建设项目"⟩
theorem rule_2acda9c27ecf_22 (e : Evidence) :
    review check_2acda9c27ecf_22 e = .differentLevel ↔
    (e check_2acda9c27ecf_22).area = .yes ∧ ∃ k, (e check_2acda9c27ecf_22).category = some k ∧
      k ∉ check_2acda9c27ecf_22.named := other_level_iff check_2acda9c27ecf_22 e
example : tests check_2acda9c27ecf_22 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第四十一条（节选）　市、区人民政府应当为社会公众提供文化、体育娱乐场所及设施。
层级履行核对
-/
def check_b9e686adc1df_41 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "为社会公众提供文化、体育娱乐场所及设施"⟩
theorem rule_b9e686adc1df_41 (e : Evidence) :
    review check_b9e686adc1df_41 e = .differentLevel ↔
    (e check_b9e686adc1df_41).area = .yes ∧ ∃ k, (e check_b9e686adc1df_41).category = some k ∧
      k ∉ check_b9e686adc1df_41.named := other_level_iff check_b9e686adc1df_41 e
example : tests check_b9e686adc1df_41 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第七条（节选）　县级以上人民政府科学技术行政部门负责制定本行政区域内的科普工作总体规划和年度计划，并负责统筹协调和监督检查，推动科普工作的发展。
层级职责核对
-/
def check_38bcbcf0f3e8_7 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "科学技术行政部门"), false, .assignment, "制定本行政区域内的科普工作总体规划和年度计划，并负责统筹协调和监督检查，推动科普工作的发展"⟩
theorem rule_38bcbcf0f3e8_7 (e : Evidence) :
    review check_38bcbcf0f3e8_7 e = .differentLevel ↔
    (e check_38bcbcf0f3e8_7).area = .yes ∧ ∃ k, (e check_38bcbcf0f3e8_7).category = some k ∧
      k ∉ check_38bcbcf0f3e8_7.named := other_level_iff check_38bcbcf0f3e8_7 e
example : tests check_38bcbcf0f3e8_7 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第十七条（节选）　县级以上人民政府应当将节水资金列入年度财政预算；
层级履行核对
-/
def check_61bb90e5f8bb_17 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "将节水资金列入年度财政预算"⟩
theorem rule_61bb90e5f8bb_17 (e : Evidence) :
    review check_61bb90e5f8bb_17 e = .differentLevel ↔
    (e check_61bb90e5f8bb_17).area = .yes ∧ ∃ k, (e check_61bb90e5f8bb_17).category = some k ∧
      k ∉ check_61bb90e5f8bb_17.named := other_level_iff check_61bb90e5f8bb_17 e
example : tests check_61bb90e5f8bb_17 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文节选
第四条（节选）　乡（镇）人民政府应当确定专人负责行政执法监督工作。
层级履行核对
-/
def check_c082dad216e7_4 : Rule :=
  ⟨"乡（镇）人民政府", [.township, .town], none, false, .duty, "确定专人负责行政执法监督工作"⟩
theorem rule_c082dad216e7_4 (e : Evidence) :
    review check_c082dad216e7_4 e = .differentLevel ↔
    (e check_c082dad216e7_4).area = .yes ∧ ∃ k, (e check_c082dad216e7_4).category = some k ∧
      k ∉ check_c082dad216e7_4.named := other_level_iff check_c082dad216e7_4 e
example : tests check_c082dad216e7_4 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第三十八条（节选）　县级以上人民政府文化行政主管部门应当支持和指导公民、法人和其他组织开展非物质文化遗产项目名录及其代表性传承人的申报；
层级履行核对
-/
def check_f5ea3bef7e3b_38 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "文化行政主管部门"), false, .duty, "支持和指导公民、法人和其他组织开展非物质文化遗产项目名录及其代表性传承人的申报"⟩
theorem rule_f5ea3bef7e3b_38 (e : Evidence) :
    review check_f5ea3bef7e3b_38 e = .differentLevel ↔
    (e check_f5ea3bef7e3b_38).area = .yes ∧ ∃ k, (e check_f5ea3bef7e3b_38).category = some k ∧
      k ∉ check_f5ea3bef7e3b_38.named := other_level_iff check_f5ea3bef7e3b_38 e
example : tests check_f5ea3bef7e3b_38 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
