import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当保障对竞技体育场地、设施和器材的投入。
层级履行核对
-/
def check_c7284fbcbe79_38 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "保障对竞技体育场地、设施和器材的投入"⟩
theorem rule_c7284fbcbe79_38 (e : Evidence) :
    review check_c7284fbcbe79_38 e = .differentLevel ↔
    (e check_c7284fbcbe79_38).area = .yes ∧ ∃ k, (e check_c7284fbcbe79_38).category = some k ∧
      k ∉ check_c7284fbcbe79_38.named := other_level_iff check_c7284fbcbe79_38 e
example : tests check_c7284fbcbe79_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第十一条（节选）　市、县（市、区）人民政府应当建设符合国家标准的公共体育场、全民健身活动中心、游泳和综合训练场（馆）等体育设施。
层级履行核对
-/
def check_4d6bf2d4a39f_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建设符合国家标准的公共体育场、全民健身活动中心、游泳和综合训练场（馆）等体育设施"⟩
theorem rule_4d6bf2d4a39f_11 (e : Evidence) :
    review check_4d6bf2d4a39f_11 e = .differentLevel ↔
    (e check_4d6bf2d4a39f_11).area = .yes ∧ ∃ k, (e check_4d6bf2d4a39f_11).category = some k ∧
      k ∉ check_4d6bf2d4a39f_11.named := other_level_iff check_4d6bf2d4a39f_11 e
example : tests check_4d6bf2d4a39f_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第十一条（节选）　市、县（市、区）人民政府应当优先采购国内企业开发的拥有自主专利权的高新技术装备和产品。
层级履行核对
-/
def check_1a7ec86dc159_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "优先采购国内企业开发的拥有自主专利权的高新技术装备和产品"⟩
theorem rule_1a7ec86dc159_11 (e : Evidence) :
    review check_1a7ec86dc159_11 e = .differentLevel ↔
    (e check_1a7ec86dc159_11).area = .yes ∧ ∃ k, (e check_1a7ec86dc159_11).category = some k ∧
      k ∉ check_1a7ec86dc159_11.named := other_level_iff check_1a7ec86dc159_11 e
example : tests check_1a7ec86dc159_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第十三条（节选）　市、县（市、区）人民政府应当对在促进文化产业发展中做出突出贡献的单位和个人给予表彰和奖励。
层级履行核对
-/
def check_d51a232df57c_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在促进文化产业发展中做出突出贡献的单位和个人给予表彰和奖励"⟩
theorem rule_d51a232df57c_13 (e : Evidence) :
    review check_d51a232df57c_13 e = .differentLevel ↔
    (e check_d51a232df57c_13).area = .yes ∧ ∃ k, (e check_d51a232df57c_13).category = some k ∧
      k ∉ check_d51a232df57c_13.named := other_level_iff check_d51a232df57c_13 e
example : tests check_d51a232df57c_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第四十六条（节选）　市、县（市、区）人民政府应当利用国内外文化产业博览会、影视节、出版物展销活动等平台,扩大对外贸易业务。
层级履行核对
-/
def check_d51a232df57c_46 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "利用国内外文化产业博览会、影视节、出版物展销活动等平台,扩大对外贸易业务"⟩
theorem rule_d51a232df57c_46 (e : Evidence) :
    review check_d51a232df57c_46 e = .differentLevel ↔
    (e check_d51a232df57c_46).area = .yes ∧ ∃ k, (e check_d51a232df57c_46).category = some k ∧
      k ∉ check_d51a232df57c_46.named := other_level_iff check_d51a232df57c_46 e
example : tests check_d51a232df57c_46 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第二十条（节选）　市、县（市、区）人民政府应当对在促进科技服务业发展中做出突出贡献的单位和个人，给予表彰和奖励。
层级履行核对
-/
def check_c37173d4ef99_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在促进科技服务业发展中做出突出贡献的单位和个人，给予表彰和奖励"⟩
theorem rule_c37173d4ef99_20 (e : Evidence) :
    review check_c37173d4ef99_20 e = .differentLevel ↔
    (e check_c37173d4ef99_20).area = .yes ∧ ∃ k, (e check_c37173d4ef99_20).category = some k ∧
      k ∉ check_c37173d4ef99_20.named := other_level_iff check_c37173d4ef99_20 e
example : tests check_c37173d4ef99_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第七条（节选）　市、县（市、区）人民政府应当通过举办保障性养老机构、购买服务等方式，为政府供养的无劳动能力、无生活来源又无法定赡养人、扶养人，或者法定赡养人、扶养人无赡养、扶养能力的老年人提供基本养老服务保障。
层级履行核对
-/
def check_b05487710c02_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "通过举办保障性养老机构、购买服务等方式，为政府供养的无劳动能力、无生活来源又无法定赡养人、扶养人，或者法定赡养人、扶养人无赡养、扶养能力的老年人提供基本养老服务保障"⟩
theorem rule_b05487710c02_7 (e : Evidence) :
    review check_b05487710c02_7 e = .differentLevel ↔
    (e check_b05487710c02_7).area = .yes ∧ ∃ k, (e check_b05487710c02_7).category = some k ∧
      k ∉ check_b05487710c02_7.named := other_level_iff check_b05487710c02_7 e
example : tests check_b05487710c02_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第十五条（节选）　市、县（市、区）人民政府应当将农业资源开发利用规划作为制定农村产业政策、农村发展计划和调整农业产业结构的重要依据。
层级履行核对
-/
def check_6b77e4da44fc_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将农业资源开发利用规划作为制定农村产业政策、农村发展计划和调整农业产业结构的重要依据"⟩
theorem rule_6b77e4da44fc_15 (e : Evidence) :
    review check_6b77e4da44fc_15 e = .differentLevel ↔
    (e check_6b77e4da44fc_15).area = .yes ∧ ∃ k, (e check_6b77e4da44fc_15).category = some k ∧
      k ∉ check_6b77e4da44fc_15.named := other_level_iff check_6b77e4da44fc_15 e
example : tests check_6b77e4da44fc_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第二十七条（节选）　市、县（市、区）人民政府住房和城乡建设部门应当结合当地村民安居需求、气候条件、地形特点、传统文化和传统民居风貌等因素，组织编制农村自建房设计通用图册，免费供村民自愿选择使用。
层级履行核对
-/
def check_76cfd516c917_27 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "住房和城乡建设部门"), false, .duty, "结合当地村民安居需求、气候条件、地形特点、传统文化和传统民居风貌等因素，组织编制农村自建房设计通用图册，免费供村民自愿选择使用"⟩
theorem rule_76cfd516c917_27 (e : Evidence) :
    review check_76cfd516c917_27 e = .differentLevel ↔
    (e check_76cfd516c917_27).area = .yes ∧ ∃ k, (e check_76cfd516c917_27).category = some k ∧
      k ∉ check_76cfd516c917_27.named := other_level_iff check_76cfd516c917_27 e
example : tests check_76cfd516c917_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当将农村基础设施建设、公共设施建设、农村宅基地管理、古村落保护、规划编制、自建房设计通用图册编制、安全鉴定、农村自建房协管员、技术培训等费用列入本级财政预算。
层级履行核对
-/
def check_76cfd516c917_45 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将农村基础设施建设、公共设施建设、农村宅基地管理、古村落保护、规划编制、自建房设计通用图册编制、安全鉴定、农村自建房协管员、技术培训等费用列入本级财政预算"⟩
theorem rule_76cfd516c917_45 (e : Evidence) :
    review check_76cfd516c917_45 e = .differentLevel ↔
    (e check_76cfd516c917_45).area = .yes ∧ ∃ k, (e check_76cfd516c917_45).category = some k ∧
      k ∉ check_76cfd516c917_45.named := other_level_iff check_76cfd516c917_45 e
example : tests check_76cfd516c917_45 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当建立由政府有关部门参加的促进农民专业合作社发展的联席会议制度。
层级履行核对
-/
def check_e843eefbe43f_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立由政府有关部门参加的促进农民专业合作社发展的联席会议制度"⟩
theorem rule_e843eefbe43f_22 (e : Evidence) :
    review check_e843eefbe43f_22 e = .differentLevel ↔
    (e check_e843eefbe43f_22).area = .yes ∧ ∃ k, (e check_e843eefbe43f_22).category = some k ∧
      k ∉ check_e843eefbe43f_22.named := other_level_iff check_e843eefbe43f_22 e
example : tests check_e843eefbe43f_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第九条（节选）　市、县（市、区）人民政府应当在国土空间规划中合理安排博物馆建设用地。
层级履行核对
-/
def check_d61fdf7a08d0_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在国土空间规划中合理安排博物馆建设用地"⟩
theorem rule_d61fdf7a08d0_9 (e : Evidence) :
    review check_d61fdf7a08d0_9 e = .differentLevel ↔
    (e check_d61fdf7a08d0_9).area = .yes ∧ ∃ k, (e check_d61fdf7a08d0_9).category = some k ∧
      k ∉ check_d61fdf7a08d0_9.named := other_level_iff check_d61fdf7a08d0_9 e
example : tests check_d61fdf7a08d0_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第十六条（节选）　市、县（市、区）人民政府文物主管部门应当对博物馆工作人员进行专业培训，提升其专业技能和服务水平。
层级履行核对
-/
def check_d61fdf7a08d0_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "文物主管部门"), false, .duty, "对博物馆工作人员进行专业培训，提升其专业技能和服务水平"⟩
theorem rule_d61fdf7a08d0_16 (e : Evidence) :
    review check_d61fdf7a08d0_16 e = .differentLevel ↔
    (e check_d61fdf7a08d0_16).area = .yes ∧ ∃ k, (e check_d61fdf7a08d0_16).category = some k ∧
      k ∉ check_d61fdf7a08d0_16.named := other_level_iff check_d61fdf7a08d0_16 e
example : tests check_d61fdf7a08d0_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第七条（节选）　市、县（市）人民政府应当对在城乡建设档案管理活动中做出突出贡献的单位和个人给予表彰奖励。
层级履行核对
-/
def check_3241ce50f9c9_7 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "对在城乡建设档案管理活动中做出突出贡献的单位和个人给予表彰奖励"⟩
theorem rule_3241ce50f9c9_7 (e : Evidence) :
    review check_3241ce50f9c9_7 e = .differentLevel ↔
    (e check_3241ce50f9c9_7).area = .yes ∧ ∃ k, (e check_3241ce50f9c9_7).category = some k ∧
      k ∉ check_3241ce50f9c9_7.named := other_level_iff check_3241ce50f9c9_7 e
example : tests check_3241ce50f9c9_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第四条（节选）　市、县（市、区）人民政府应当在本级党委的领导下，统筹城乡社区治理工作，将城乡社区治理纳入国民经济和社会发展规划，建立城乡社区治理工作联席会议制度，研究解决城乡社区治理中的重大问题。
层级履行核对
-/
def check_d8e921adfebe_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在本级党委的领导下，统筹城乡社区治理工作，将城乡社区治理纳入国民经济和社会发展规划，建立城乡社区治理工作联席会议制度，研究解决城乡社区治理中的重大问题"⟩
theorem rule_d8e921adfebe_4 (e : Evidence) :
    review check_d8e921adfebe_4 e = .differentLevel ↔
    (e check_d8e921adfebe_4).area = .yes ∧ ∃ k, (e check_d8e921adfebe_4).category = some k ∧
      k ∉ check_d8e921adfebe_4.named := other_level_iff check_d8e921adfebe_4 e
example : tests check_d8e921adfebe_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第十条（节选）　市、县（市、区）人民政府及其有关部门应当对在城乡社区治理中做出突出贡献的单位和个人，给予表彰和奖励。
层级履行核对
-/
def check_d8e921adfebe_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "对在城乡社区治理中做出突出贡献的单位和个人，给予表彰和奖励"⟩
theorem rule_d8e921adfebe_10 (e : Evidence) :
    review check_d8e921adfebe_10 e = .differentLevel ↔
    (e check_d8e921adfebe_10).area = .yes ∧ ∃ k, (e check_d8e921adfebe_10).category = some k ∧
      k ∉ check_d8e921adfebe_10.named := other_level_iff check_d8e921adfebe_10 e
example : tests check_d8e921adfebe_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第十二条（节选）　县（市、区）人民政府应当根据公共资源配置、人口数量、治理能力等情况划定社区。
层级履行核对
-/
def check_d8e921adfebe_12 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "根据公共资源配置、人口数量、治理能力等情况划定社区"⟩
theorem rule_d8e921adfebe_12 (e : Evidence) :
    review check_d8e921adfebe_12 e = .differentLevel ↔
    (e check_d8e921adfebe_12).area = .yes ∧ ∃ k, (e check_d8e921adfebe_12).category = some k ∧
      k ∉ check_d8e921adfebe_12.named := other_level_iff check_d8e921adfebe_12 e
example : tests check_d8e921adfebe_12 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当运用互联网、物联网、大数据、云平台、人工智能等现代信息技术，整合既有城乡社区信息资源，建立全市统一的城乡社区公共服务信息平台，实现互联互通，信息共享，促进智慧社区建设。
层级履行核对
-/
def check_d8e921adfebe_33 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "运用互联网、物联网、大数据、云平台、人工智能等现代信息技术，整合既有城乡社区信息资源，建立全市统一的城乡社区公共服务信息平台，实现互联互通，信息共享，促进智慧社区建设"⟩
theorem rule_d8e921adfebe_33 (e : Evidence) :
    review check_d8e921adfebe_33 e = .differentLevel ↔
    (e check_d8e921adfebe_33).area = .yes ∧ ∃ k, (e check_d8e921adfebe_33).category = some k ∧
      k ∉ check_d8e921adfebe_33.named := other_level_iff check_d8e921adfebe_33 e
example : tests check_d8e921adfebe_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当将城乡社区治理所需经费纳入本级财政预算并及时拨付，保障城乡社区治理工作正常开展。
层级履行核对
-/
def check_d8e921adfebe_41 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将城乡社区治理所需经费纳入本级财政预算并及时拨付，保障城乡社区治理工作正常开展"⟩
theorem rule_d8e921adfebe_41 (e : Evidence) :
    review check_d8e921adfebe_41 e = .differentLevel ↔
    (e check_d8e921adfebe_41).area = .yes ∧ ∃ k, (e check_d8e921adfebe_41).category = some k ∧
      k ∉ check_d8e921adfebe_41.named := other_level_iff check_d8e921adfebe_41 e
example : tests check_d8e921adfebe_41 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第十六条（节选）　市、县（市）人民政府应当在挖掘现有城市公共供水设施潜力的基础上，有计划地更新改造和新建供水设施，提高城市综合供水能力。
层级履行核对
-/
def check_ab59f7882512_16 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "在挖掘现有城市公共供水设施潜力的基础上，有计划地更新改造和新建供水设施，提高城市综合供水能力"⟩
theorem rule_ab59f7882512_16 (e : Evidence) :
    review check_ab59f7882512_16 e = .differentLevel ↔
    (e check_ab59f7882512_16).area = .yes ∧ ∃ k, (e check_ab59f7882512_16).category = some k ∧
      k ∉ check_ab59f7882512_16.named := other_level_iff check_ab59f7882512_16 e
example : tests check_ab59f7882512_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第六条（节选）　市、区人民政府应当将其管理的城市桥梁的养护维修、检测评估等管理所需经费，列入本级财政预算。
层级履行核对
-/
def check_51625aff058f_6 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "将其管理的城市桥梁的养护维修、检测评估等管理所需经费，列入本级财政预算"⟩
theorem rule_51625aff058f_6 (e : Evidence) :
    review check_51625aff058f_6 e = .differentLevel ↔
    (e check_51625aff058f_6).area = .yes ∧ ∃ k, (e check_51625aff058f_6).category = some k ∧
      k ∉ check_51625aff058f_6.named := other_level_iff check_51625aff058f_6 e
example : tests check_51625aff058f_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第三条（节选）　市、县（市、区）人民政府应当把城市绿化建设作为城市基础设施和生态环境建设的组成部分，纳入国民经济和社会发展规划，保障城市绿化建设和管理所需经费。
层级履行核对
-/
def check_c2ddfae5d921_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "把城市绿化建设作为城市基础设施和生态环境建设的组成部分，纳入国民经济和社会发展规划，保障城市绿化建设和管理所需经费"⟩
theorem rule_c2ddfae5d921_3 (e : Evidence) :
    review check_c2ddfae5d921_3 e = .differentLevel ↔
    (e check_c2ddfae5d921_3).area = .yes ∧ ∃ k, (e check_c2ddfae5d921_3).category = some k ∧
      k ∉ check_c2ddfae5d921_3.named := other_level_iff check_c2ddfae5d921_3 e
example : tests check_c2ddfae5d921_3 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第十条（节选）　市、县（市、区）人民政府应当对在城市绿化规划、建设、保护、管理和科研工作中做出显著成绩的单位和个人，给予表彰和奖励。
层级履行核对
-/
def check_c2ddfae5d921_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在城市绿化规划、建设、保护、管理和科研工作中做出显著成绩的单位和个人，给予表彰和奖励"⟩
theorem rule_c2ddfae5d921_10 (e : Evidence) :
    review check_c2ddfae5d921_10 e = .differentLevel ↔
    (e check_c2ddfae5d921_10).area = .yes ∧ ∃ k, (e check_c2ddfae5d921_10).category = some k ∧
      k ∉ check_c2ddfae5d921_10.named := other_level_iff check_c2ddfae5d921_10 e
example : tests check_c2ddfae5d921_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第十一条（节选）　市人民政府生态环境主管部门负责组织建设与管理本行政区域大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，统一发布本行政区域大气环境质量状况信息。
层级职责核对
-/
def check_a835eea91058_11 : Rule :=
  ⟨"市人民政府", [.city], (some "生态环境主管部门"), false, .assignment, "组织建设与管理本行政区域大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，统一发布本行政区域大气环境质量状况信息"⟩
theorem rule_a835eea91058_11 (e : Evidence) :
    review check_a835eea91058_11 e = .differentLevel ↔
    (e check_a835eea91058_11).area = .yes ∧ ∃ k, (e check_a835eea91058_11).category = some k ∧
      k ∉ check_a835eea91058_11.named := other_level_iff check_a835eea91058_11 e
example : tests check_a835eea91058_11 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第二十五条（节选）　市人民政府可以根据大气污染防治的需要，确定禁止燃煤旺火的区域和时间。
层级权限核对
-/
def check_a835eea91058_25 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据大气污染防治的需要，确定禁止燃煤旺火的区域和时间"⟩
theorem rule_a835eea91058_25 (e : Evidence) :
    review check_a835eea91058_25 e = .differentLevel ↔
    (e check_a835eea91058_25).area = .yes ∧ ∃ k, (e check_a835eea91058_25).category = some k ∧
      k ∉ check_a835eea91058_25.named := other_level_iff check_a835eea91058_25 e
example : tests check_a835eea91058_25 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当限期淘汰不符合国家规定的燃煤锅炉。
层级履行核对
-/
def check_a835eea91058_31 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "限期淘汰不符合国家规定的燃煤锅炉"⟩
theorem rule_a835eea91058_31 (e : Evidence) :
    review check_a835eea91058_31 e = .differentLevel ↔
    (e check_a835eea91058_31).area = .yes ∧ ∃ k, (e check_a835eea91058_31).category = some k ∧
      k ∉ check_a835eea91058_31.named := other_level_iff check_a835eea91058_31 e
example : tests check_a835eea91058_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当举办示范性的学前教育机构，其经费由同级财政予以保障。
层级履行核对
-/
def check_b700a3725558_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "举办示范性的学前教育机构，其经费由同级财政予以保障"⟩
theorem rule_b700a3725558_24 (e : Evidence) :
    review check_b700a3725558_24 e = .differentLevel ↔
    (e check_b700a3725558_24).area = .yes ∧ ∃ k, (e check_b700a3725558_24).category = some k ∧
      k ∉ check_b700a3725558_24.named := other_level_iff check_b700a3725558_24 e
example : tests check_b700a3725558_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第二十七条（节选）　市、县（市）人民政府应当规划建设客运出租汽车综合服务区。
层级履行核对
-/
def check_3d90e3285a65_27 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "规划建设客运出租汽车综合服务区"⟩
theorem rule_3d90e3285a65_27 (e : Evidence) :
    review check_3d90e3285a65_27 e = .differentLevel ↔
    (e check_3d90e3285a65_27).area = .yes ∧ ∃ k, (e check_3d90e3285a65_27).category = some k ∧
      k ∉ check_3d90e3285a65_27.named := other_level_iff check_3d90e3285a65_27 e
example : tests check_3d90e3285a65_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第十五条（节选）　市、区人民政府有关部门应当按照职责分工定期开展疏浚、监测水体，防治水体污染，科学调度水资源，维持合理水位，保护水体生态功能。
层级履行核对
-/
def check_d7d3b02e592c_15 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), false, .duty, "按照职责分工定期开展疏浚、监测水体，防治水体污染，科学调度水资源，维持合理水位，保护水体生态功能"⟩
theorem rule_d7d3b02e592c_15 (e : Evidence) :
    review check_d7d3b02e592c_15 e = .differentLevel ↔
    (e check_d7d3b02e592c_15).area = .yes ∧ ∃ k, (e check_d7d3b02e592c_15).category = some k ∧
      k ∉ check_d7d3b02e592c_15.named := other_level_iff check_d7d3b02e592c_15 e
example : tests check_d7d3b02e592c_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第二十三条（节选）　市、区人民政府应当坚持自然修复与人工修复相结合，实行山水林田湖草综合治理，提高晋阳湖生态环境承载力，建立健全生态保护与修复的长效机制。
层级履行核对
-/
def check_d7d3b02e592c_23 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "坚持自然修复与人工修复相结合，实行山水林田湖草综合治理，提高晋阳湖生态环境承载力，建立健全生态保护与修复的长效机制"⟩
theorem rule_d7d3b02e592c_23 (e : Evidence) :
    review check_d7d3b02e592c_23 e = .differentLevel ↔
    (e check_d7d3b02e592c_23).area = .yes ∧ ∃ k, (e check_d7d3b02e592c_23).category = some k ∧
      k ∉ check_d7d3b02e592c_23.named := other_level_iff check_d7d3b02e592c_23 e
example : tests check_d7d3b02e592c_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第十九条（节选）　市、县（市、区）人民政府教育部门应当采取在普通学校设置特殊教育班或者随班就读等措施，满足残疾少年儿童接受教育的需求。
层级履行核对
-/
def check_5adcd3d18e69_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "教育部门"), false, .duty, "采取在普通学校设置特殊教育班或者随班就读等措施，满足残疾少年儿童接受教育的需求"⟩
theorem rule_5adcd3d18e69_19 (e : Evidence) :
    review check_5adcd3d18e69_19 e = .differentLevel ↔
    (e check_5adcd3d18e69_19).area = .yes ∧ ∃ k, (e check_5adcd3d18e69_19).category = some k ∧
      k ∉ check_5adcd3d18e69_19.named := other_level_iff check_5adcd3d18e69_19 e
example : tests check_5adcd3d18e69_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当增加和设置适合残疾人就业的公益性岗位，按照合理、就近、便利的原则安置残疾人就业。
层级履行核对
-/
def check_5adcd3d18e69_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "增加和设置适合残疾人就业的公益性岗位，按照合理、就近、便利的原则安置残疾人就业"⟩
theorem rule_5adcd3d18e69_24 (e : Evidence) :
    review check_5adcd3d18e69_24 e = .differentLevel ↔
    (e check_5adcd3d18e69_24).area = .yes ∧ ∃ k, (e check_5adcd3d18e69_24).category = some k ∧
      k ∉ check_5adcd3d18e69_24.named := other_level_iff check_5adcd3d18e69_24 e
example : tests check_5adcd3d18e69_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第二十七条（节选）　市、县（市、区）人民政府人力资源和社会保障部门应当将残疾人就业信息纳入人力资源市场信息网络，实行资源共享。
层级履行核对
-/
def check_5adcd3d18e69_27 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "人力资源和社会保障部门"), false, .duty, "将残疾人就业信息纳入人力资源市场信息网络，实行资源共享"⟩
theorem rule_5adcd3d18e69_27 (e : Evidence) :
    review check_5adcd3d18e69_27 e = .differentLevel ↔
    (e check_5adcd3d18e69_27).area = .yes ∧ ∃ k, (e check_5adcd3d18e69_27).category = some k ∧
      k ∉ check_5adcd3d18e69_27.named := other_level_iff check_5adcd3d18e69_27 e
example : tests check_5adcd3d18e69_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第二十八条（节选）　市、县（市、区）人民政府有关部门应当扶持有劳动能力的残疾人从事种养业、手工业和多种经营，在生产服务、技术指导、物资供应、产品收购和资金等方面给予优惠支持。
层级履行核对
-/
def check_5adcd3d18e69_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), false, .duty, "扶持有劳动能力的残疾人从事种养业、手工业和多种经营，在生产服务、技术指导、物资供应、产品收购和资金等方面给予优惠支持"⟩
theorem rule_5adcd3d18e69_28 (e : Evidence) :
    review check_5adcd3d18e69_28 e = .differentLevel ↔
    (e check_5adcd3d18e69_28).area = .yes ∧ ∃ k, (e check_5adcd3d18e69_28).category = some k ∧
      k ∉ check_5adcd3d18e69_28.named := other_level_iff check_5adcd3d18e69_28 e
example : tests check_5adcd3d18e69_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当有计划地建设残疾人文化活动场所，配置适合残疾人身心特点的健身器材。
层级履行核对
-/
def check_5adcd3d18e69_33 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "有计划地建设残疾人文化活动场所，配置适合残疾人身心特点的健身器材"⟩
theorem rule_5adcd3d18e69_33 (e : Evidence) :
    review check_5adcd3d18e69_33 e = .differentLevel ↔
    (e check_5adcd3d18e69_33).area = .yes ∧ ∃ k, (e check_5adcd3d18e69_33).category = some k ∧
      k ∉ check_5adcd3d18e69_33.named := other_level_iff check_5adcd3d18e69_33 e
example : tests check_5adcd3d18e69_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当通过民办公助、公办民营、政府补贴、政府购买服务等形式，鼓励社会组织和个人兴办残疾人服务机构或者从事残疾人服务。
层级履行核对
-/
def check_5adcd3d18e69_39 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "通过民办公助、公办民营、政府补贴、政府购买服务等形式，鼓励社会组织和个人兴办残疾人服务机构或者从事残疾人服务"⟩
theorem rule_5adcd3d18e69_39 (e : Evidence) :
    review check_5adcd3d18e69_39 e = .differentLevel ↔
    (e check_5adcd3d18e69_39).area = .yes ∧ ∃ k, (e check_5adcd3d18e69_39).category = some k ∧
      k ∉ check_5adcd3d18e69_39.named := other_level_iff check_5adcd3d18e69_39 e
example : tests check_5adcd3d18e69_39 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第四十条（节选）　市、县（市、区）人民政府应当兴建和鼓励社会组织和个人兴办残疾人托养机构；
层级履行核对
-/
def check_5adcd3d18e69_40 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "兴建和鼓励社会组织和个人兴办残疾人托养机构"⟩
theorem rule_5adcd3d18e69_40 (e : Evidence) :
    review check_5adcd3d18e69_40 e = .differentLevel ↔
    (e check_5adcd3d18e69_40).area = .yes ∧ ∃ k, (e check_5adcd3d18e69_40).category = some k ∧
      k ∉ check_5adcd3d18e69_40.named := other_level_iff check_5adcd3d18e69_40 e
example : tests check_5adcd3d18e69_40 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第四十八条（节选）　市、县（市、区）人民政府及有关部门应当依法对符合条件的残疾人家庭无障碍改造给予补贴。
层级履行核对
-/
def check_5adcd3d18e69_48 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "依法对符合条件的残疾人家庭无障碍改造给予补贴"⟩
theorem rule_5adcd3d18e69_48 (e : Evidence) :
    review check_5adcd3d18e69_48 e = .differentLevel ↔
    (e check_5adcd3d18e69_48).area = .yes ∧ ∃ k, (e check_5adcd3d18e69_48).category = some k ∧
      k ∉ check_5adcd3d18e69_48.named := other_level_iff check_5adcd3d18e69_48 e
example : tests check_5adcd3d18e69_48 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当通过报刊、广播、电视、网络等媒体，加强海绵城市建设宣传，推广海绵城市建设创新举措和经验。
层级履行核对
-/
def check_1364724a2e98_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "通过报刊、广播、电视、网络等媒体，加强海绵城市建设宣传，推广海绵城市建设创新举措和经验"⟩
theorem rule_1364724a2e98_6 (e : Evidence) :
    review check_1364724a2e98_6 e = .differentLevel ↔
    (e check_1364724a2e98_6).area = .yes ∧ ∃ k, (e check_1364724a2e98_6).category = some k ∧
      k ∉ check_1364724a2e98_6.named := other_level_iff check_1364724a2e98_6 e
example : tests check_1364724a2e98_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当根据电动自行车管理的具体情况和实际需要，通过调整编制、增加人员、建设信息平台等方式，保障电动自行车管理工作有序开展。
层级履行核对
-/
def check_034014c7c57e_29 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据电动自行车管理的具体情况和实际需要，通过调整编制、增加人员、建设信息平台等方式，保障电动自行车管理工作有序开展"⟩
theorem rule_034014c7c57e_29 (e : Evidence) :
    review check_034014c7c57e_29 e = .differentLevel ↔
    (e check_034014c7c57e_29).area = .yes ∧ ∃ k, (e check_034014c7c57e_29).category = some k ∧
      k ∉ check_034014c7c57e_29.named := other_level_iff check_034014c7c57e_29 e
example : tests check_034014c7c57e_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第三十八条（节选）　市、县（市、区）人民政府市场监督管理部门应当制定电梯事故应急预案，接到电梯事故报告后，立即赶赴现场，调查了解情况，指导电梯使用单位、维护保养单位进行现场救援或者消除隐患，并按照国家有关规定进行调查处理；
层级履行核对
-/
def check_efcbc5125ba5_38 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "市场监督管理部门"), false, .duty, "制定电梯事故应急预案，接到电梯事故报告后，立即赶赴现场，调查了解情况，指导电梯使用单位、维护保养单位进行现场救援或者消除隐患，并按照国家有关规定进行调查处理"⟩
theorem rule_efcbc5125ba5_38 (e : Evidence) :
    review check_efcbc5125ba5_38 e = .differentLevel ↔
    (e check_efcbc5125ba5_38).area = .yes ∧ ∃ k, (e check_efcbc5125ba5_38).category = some k ∧
      k ∉ check_efcbc5125ba5_38.named := other_level_iff check_efcbc5125ba5_38 e
example : tests check_efcbc5125ba5_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第四十六条（节选）　市、县（市、区）人民政府市场监督管理部门应当建立电梯安全投诉举报制度，公布举报电话、通讯地址、电子邮箱和网络举报平台等，受理并及时处理对电梯安全违法行为或者电梯事故隐患的投诉举报，将处理结果反馈投诉举报人。
层级履行核对
-/
def check_efcbc5125ba5_46 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "市场监督管理部门"), false, .duty, "建立电梯安全投诉举报制度，公布举报电话、通讯地址、电子邮箱和网络举报平台等，受理并及时处理对电梯安全违法行为或者电梯事故隐患的投诉举报，将处理结果反馈投诉举报人"⟩
theorem rule_efcbc5125ba5_46 (e : Evidence) :
    review check_efcbc5125ba5_46 e = .differentLevel ↔
    (e check_efcbc5125ba5_46).area = .yes ∧ ∃ k, (e check_efcbc5125ba5_46).category = some k ∧
      k ∉ check_efcbc5125ba5_46.named := other_level_iff check_efcbc5125ba5_46 e
example : tests check_efcbc5125ba5_46 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第十条（节选）　市、县（市、区）人民政府应当逐步增加农业科技投入。
层级履行核对
-/
def check_7aa0757f96b2_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "逐步增加农业科技投入"⟩
theorem rule_7aa0757f96b2_10 (e : Evidence) :
    review check_7aa0757f96b2_10 e = .differentLevel ↔
    (e check_7aa0757f96b2_10).area = .yes ∧ ∃ k, (e check_7aa0757f96b2_10).category = some k ∧
      k ∉ check_7aa0757f96b2_10.named := other_level_iff check_7aa0757f96b2_10 e
example : tests check_7aa0757f96b2_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市科技资源开放共享条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b
原文节选
第十二条（节选）　市、县（市、区）人民政府应当在财政预算安排的科学技术费中设立科技资源开放共享专项资金。
层级履行核对
-/
def check_1e83094b3ac4_12 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在财政预算安排的科学技术费中设立科技资源开放共享专项资金"⟩
theorem rule_1e83094b3ac4_12 (e : Evidence) :
    review check_1e83094b3ac4_12 e = .differentLevel ↔
    (e check_1e83094b3ac4_12).area = .yes ∧ ∃ k, (e check_1e83094b3ac4_12).category = some k ∧
      k ∉ check_1e83094b3ac4_12.named := other_level_iff check_1e83094b3ac4_12 e
example : tests check_1e83094b3ac4_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第七条（节选）　市、县（市、区）人民政府应当对在促进科技风险投资工作中做出突出贡献的机构和个人予以表彰。
层级履行核对
-/
def check_4bca7d91571b_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在促进科技风险投资工作中做出突出贡献的机构和个人予以表彰"⟩
theorem rule_4bca7d91571b_7 (e : Evidence) :
    review check_4bca7d91571b_7 e = .differentLevel ↔
    (e check_4bca7d91571b_7).area = .yes ∧ ∃ k, (e check_4bca7d91571b_7).category = some k ∧
      k ∉ check_4bca7d91571b_7.named := other_level_iff check_4bca7d91571b_7 e
example : tests check_4bca7d91571b_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第七条（节选）　市、县（市、区）人民政府应当对在开展终身教育活动中做出突出成绩的单位和个人给予表彰奖励。
层级履行核对
-/
def check_13ee6d05dd8e_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在开展终身教育活动中做出突出成绩的单位和个人给予表彰奖励"⟩
theorem rule_13ee6d05dd8e_7 (e : Evidence) :
    review check_13ee6d05dd8e_7 e = .differentLevel ↔
    (e check_13ee6d05dd8e_7).area = .yes ∧ ∃ k, (e check_13ee6d05dd8e_7).category = some k ∧
      k ∉ check_13ee6d05dd8e_7.named := other_level_iff check_13ee6d05dd8e_7 e
example : tests check_13ee6d05dd8e_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第十二条（节选）　市、县（市、区）人民政府有关部门应当在城镇主要道路设置艾滋病、性病防治知识公益性广告或者专栏，规划、城市管理行政执法、工商等部门予以配合。
层级履行核对
-/
def check_dad72953b103_12 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), false, .duty, "在城镇主要道路设置艾滋病、性病防治知识公益性广告或者专栏，规划、城市管理行政执法、工商等部门予以配合"⟩
theorem rule_dad72953b103_12 (e : Evidence) :
    review check_dad72953b103_12 e = .differentLevel ↔
    (e check_dad72953b103_12).area = .yes ∧ ∃ k, (e check_dad72953b103_12).category = some k ∧
      k ∉ check_dad72953b103_12.named := other_level_iff check_dad72953b103_12 e
example : tests check_dad72953b103_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第六条（节选）　市、县（市、区）人民政府应当对在道路交通安全管理工作中做出突出贡献的单位和个人予以表彰、奖励。
层级履行核对
-/
def check_58a46af76686_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在道路交通安全管理工作中做出突出贡献的单位和个人予以表彰、奖励"⟩
theorem rule_58a46af76686_6 (e : Evidence) :
    review check_58a46af76686_6 e = .differentLevel ↔
    (e check_58a46af76686_6).area = .yes ∧ ∃ k, (e check_58a46af76686_6).category = some k ∧
      k ∉ check_58a46af76686_6.named := other_level_iff check_58a46af76686_6 e
example : tests check_58a46af76686_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当指定专门管理部门设置非机动车道路停放点。
层级履行核对
-/
def check_58a46af76686_44 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "指定专门管理部门设置非机动车道路停放点"⟩
theorem rule_58a46af76686_44 (e : Evidence) :
    review check_58a46af76686_44 e = .differentLevel ↔
    (e check_58a46af76686_44).area = .yes ∧ ∃ k, (e check_58a46af76686_44).category = some k ∧
      k ∉ check_58a46af76686_44.named := other_level_iff check_58a46af76686_44 e
example : tests check_58a46af76686_44 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
