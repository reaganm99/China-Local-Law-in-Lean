import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第十二条（节选）　县级以上人民政府可以根据本地区重点产业、重点行业、重要领域等方面的人才需求，引导或者委托人力资源服务机构引进人才，并根据引进人才的层次、数量按照规定给予奖励。
层级权限核对
-/
def check_60274f72c4ac_12 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "根据本地区重点产业、重点行业、重要领域等方面的人才需求，引导或者委托人力资源服务机构引进人才，并根据引进人才的层次、数量按照规定给予奖励"⟩
theorem rule_60274f72c4ac_12 (e : Evidence) :
    review check_60274f72c4ac_12 e = .differentLevel ↔
    (e check_60274f72c4ac_12).area = .yes ∧ ∃ k, (e check_60274f72c4ac_12).category = some k ∧
      k ∉ check_60274f72c4ac_12.named := other_level_iff check_60274f72c4ac_12 e
example : tests check_60274f72c4ac_12 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第三十六条（节选）　县级以上人民政府市场监管部门应当将未按照规定期限报送年度报告并公示的，或者通过登记住所无法取得联系的农民专业合作社，按照国家有关规定列入经营异常名录，并向社会公示。
层级履行核对
-/
def check_7d6005b5c16f_36 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "市场监管部门"), false, .duty, "将未按照规定期限报送年度报告并公示的，或者通过登记住所无法取得联系的农民专业合作社，按照国家有关规定列入经营异常名录，并向社会公示"⟩
theorem rule_7d6005b5c16f_36 (e : Evidence) :
    review check_7d6005b5c16f_36 e = .differentLevel ↔
    (e check_7d6005b5c16f_36).area = .yes ∧ ∃ k, (e check_7d6005b5c16f_36).category = some k ∧
      k ∉ check_7d6005b5c16f_36.named := other_level_iff check_7d6005b5c16f_36 e
example : tests check_7d6005b5c16f_36 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第二十九条（节选）　市、县级人民政府城镇排水与污水处理主管部门应当组建排水防涝抢险队伍，配备移动泵车、移动发电车、吸污车等排水防涝专用防汛设备与应急抢险物资，每年开展排水防涝综合演练，提升应急处置能力。
层级履行核对
-/
def check_3cca5c803ff5_29 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "城镇排水与污水处理主管部门"), false, .duty, "组建排水防涝抢险队伍，配备移动泵车、移动发电车、吸污车等排水防涝专用防汛设备与应急抢险物资，每年开展排水防涝综合演练，提升应急处置能力"⟩
theorem rule_3cca5c803ff5_29 (e : Evidence) :
    review check_3cca5c803ff5_29 e = .differentLevel ↔
    (e check_3cca5c803ff5_29).area = .yes ∧ ∃ k, (e check_3cca5c803ff5_29).category = some k ∧
      k ∉ check_3cca5c803ff5_29.named := other_level_iff check_3cca5c803ff5_29 e
example : tests check_3cca5c803ff5_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第六条（节选）　县级以上人民政府乡镇企业行政管理部门应当会同有关部门公示国家和我省鼓励、扶持以及限制和禁止发展的产业或产品名录，并备法律、法规、国家产业政策、市场信息及相关的资料于办公场所，为乡镇企业提供服务。
层级履行核对
-/
def check_40d2b33f9872_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "乡镇企业行政管理部门"), false, .duty, "会同有关部门公示国家和我省鼓励、扶持以及限制和禁止发展的产业或产品名录，并备法律、法规、国家产业政策、市场信息及相关的资料于办公场所，为乡镇企业提供服务"⟩
theorem rule_40d2b33f9872_6 (e : Evidence) :
    review check_40d2b33f9872_6 e = .differentLevel ↔
    (e check_40d2b33f9872_6).area = .yes ∧ ∃ k, (e check_40d2b33f9872_6).category = some k ∧
      k ∉ check_40d2b33f9872_6.named := other_level_iff check_40d2b33f9872_6 e
example : tests check_40d2b33f9872_6 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第三十三条（节选）　县级以上人民政府农产品质量安全监督管理部门应当制定并组织实施农产品质量安全监测计划，对生产中或者市场上销售的农产品进行监督抽查。
层级履行核对
-/
def check_b94ffa642ef2_33 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "农产品质量安全监督管理部门"), false, .duty, "制定并组织实施农产品质量安全监测计划，对生产中或者市场上销售的农产品进行监督抽查"⟩
theorem rule_b94ffa642ef2_33 (e : Evidence) :
    review check_b94ffa642ef2_33 e = .differentLevel ↔
    (e check_b94ffa642ef2_33).area = .yes ∧ ∃ k, (e check_b94ffa642ef2_33).category = some k ∧
      k ∉ check_b94ffa642ef2_33.named := other_level_iff check_b94ffa642ef2_33 e
example : tests check_b94ffa642ef2_33 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第三十九条（节选）　省人民政府应当对征收土地的必要性、合理性、是否符合《中华人民共和国土地管理法》第四十五条规定的为了公共利益确需征收土地的情形以及是否符合法定程序进行审查。
层级履行核对
-/
def check_c587b7d92cc5_39 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "对征收土地的必要性、合理性、是否符合《中华人民共和国土地管理法》第四十五条规定的为了公共利益确需征收土地的情形以及是否符合法定程序进行审查"⟩
theorem rule_c587b7d92cc5_39 (e : Evidence) :
    review check_c587b7d92cc5_39 e = .differentLevel ↔
    (e check_c587b7d92cc5_39).area = .yes ∧ ∃ k, (e check_c587b7d92cc5_39).category = some k ∧
      k ∉ check_c587b7d92cc5_39.named := other_level_iff check_c587b7d92cc5_39 e
example : tests check_c587b7d92cc5_39 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第四条（节选）　县级以上人民政府负责妇女儿童工作的机构负责组织、协调、指导、督促本行政区域内的妇女权益保障工作。
层级职责核对
-/
def check_cdbfca7e26ee_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "妇女儿童工作的机构负责组织、协调、指导、督促本行政区域内的妇女权益保障工作"⟩
theorem rule_cdbfca7e26ee_4 (e : Evidence) :
    review check_cdbfca7e26ee_4 e = .differentLevel ↔
    (e check_cdbfca7e26ee_4).area = .yes ∧ ∃ k, (e check_cdbfca7e26ee_4).category = some k ∧
      k ∉ check_cdbfca7e26ee_4.named := other_level_iff check_cdbfca7e26ee_4 e
example : tests check_cdbfca7e26ee_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第七条（节选）　省人民政府负责组织发展改革、自然资源、生态环境、水利、农业农村等有关部门和黄河河务部门以及黄河流域设区的市人民政府，建立健全黄河流域信息共享系统，按照国家有关规定，共享生态环境、自然资源、水土保持、防洪安全以及管理执法等信息。
层级职责核对
-/
def check_4cc19201a494_7 : Rule :=
  ⟨"省人民政府", [.province], none, false, .assignment, "组织发展改革、自然资源、生态环境、水利、农业农村等有关部门和黄河河务部门以及黄河流域设区的市人民政府，建立健全黄河流域信息共享系统，按照国家有关规定，共享生态环境、自然资源、水土保持、防洪安全以及管理执法等信息"⟩
theorem rule_4cc19201a494_7 (e : Evidence) :
    review check_4cc19201a494_7 e = .differentLevel ↔
    (e check_4cc19201a494_7).area = .yes ∧ ∃ k, (e check_4cc19201a494_7).category = some k ∧
      k ∉ check_4cc19201a494_7.named := other_level_iff check_4cc19201a494_7 e
example : tests check_4cc19201a494_7 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第十一条（节选）　省、设区的市人民政府应当优化工程建设项目审批流程，完善工程建设项目审批系统，依托省、市级政务数据共享交换平台实现与相关平台的数据对接和同步共享，持续提升审批效能，加强项目全生命周期数字化管理。
层级履行核对
-/
def check_7e283fb819b8_11 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "优化工程建设项目审批流程，完善工程建设项目审批系统，依托省、市级政务数据共享交换平台实现与相关平台的数据对接和同步共享，持续提升审批效能，加强项目全生命周期数字化管理"⟩
theorem rule_7e283fb819b8_11 (e : Evidence) :
    review check_7e283fb819b8_11 e = .differentLevel ↔
    (e check_7e283fb819b8_11).area = .yes ∧ ∃ k, (e check_7e283fb819b8_11).category = some k ∧
      k ∉ check_7e283fb819b8_11.named := other_level_iff check_7e283fb819b8_11 e
example : tests check_7e283fb819b8_11 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第十六条（节选）　省人民政府统计部门应当搭建线上统计系统，将开发区统计纳入全省统计范围，统计数据与开发区相关管理部门共享。
层级履行核对
-/
def check_1674a4dea68b_16 : Rule :=
  ⟨"省人民政府", [.province], (some "统计部门"), false, .duty, "搭建线上统计系统，将开发区统计纳入全省统计范围，统计数据与开发区相关管理部门共享"⟩
theorem rule_1674a4dea68b_16 (e : Evidence) :
    review check_1674a4dea68b_16 e = .differentLevel ↔
    (e check_1674a4dea68b_16).area = .yes ∧ ∃ k, (e check_1674a4dea68b_16).category = some k ∧
      k ∉ check_1674a4dea68b_16.named := other_level_iff check_1674a4dea68b_16 e
example : tests check_1674a4dea68b_16 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第十五条（节选）　县级以上人民政府应当制定并组织实施有利于旅游业高质量发展的产业政策，促进旅游业与相关产业融合发展，形成完整的产业体系；
层级履行核对
-/
def check_3a12a0ee0679_15 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "制定并组织实施有利于旅游业高质量发展的产业政策，促进旅游业与相关产业融合发展，形成完整的产业体系"⟩
theorem rule_3a12a0ee0679_15 (e : Evidence) :
    review check_3a12a0ee0679_15 e = .differentLevel ↔
    (e check_3a12a0ee0679_15).area = .yes ∧ ∃ k, (e check_3a12a0ee0679_15).category = some k ∧
      k ∉ check_3a12a0ee0679_15.named := other_level_iff check_3a12a0ee0679_15 e
example : tests check_3a12a0ee0679_15 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第四十一条（节选）　县级以上人民政府应当依托世界遗产、古城古镇、传统村落、名人故居故里等组织开发具有地方特色的文化旅游项目；
层级履行核对
-/
def check_3a12a0ee0679_41 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "依托世界遗产、古城古镇、传统村落、名人故居故里等组织开发具有地方特色的文化旅游项目"⟩
theorem rule_3a12a0ee0679_41 (e : Evidence) :
    review check_3a12a0ee0679_41 e = .differentLevel ↔
    (e check_3a12a0ee0679_41).area = .yes ∧ ∃ k, (e check_3a12a0ee0679_41).category = some k ∧
      k ∉ check_3a12a0ee0679_41.named := other_level_iff check_3a12a0ee0679_41 e
example : tests check_3a12a0ee0679_41 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第二十七条（节选）　省人民政府有关部门应当细化行政调解范围、规范行政调解程序；
层级履行核对
-/
def check_2b4ffb3c0643_27 : Rule :=
  ⟨"省人民政府", [.province], (some "有关部门"), false, .duty, "细化行政调解范围、规范行政调解程序"⟩
theorem rule_2b4ffb3c0643_27 (e : Evidence) :
    review check_2b4ffb3c0643_27 e = .differentLevel ↔
    (e check_2b4ffb3c0643_27).area = .yes ∧ ∃ k, (e check_2b4ffb3c0643_27).category = some k ∧
      k ∉ check_2b4ffb3c0643_27.named := other_level_iff check_2b4ffb3c0643_27 e
example : tests check_2b4ffb3c0643_27 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《河南省禁止和限制不可降解一次性塑料制品规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e0e7157f18
原文节选
第四条（节选）　县级以上人民政府应当加强对禁止、限制不可降解一次性塑料制品工作的领导，制定支持可循环、易回收、可降解替代材料和制品产业发展的政策和措施，解决禁止、限制不可降解一次性塑料制品工作中的重大问题，并将所需经费纳入本级财政预算。
层级履行核对
-/
def check_ac3f254e8c13_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "加强对禁止、限制不可降解一次性塑料制品工作的领导，制定支持可循环、易回收、可降解替代材料和制品产业发展的政策和措施，解决禁止、限制不可降解一次性塑料制品工作中的重大问题，并将所需经费纳入本级财政预算"⟩
theorem rule_ac3f254e8c13_4 (e : Evidence) :
    review check_ac3f254e8c13_4 e = .differentLevel ↔
    (e check_ac3f254e8c13_4).area = .yes ∧ ∃ k, (e check_ac3f254e8c13_4).category = some k ∧
      k ∉ check_ac3f254e8c13_4.named := other_level_iff check_ac3f254e8c13_4 e
example : tests check_ac3f254e8c13_4 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第五条（节选）　省人民政府水行政主管部门负责全省节约用水工作，拟订全省节约用水政策和措施，指导和推动节水型社会建设。
层级职责核对
-/
def check_4e4c26197269_5 : Rule :=
  ⟨"省人民政府", [.province], (some "水行政主管部门"), false, .assignment, "全省节约用水工作，拟订全省节约用水政策和措施，指导和推动节水型社会建设"⟩
theorem rule_4e4c26197269_5 (e : Evidence) :
    review check_4e4c26197269_5 e = .differentLevel ↔
    (e check_4e4c26197269_5).area = .yes ∧ ∃ k, (e check_4e4c26197269_5).category = some k ∧
      k ∉ check_4e4c26197269_5.named := other_level_iff check_4e4c26197269_5 e
example : tests check_4e4c26197269_5 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第十三条（节选）　县级以上人民政府应当保护修缮并合理利用豫剧演出场所、设施；
层级履行核对
-/
def check_53b46cfad359_13 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "保护修缮并合理利用豫剧演出场所、设施"⟩
theorem rule_53b46cfad359_13 (e : Evidence) :
    review check_53b46cfad359_13 e = .differentLevel ↔
    (e check_53b46cfad359_13).area = .yes ∧ ∃ k, (e check_53b46cfad359_13).category = some k ∧
      k ∉ check_53b46cfad359_13.named := other_level_iff check_53b46cfad359_13 e
example : tests check_53b46cfad359_13 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第十六条（节选）　县级以上人民政府交通运输主管部门应当根据道路运输发展规划，结合道路旅客运输市场的供求状况、普遍服务、方便群众和安全风险等因素，对道路旅客运输经营申请进行审查。
层级履行核对
-/
def check_aaf8dcfed04b_16 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "交通运输主管部门"), false, .duty, "根据道路运输发展规划，结合道路旅客运输市场的供求状况、普遍服务、方便群众和安全风险等因素，对道路旅客运输经营申请进行审查"⟩
theorem rule_aaf8dcfed04b_16 (e : Evidence) :
    review check_aaf8dcfed04b_16 e = .differentLevel ↔
    (e check_aaf8dcfed04b_16).area = .yes ∧ ∃ k, (e check_aaf8dcfed04b_16).category = some k ∧
      k ∉ check_aaf8dcfed04b_16.named := other_level_iff check_aaf8dcfed04b_16 e
example : tests check_aaf8dcfed04b_16 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第五十五条（节选）　县级以上人民政府交通运输主管部门可以依据经查证属实的交通监控视频、汽车行驶记录仪或者卫星定位系统所记录的资料，依法认定违法事实。
层级权限核对
-/
def check_aaf8dcfed04b_55 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "交通运输主管部门"), false, .power, "依据经查证属实的交通监控视频、汽车行驶记录仪或者卫星定位系统所记录的资料，依法认定违法事实"⟩
theorem rule_aaf8dcfed04b_55 (e : Evidence) :
    review check_aaf8dcfed04b_55 e = .differentLevel ↔
    (e check_aaf8dcfed04b_55).area = .yes ∧ ∃ k, (e check_aaf8dcfed04b_55).category = some k ∧
      k ∉ check_aaf8dcfed04b_55.named := other_level_iff check_aaf8dcfed04b_55 e
example : tests check_aaf8dcfed04b_55 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第四十四条（节选）　县级以上人民政府应当采取措施，保护与非物质文化遗产项目密切相关的动物、植物和珍稀矿产以及其他天然原材料，严禁破坏、非法获取或者盗卖。
层级履行核对
-/
def check_29e69fa4323d_44 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "采取措施，保护与非物质文化遗产项目密切相关的动物、植物和珍稀矿产以及其他天然原材料，严禁破坏、非法获取或者盗卖"⟩
theorem rule_29e69fa4323d_44 (e : Evidence) :
    review check_29e69fa4323d_44 e = .differentLevel ↔
    (e check_29e69fa4323d_44).area = .yes ∧ ∃ k, (e check_29e69fa4323d_44).category = some k ∧
      k ∉ check_29e69fa4323d_44.named := other_level_iff check_29e69fa4323d_44 e
example : tests check_29e69fa4323d_44 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第五条（节选）　县级以上人民政府负责本行政区域内革命文物保护工作，明确负责革命文物工作的机构，加强人才培养和专业队伍建设。
层级职责核对
-/
def check_79fafb9e3bc0_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内革命文物保护工作，明确负责革命文物工作的机构，加强人才培养和专业队伍建设"⟩
theorem rule_79fafb9e3bc0_5 (e : Evidence) :
    review check_79fafb9e3bc0_5 e = .differentLevel ↔
    (e check_79fafb9e3bc0_5).area = .yes ∧ ∃ k, (e check_79fafb9e3bc0_5).category = some k ∧
      k ∉ check_79fafb9e3bc0_5.named := other_level_iff check_79fafb9e3bc0_5 e
example : tests check_79fafb9e3bc0_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第二十六条（节选）　县级以上人民政府可以在自愿、平等协商的基础上通过购买、置换、租用、接受捐赠或者代管等方式，加强对非国有不可移动革命文物的保护。
层级权限核对
-/
def check_79fafb9e3bc0_26 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "在自愿、平等协商的基础上通过购买、置换、租用、接受捐赠或者代管等方式，加强对非国有不可移动革命文物的保护"⟩
theorem rule_79fafb9e3bc0_26 (e : Evidence) :
    review check_79fafb9e3bc0_26 e = .differentLevel ↔
    (e check_79fafb9e3bc0_26).area = .yes ∧ ∃ k, (e check_79fafb9e3bc0_26).category = some k ∧
      k ∉ check_79fafb9e3bc0_26.named := other_level_iff check_79fafb9e3bc0_26 e
example : tests check_79fafb9e3bc0_26 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
