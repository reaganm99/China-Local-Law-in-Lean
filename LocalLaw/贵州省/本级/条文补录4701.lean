import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第四条（节选）　县级以上人民政府专利管理部门负责本行政区域内的专利工作，其他有关部门在各自职责范围内，做好与专利相关的工作。
层级职责核对
-/
def check_51601a62dbff_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "专利管理部门"), false, .assignment, "本行政区域内的专利工作，其他有关部门在各自职责范围内，做好与专利相关的工作"⟩
theorem rule_51601a62dbff_4 (e : Evidence) :
    review check_51601a62dbff_4 e = .differentLevel ↔
    (e check_51601a62dbff_4).area = .yes ∧ ∃ k, (e check_51601a62dbff_4).category = some k ∧
      k ∉ check_51601a62dbff_4.named := other_level_iff check_51601a62dbff_4 e
example : tests check_51601a62dbff_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第四条（节选）　县级人民政府负责实施义务教育的具体管理工作，制定本行政区域义务教育事业发展规划，规划和建设学校，加强教师队伍建设，保障本级人民政府义务教育经费，保证学校正常运转和学校安全。
层级职责核对
-/
def check_a3325c4dc336_4 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], none, false, .assignment, "实施义务教育的具体管理工作，制定本行政区域义务教育事业发展规划，规划和建设学校，加强教师队伍建设，保障本级人民政府义务教育经费，保证学校正常运转和学校安全"⟩
theorem rule_a3325c4dc336_4 (e : Evidence) :
    review check_a3325c4dc336_4 e = .differentLevel ↔
    (e check_a3325c4dc336_4).area = .yes ∧ ∃ k, (e check_a3325c4dc336_4).category = some k ∧
      k ∉ check_a3325c4dc336_4.named := other_level_iff check_a3325c4dc336_4 e
example : tests check_a3325c4dc336_4 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第五十七条（节选）　省人民政府应当制定不低于国家标准的学生人均公用经费标准。
层级履行核对
-/
def check_a3325c4dc336_57 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "制定不低于国家标准的学生人均公用经费标准"⟩
theorem rule_a3325c4dc336_57 (e : Evidence) :
    review check_a3325c4dc336_57 e = .differentLevel ↔
    (e check_a3325c4dc336_57).area = .yes ∧ ∃ k, (e check_a3325c4dc336_57).category = some k ∧
      k ∉ check_a3325c4dc336_57.named := other_level_iff check_a3325c4dc336_57 e
example : tests check_a3325c4dc336_57 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第十条（节选）　省人民政府优化营商环境工作主管部门负责贵人服务品牌建设与维护，丰富品牌内涵，加强线上线下品牌推广，全面提升贵人服务品牌的知名度与美誉度。
层级职责核对
-/
def check_dfdc5c01499e_10 : Rule :=
  ⟨"省人民政府", [.province], (some "优化营商环境工作主管部门"), false, .assignment, "贵人服务品牌建设与维护，丰富品牌内涵，加强线上线下品牌推广，全面提升贵人服务品牌的知名度与美誉度"⟩
theorem rule_dfdc5c01499e_10 (e : Evidence) :
    review check_dfdc5c01499e_10 e = .differentLevel ↔
    (e check_dfdc5c01499e_10).area = .yes ∧ ∃ k, (e check_dfdc5c01499e_10).category = some k ∧
      k ∉ check_dfdc5c01499e_10.named := other_level_iff check_dfdc5c01499e_10 e
example : tests check_dfdc5c01499e_10 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第二十六条（节选）　县级以上人民政府农业行政主管部门应当制定并组织实施农产品质量安全监测计划，对生产中或者市场上销售的农产品进行监督抽查检测。
层级履行核对
-/
def check_3e277fbdb6ae_26 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "农业行政主管部门"), false, .duty, "制定并组织实施农产品质量安全监测计划，对生产中或者市场上销售的农产品进行监督抽查检测"⟩
theorem rule_3e277fbdb6ae_26 (e : Evidence) :
    review check_3e277fbdb6ae_26 e = .differentLevel ↔
    (e check_3e277fbdb6ae_26).area = .yes ∧ ∃ k, (e check_3e277fbdb6ae_26).category = some k ∧
      k ∉ check_3e277fbdb6ae_26.named := other_level_iff check_3e277fbdb6ae_26 e
example : tests check_3e277fbdb6ae_26 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第六条（节选）　县级以上人民政府侨务行政主管部门负责华侨捐赠的监督管理、指导协调工作，其他有关部门依照各自职责做好华侨捐赠工作。
层级职责核对
-/
def check_003ff34e21d9_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "侨务行政主管部门"), false, .assignment, "华侨捐赠的监督管理、指导协调工作，其他有关部门依照各自职责做好华侨捐赠工作"⟩
theorem rule_003ff34e21d9_6 (e : Evidence) :
    review check_003ff34e21d9_6 e = .differentLevel ↔
    (e check_003ff34e21d9_6).area = .yes ∧ ∃ k, (e check_003ff34e21d9_6).category = some k ∧
      k ∉ check_003ff34e21d9_6.named := other_level_iff check_003ff34e21d9_6 e
example : tests check_003ff34e21d9_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第七条（节选）　县级以上人民政府负责妇女儿童工作的机构（妇女儿童工作委员会）负责组织、协调、指导、督促有关部门和单位做好反家庭暴力工作。
层级职责核对
-/
def check_3bca8d2c5830_7 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "妇女儿童工作的机构（妇女儿童工作委员会）负责组织、协调、指导、督促有关部门和单位做好反家庭暴力工作"⟩
theorem rule_3bca8d2c5830_7 (e : Evidence) :
    review check_3bca8d2c5830_7 e = .differentLevel ↔
    (e check_3bca8d2c5830_7).area = .yes ∧ ∃ k, (e check_3bca8d2c5830_7).category = some k ∧
      k ∉ check_3bca8d2c5830_7.named := other_level_iff check_3bca8d2c5830_7 e
example : tests check_3bca8d2c5830_7 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《贵州省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546
原文节选
第十三条（节选）　省人民政府语言文字工作部门负责组织实施本省普通话水平和汉字应用水平测试工作，核发普通话水平等级证书和汉字应用水平等级证书。
层级职责核对
-/
def check_16e2b46b2076_13 : Rule :=
  ⟨"省人民政府", [.province], (some "语言文字工作部门"), false, .assignment, "组织实施本省普通话水平和汉字应用水平测试工作，核发普通话水平等级证书和汉字应用水平等级证书"⟩
theorem rule_16e2b46b2076_13 (e : Evidence) :
    review check_16e2b46b2076_13 e = .differentLevel ↔
    (e check_16e2b46b2076_13).area = .yes ∧ ∃ k, (e check_16e2b46b2076_13).category = some k ∧
      k ∉ check_16e2b46b2076_13.named := other_level_iff check_16e2b46b2076_13 e
example : tests check_16e2b46b2076_13 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第九条（节选）　县级以上人民政府可以在宜林荒山荒地及生态脆弱地区设立国有林场或者扩大国有林场范围，开展森林资源培育、保护工作，促进生态修复，改善生态环境。
层级权限核对
-/
def check_d2f6205bd09d_9 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "在宜林荒山荒地及生态脆弱地区设立国有林场或者扩大国有林场范围，开展森林资源培育、保护工作，促进生态修复，改善生态环境"⟩
theorem rule_d2f6205bd09d_9 (e : Evidence) :
    review check_d2f6205bd09d_9 e = .differentLevel ↔
    (e check_d2f6205bd09d_9).area = .yes ∧ ∃ k, (e check_d2f6205bd09d_9).category = some k ∧
      k ∉ check_d2f6205bd09d_9.named := other_level_iff check_d2f6205bd09d_9 e
example : tests check_d2f6205bd09d_9 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第六条（节选）　省人民政府负责扶贫工作目标确定、项目下达、资金投放，组织动员、检查指导；
层级职责核对
-/
def check_fbfe4831ebdb_6 : Rule :=
  ⟨"省人民政府", [.province], none, false, .assignment, "扶贫工作目标确定、项目下达、资金投放，组织动员、检查指导"⟩
theorem rule_fbfe4831ebdb_6 (e : Evidence) :
    review check_fbfe4831ebdb_6 e = .differentLevel ↔
    (e check_fbfe4831ebdb_6).area = .yes ∧ ∃ k, (e check_fbfe4831ebdb_6).category = some k ∧
      k ∉ check_fbfe4831ebdb_6.named := other_level_iff check_fbfe4831ebdb_6 e
example : tests check_fbfe4831ebdb_6 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第二十五条（节选）　县级以上人民政府及其有关部门应当围绕脱贫目标，按照搬得出、稳得住、能致富的要求，根据群众自愿、因地制宜、量力而行、保障基本、规划引领的原则，鼓励和引导居住在深山、石山、高寒、石漠化、地方病多发地区等生存环境差、不具备基本发展条件，以及生态环境脆弱、限制或者禁止开发地区的贫困户易地扶贫搬迁，改善生产生活条件，实现稳定脱贫。
层级履行核对
-/
def check_fbfe4831ebdb_25 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "围绕脱贫目标，按照搬得出、稳得住、能致富的要求，根据群众自愿、因地制宜、量力而行、保障基本、规划引领的原则，鼓励和引导居住在深山、石山、高寒、石漠化、地方病多发地区等生存环境差、不具备基本发展条件，以及生态环境脆弱、限制或者禁止开发地区的贫困户易地扶贫搬迁，改善生产生活条件，实现稳定脱贫"⟩
theorem rule_fbfe4831ebdb_25 (e : Evidence) :
    review check_fbfe4831ebdb_25 e = .differentLevel ↔
    (e check_fbfe4831ebdb_25).area = .yes ∧ ∃ k, (e check_fbfe4831ebdb_25).category = some k ∧
      k ∉ check_fbfe4831ebdb_25.named := other_level_iff check_fbfe4831ebdb_25 e
example : tests check_fbfe4831ebdb_25 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第六条（节选）　县级以上人民政府负责本行政区域内大数据发展应用工作，将大数据发展应用纳入本行政区域国民经济和社会发展规划，建立完善促进大数据发展应用协同推进机制，协调解决工作中的重大问题。
层级职责核对
-/
def check_825fbb2010b8_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内大数据发展应用工作，将大数据发展应用纳入本行政区域国民经济和社会发展规划，建立完善促进大数据发展应用协同推进机制，协调解决工作中的重大问题"⟩
theorem rule_825fbb2010b8_6 (e : Evidence) :
    review check_825fbb2010b8_6 e = .differentLevel ↔
    (e check_825fbb2010b8_6).area = .yes ∧ ∃ k, (e check_825fbb2010b8_6).category = some k ∧
      k ∉ check_825fbb2010b8_6.named := other_level_iff check_825fbb2010b8_6 e
example : tests check_825fbb2010b8_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第十五条（节选）　县级以上人民政府有关行政主管部门应当会同生态环境主管部门，根据当地人民政府制定的大气环境质量限期达标规划，明确达标规划期内禁止布局建设大气污染物排放主要行业的具体要求。
层级履行核对
-/
def check_af8aece8f9ad_15 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关行政主管部门"), false, .duty, "会同生态环境主管部门，根据当地人民政府制定的大气环境质量限期达标规划，明确达标规划期内禁止布局建设大气污染物排放主要行业的具体要求"⟩
theorem rule_af8aece8f9ad_15 (e : Evidence) :
    review check_af8aece8f9ad_15 e = .differentLevel ↔
    (e check_af8aece8f9ad_15).area = .yes ∧ ∃ k, (e check_af8aece8f9ad_15).category = some k ∧
      k ∉ check_af8aece8f9ad_15.named := other_level_iff check_af8aece8f9ad_15 e
example : tests check_af8aece8f9ad_15 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第二十五条（节选）　县级以上人民政府生态环境主管部门可以根据需要聘请监督员，发现、劝阻大气环境保护违法行为。
层级权限核对
-/
def check_af8aece8f9ad_25 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "生态环境主管部门"), false, .power, "根据需要聘请监督员，发现、劝阻大气环境保护违法行为"⟩
theorem rule_af8aece8f9ad_25 (e : Evidence) :
    review check_af8aece8f9ad_25 e = .differentLevel ↔
    (e check_af8aece8f9ad_25).area = .yes ∧ ∃ k, (e check_af8aece8f9ad_25).category = some k ∧
      k ∉ check_af8aece8f9ad_25.named := other_level_iff check_af8aece8f9ad_25 e
example : tests check_af8aece8f9ad_25 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第二十五条（节选）　省人民政府宗教事务部门应当自收到材料之日起20日内，作出批准或者不予批准的决定。
层级履行核对
-/
def check_5ca8e990f689_25 : Rule :=
  ⟨"省人民政府", [.province], (some "宗教事务部门"), false, .duty, "自收到材料之日起20日内，作出批准或者不予批准的决定"⟩
theorem rule_5ca8e990f689_25 (e : Evidence) :
    review check_5ca8e990f689_25 e = .differentLevel ↔
    (e check_5ca8e990f689_25).area = .yes ∧ ∃ k, (e check_5ca8e990f689_25).category = some k ∧
      k ∉ check_5ca8e990f689_25.named := other_level_iff check_5ca8e990f689_25 e
example : tests check_5ca8e990f689_25 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第十八条（节选）　省人民政府无线电主管部门负责指导射电望远镜无线电监测、干扰查处等工作，协调涉及跨省区域的无线电管理保障相关工作。
层级职责核对
-/
def check_930d5c4b7697_18 : Rule :=
  ⟨"省人民政府", [.province], (some "无线电主管部门"), false, .assignment, "指导射电望远镜无线电监测、干扰查处等工作，协调涉及跨省区域的无线电管理保障相关工作"⟩
theorem rule_930d5c4b7697_18 (e : Evidence) :
    review check_930d5c4b7697_18 e = .differentLevel ↔
    (e check_930d5c4b7697_18).area = .yes ∧ ∃ k, (e check_930d5c4b7697_18).category = some k ∧
      k ∉ check_930d5c4b7697_18.named := other_level_iff check_930d5c4b7697_18 e
example : tests check_930d5c4b7697_18 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第十一条（节选）　乡镇人民政府应当贯彻执行有关法律、法规、规章和国家有关方针政策，建立健全档案工作制度规范；
层级履行核对
-/
def check_97a7792f7b11_11 : Rule :=
  ⟨"乡镇人民政府", [.township, .town], none, false, .duty, "贯彻执行有关法律、法规、规章和国家有关方针政策，建立健全档案工作制度规范"⟩
theorem rule_97a7792f7b11_11 (e : Evidence) :
    review check_97a7792f7b11_11 e = .differentLevel ↔
    (e check_97a7792f7b11_11).area = .yes ∧ ∃ k, (e check_97a7792f7b11_11).category = some k ∧
      k ∉ check_97a7792f7b11_11.named := other_level_iff check_97a7792f7b11_11 e
example : tests check_97a7792f7b11_11 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第三十六条（节选）　乡镇人民政府应当将主动公开的政府信息，及时送交县级综合档案馆。
层级履行核对
-/
def check_97a7792f7b11_36 : Rule :=
  ⟨"乡镇人民政府", [.township, .town], none, false, .duty, "将主动公开的政府信息，及时送交县级综合档案馆"⟩
theorem rule_97a7792f7b11_36 (e : Evidence) :
    review check_97a7792f7b11_36 e = .differentLevel ↔
    (e check_97a7792f7b11_36).area = .yes ∧ ∃ k, (e check_97a7792f7b11_36).category = some k ∧
      k ∉ check_97a7792f7b11_36.named := other_level_iff check_97a7792f7b11_36 e
example : tests check_97a7792f7b11_36 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第二十四条（节选）　县级以上人民政府设立的农村土地承包仲裁委员会负责森林、林木、林地争议纠纷的仲裁。
层级职责核对
-/
def check_99079c04de67_24 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "设立的农村土地承包仲裁委员会"), false, .assignment, "森林、林木、林地争议纠纷的仲裁"⟩
theorem rule_99079c04de67_24 (e : Evidence) :
    review check_99079c04de67_24 e = .differentLevel ↔
    (e check_99079c04de67_24).area = .yes ∧ ∃ k, (e check_99079c04de67_24).category = some k ∧
      k ∉ check_99079c04de67_24.named := other_level_iff check_99079c04de67_24 e
example : tests check_99079c04de67_24 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第十九条（节选）　省人民政府林业主管部门应当按照国务院林业主管部门制定的森林火险区划等级标准，以县为单位划定本行政区域的森林火险区划等级；
层级履行核对
-/
def check_ac5a545a3520_19 : Rule :=
  ⟨"省人民政府", [.province], (some "林业主管部门"), false, .duty, "按照国务院林业主管部门制定的森林火险区划等级标准，以县为单位划定本行政区域的森林火险区划等级"⟩
theorem rule_ac5a545a3520_19 (e : Evidence) :
    review check_ac5a545a3520_19 e = .differentLevel ↔
    (e check_ac5a545a3520_19).area = .yes ∧ ∃ k, (e check_ac5a545a3520_19).category = some k ∧
      k ∉ check_ac5a545a3520_19.named := other_level_iff check_ac5a545a3520_19 e
example : tests check_ac5a545a3520_19 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责实施本行政区域内水资源的统一监督管理，指导水资源保护工作。
层级职责核对
-/
def check_1f2bc661ef49_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "水行政主管部门"), false, .assignment, "实施本行政区域内水资源的统一监督管理，指导水资源保护工作"⟩
theorem rule_1f2bc661ef49_5 (e : Evidence) :
    review check_1f2bc661ef49_5 e = .differentLevel ↔
    (e check_1f2bc661ef49_5).area = .yes ∧ ∃ k, (e check_1f2bc661ef49_5).category = some k ∧
      k ∉ check_1f2bc661ef49_5.named := other_level_iff check_1f2bc661ef49_5 e
example : tests check_1f2bc661ef49_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第二十二条（节选）　县级人民政府应当在村（居）民委员会建立村（居）法律顾问制度，聘请律师或者法律服务工作者担任法律顾问。
层级履行核对
-/
def check_5b26eb0e5cc7_22 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], none, false, .duty, "在村（居）民委员会建立村（居）法律顾问制度，聘请律师或者法律服务工作者担任法律顾问"⟩
theorem rule_5b26eb0e5cc7_22 (e : Evidence) :
    review check_5b26eb0e5cc7_22 e = .differentLevel ↔
    (e check_5b26eb0e5cc7_22).area = .yes ∧ ∃ k, (e check_5b26eb0e5cc7_22).category = some k ∧
      k ∉ check_5b26eb0e5cc7_22.named := other_level_iff check_5b26eb0e5cc7_22 e
example : tests check_5b26eb0e5cc7_22 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第七条（节选）　省人民政府应当每5年表彰奖励一次。
层级履行核对
-/
def check_99ecb89ee271_7 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "每5年表彰奖励一次"⟩
theorem rule_99ecb89ee271_7 (e : Evidence) :
    review check_99ecb89ee271_7 e = .differentLevel ↔
    (e check_99ecb89ee271_7).area = .yes ∧ ∃ k, (e check_99ecb89ee271_7).category = some k ∧
      k ∉ check_99ecb89ee271_7.named := other_level_iff check_99ecb89ee271_7 e
example : tests check_99ecb89ee271_7 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第三十条（节选）　省人民政府农业农村主管部门负责组织对畜禽屠宰行政执法、监督及兽医卫生检验人员的培训、考核等工作，按照国家规定的编码规则、格式和制作要求，对全省范围内的畜禽定点屠宰证书、检验合格验讫印章、标志牌进行统一编码。
层级职责核对
-/
def check_a05095de9da9_30 : Rule :=
  ⟨"省人民政府", [.province], (some "农业农村主管部门"), false, .assignment, "组织对畜禽屠宰行政执法、监督及兽医卫生检验人员的培训、考核等工作，按照国家规定的编码规则、格式和制作要求，对全省范围内的畜禽定点屠宰证书、检验合格验讫印章、标志牌进行统一编码"⟩
theorem rule_a05095de9da9_30 (e : Evidence) :
    review check_a05095de9da9_30 e = .differentLevel ↔
    (e check_a05095de9da9_30).area = .yes ∧ ∃ k, (e check_a05095de9da9_30).category = some k ∧
      k ∉ check_a05095de9da9_30.named := other_level_iff check_a05095de9da9_30 e
example : tests check_a05095de9da9_30 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第五条（节选）　县级以上人民政府财政部门负责预算安排的科技资金拨款，监督资金的分配和使用。
层级职责核对
-/
def check_4f9d5559754f_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "财政部门"), false, .assignment, "预算安排的科技资金拨款，监督资金的分配和使用"⟩
theorem rule_4f9d5559754f_5 (e : Evidence) :
    review check_4f9d5559754f_5 e = .differentLevel ↔
    (e check_4f9d5559754f_5).area = .yes ∧ ∃ k, (e check_4f9d5559754f_5).category = some k ∧
      k ∉ check_4f9d5559754f_5.named := other_level_iff check_4f9d5559754f_5 e
example : tests check_4f9d5559754f_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第六条（节选）　县级以上人民政府负责本行政区域内红色资源保护传承利用工作，将红色资源保护传承利用纳入国民经济和社会发展规划，建立与红色资源保护传承利用需求相适应的经费保障机制。
层级职责核对
-/
def check_de3c6091d0b1_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内红色资源保护传承利用工作，将红色资源保护传承利用纳入国民经济和社会发展规划，建立与红色资源保护传承利用需求相适应的经费保障机制"⟩
theorem rule_de3c6091d0b1_6 (e : Evidence) :
    review check_de3c6091d0b1_6 e = .differentLevel ↔
    (e check_de3c6091d0b1_6).area = .yes ∧ ∃ k, (e check_de3c6091d0b1_6).category = some k ∧
      k ∉ check_de3c6091d0b1_6.named := other_level_iff check_de3c6091d0b1_6 e
example : tests check_de3c6091d0b1_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第四条（节选）　县级以上人民政府绿化委员会负责组织协调本行政区域内的城乡绿化工作，并对实施情况进行督促和检查。
层级职责核对
-/
def check_e9f8a6ff89a5_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "绿化委员会"), false, .assignment, "组织协调本行政区域内的城乡绿化工作，并对实施情况进行督促和检查"⟩
theorem rule_e9f8a6ff89a5_4 (e : Evidence) :
    review check_e9f8a6ff89a5_4 e = .differentLevel ↔
    (e check_e9f8a6ff89a5_4).area = .yes ∧ ∃ k, (e check_e9f8a6ff89a5_4).category = some k ∧
      k ∉ check_e9f8a6ff89a5_4.named := other_level_iff check_e9f8a6ff89a5_4 e
example : tests check_e9f8a6ff89a5_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第十三条（节选）　省人民政府应当推动职业教育和普通教育相互融通，中等职业学校与普通高中、高等职业学校与应用型普通本科高等学校相关课程互选、资源互通、学习成果互认；
层级履行核对
-/
def check_9955a6bf07c3_13 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "推动职业教育和普通教育相互融通，中等职业学校与普通高中、高等职业学校与应用型普通本科高等学校相关课程互选、资源互通、学习成果互认"⟩
theorem rule_9955a6bf07c3_13 (e : Evidence) :
    review check_9955a6bf07c3_13 e = .differentLevel ↔
    (e check_9955a6bf07c3_13).area = .yes ∧ ∃ k, (e check_9955a6bf07c3_13).category = some k ∧
      k ∉ check_9955a6bf07c3_13.named := other_level_iff check_9955a6bf07c3_13 e
example : tests check_9955a6bf07c3_13 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第六条（节选）　县级以上人民政府防灾减灾救灾委员会负责本行政区域内自然灾害防治的统筹指导和综合协调，督促各有关部门和单位做好自然灾害防治工作。
层级职责核对
-/
def check_46c6e8b741f1_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "防灾减灾救灾委员会"), false, .assignment, "本行政区域内自然灾害防治的统筹指导和综合协调，督促各有关部门和单位做好自然灾害防治工作"⟩
theorem rule_46c6e8b741f1_6 (e : Evidence) :
    review check_46c6e8b741f1_6 e = .differentLevel ↔
    (e check_46c6e8b741f1_6).area = .yes ∧ ∃ k, (e check_46c6e8b741f1_6).category = some k ∧
      k ∉ check_46c6e8b741f1_6.named := other_level_iff check_46c6e8b741f1_6 e
example : tests check_46c6e8b741f1_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第三十七条（节选）　省人民政府应急部门应当建立与国家应急管理信息系统相衔接、全省统一的自然灾害信息系统，推进大数据、云计算等技术在自然灾害防治中的监测、预报、预警运用，提高多灾种和灾害链综合监测、风险早期识别、预报预警、灾情速报和评估研判能力，实现各级防灾减灾救灾委员会和专项指挥机构，以及有关部门之间自然灾害防治信息数据的互联互通、共享共用。
层级履行核对
-/
def check_46c6e8b741f1_37 : Rule :=
  ⟨"省人民政府", [.province], (some "应急部门"), false, .duty, "建立与国家应急管理信息系统相衔接、全省统一的自然灾害信息系统，推进大数据、云计算等技术在自然灾害防治中的监测、预报、预警运用，提高多灾种和灾害链综合监测、风险早期识别、预报预警、灾情速报和评估研判能力，实现各级防灾减灾救灾委员会和专项指挥机构，以及有关部门之间自然灾害防治信息数据的互联互通、共享共用"⟩
theorem rule_46c6e8b741f1_37 (e : Evidence) :
    review check_46c6e8b741f1_37 e = .differentLevel ↔
    (e check_46c6e8b741f1_37).area = .yes ∧ ∃ k, (e check_46c6e8b741f1_37).category = some k ∧
      k ∉ check_46c6e8b741f1_37.named := other_level_iff check_46c6e8b741f1_37 e
example : tests check_46c6e8b741f1_37 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第五条（节选）　县级以上人民政府负责见义勇为人员的奖励和保护工作，见义勇为工作经费、奖励经费列入同级财政预算。
层级职责核对
-/
def check_fd11b7e61055_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "见义勇为人员的奖励和保护工作，见义勇为工作经费、奖励经费列入同级财政预算"⟩
theorem rule_fd11b7e61055_5 (e : Evidence) :
    review check_fd11b7e61055_5 e = .differentLevel ↔
    (e check_fd11b7e61055_5).area = .yes ∧ ∃ k, (e check_fd11b7e61055_5).category = some k ∧
      k ∉ check_fd11b7e61055_5.named := other_level_iff check_fd11b7e61055_5 e
example : tests check_fd11b7e61055_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第四十五条（节选）　省人民政府水行政主管部门负责组织赤水河干流和主要支流水量和生态流量监测，水量监测结果由省人民政府水行政主管部门定期向社会公布。
层级职责核对
-/
def check_346715be7abf_45 : Rule :=
  ⟨"省人民政府", [.province], (some "水行政主管部门"), false, .assignment, "组织赤水河干流和主要支流水量和生态流量监测，水量监测结果由省人民政府水行政主管部门定期向社会公布"⟩
theorem rule_346715be7abf_45 (e : Evidence) :
    review check_346715be7abf_45 e = .differentLevel ↔
    (e check_346715be7abf_45).area = .yes ∧ ∃ k, (e check_346715be7abf_45).category = some k ∧
      k ∉ check_346715be7abf_45.named := other_level_iff check_346715be7abf_45 e
example : tests check_346715be7abf_45 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第九条（节选）　县级以上人民政府负责组织对非物质文化遗产进行普查、调查，文化主管部门具体实施，并对非物质文化遗产予以认定、记录，建立档案和数据库。
层级职责核对
-/
def check_7fb59c48724e_9 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "组织对非物质文化遗产进行普查、调查，文化主管部门具体实施，并对非物质文化遗产予以认定、记录，建立档案和数据库"⟩
theorem rule_7fb59c48724e_9 (e : Evidence) :
    review check_7fb59c48724e_9 e = .differentLevel ↔
    (e check_7fb59c48724e_9).area = .yes ∧ ∃ k, (e check_7fb59c48724e_9).category = some k ∧
      k ∉ check_7fb59c48724e_9.named := other_level_iff check_7fb59c48724e_9 e
example : tests check_7fb59c48724e_9 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第三十六条（节选）　县级以上人民政府应当有计划地建立收藏、展示、研究和传承非物质文化遗产的专门场所；
层级履行核对
-/
def check_7fb59c48724e_36 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "有计划地建立收藏、展示、研究和传承非物质文化遗产的专门场所"⟩
theorem rule_7fb59c48724e_36 (e : Evidence) :
    review check_7fb59c48724e_36 e = .differentLevel ↔
    (e check_7fb59c48724e_36).area = .yes ∧ ∃ k, (e check_7fb59c48724e_36).category = some k ∧
      k ∉ check_7fb59c48724e_36.named := other_level_iff check_7fb59c48724e_36 e
example : tests check_7fb59c48724e_36 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第十七条（节选）　省人民政府物资储备部门负责政府食盐储备的协调、监督、管理工作，承担政府食盐储备责任。
层级职责核对
-/
def check_573fc46674df_17 : Rule :=
  ⟨"省人民政府", [.province], (some "物资储备部门"), false, .assignment, "政府食盐储备的协调、监督、管理工作，承担政府食盐储备责任"⟩
theorem rule_573fc46674df_17 (e : Evidence) :
    review check_573fc46674df_17 e = .differentLevel ↔
    (e check_573fc46674df_17).area = .yes ∧ ∃ k, (e check_573fc46674df_17).category = some k ∧
      k ∉ check_573fc46674df_17.named := other_level_iff check_573fc46674df_17 e
example : tests check_573fc46674df_17 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

end LocalLaw.Supplement
