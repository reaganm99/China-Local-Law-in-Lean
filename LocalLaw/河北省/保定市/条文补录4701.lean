import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第七条（节选）　市人民政府有关部门可以在高新区设立派出机构或者办事机构，受管委会与派出部门双重领导，以管委会管理为主，人员编制由派出单位调剂解决或者赋予管委会相应的社会管理职权，配备相应的机构和专业力量。
层级权限核对
-/
def check_06886133f445_7 : Rule :=
  ⟨"市人民政府", [.city], (some "有关部门"), false, .power, "在高新区设立派出机构或者办事机构，受管委会与派出部门双重领导，以管委会管理为主，人员编制由派出单位调剂解决或者赋予管委会相应的社会管理职权，配备相应的机构和专业力量"⟩
theorem rule_06886133f445_7 (e : Evidence) :
    review check_06886133f445_7 e = .differentLevel ↔
    (e check_06886133f445_7).area = .yes ∧ ∃ k, (e check_06886133f445_7).category = some k ∧
      k ∉ check_06886133f445_7.named := other_level_iff check_06886133f445_7 e
example : tests check_06886133f445_7 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第十三条（节选）　市人民政府应当在国土空间规划中统筹安排高新区建设和发展空间，在安排年度新增建设用地指标时优先保障高新区发展用地需求，并根据需要扩大调整区域范围。
层级履行核对
-/
def check_06886133f445_13 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "在国土空间规划中统筹安排高新区建设和发展空间，在安排年度新增建设用地指标时优先保障高新区发展用地需求，并根据需要扩大调整区域范围"⟩
theorem rule_06886133f445_13 (e : Evidence) :
    review check_06886133f445_13 e = .differentLevel ↔
    (e check_06886133f445_13).area = .yes ∧ ∃ k, (e check_06886133f445_13).category = some k ∧
      k ∉ check_06886133f445_13.named := other_level_iff check_06886133f445_13 e
example : tests check_06886133f445_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第十条（节选）　市、县级人民政府应当对在发展全民健身事业中做出突出贡献、显著成绩的组织和个人，按照有关规定给予表彰、奖励。
层级履行核对
-/
def check_1191758c33a3_10 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在发展全民健身事业中做出突出贡献、显著成绩的组织和个人，按照有关规定给予表彰、奖励"⟩
theorem rule_1191758c33a3_10 (e : Evidence) :
    review check_1191758c33a3_10 e = .differentLevel ↔
    (e check_1191758c33a3_10).area = .yes ∧ ∃ k, (e check_1191758c33a3_10).category = some k ∧
      k ∉ check_1191758c33a3_10.named := other_level_iff check_1191758c33a3_10 e
example : tests check_1191758c33a3_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第十二条（节选）　市、县级人民政府体育行政部门应当推行全民健身实施计划，组织开展健身跑、健步走、骑行、球类、太极拳、游泳、冰雪运动、广场舞、健身秧歌、保定铁球、空竹、踢毽、马拉松等健身活动。
层级履行核对
-/
def check_1191758c33a3_12 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "体育行政部门"), false, .duty, "推行全民健身实施计划，组织开展健身跑、健步走、骑行、球类、太极拳、游泳、冰雪运动、广场舞、健身秧歌、保定铁球、空竹、踢毽、马拉松等健身活动"⟩
theorem rule_1191758c33a3_12 (e : Evidence) :
    review check_1191758c33a3_12 e = .differentLevel ↔
    (e check_1191758c33a3_12).area = .yes ∧ ∃ k, (e check_1191758c33a3_12).category = some k ∧
      k ∉ check_1191758c33a3_12.named := other_level_iff check_1191758c33a3_12 e
example : tests check_1191758c33a3_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第十五条（节选）　市、县级人民政府及其有关部门应当在全民健身周加强全民健身宣传。
层级履行核对
-/
def check_1191758c33a3_15 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "在全民健身周加强全民健身宣传"⟩
theorem rule_1191758c33a3_15 (e : Evidence) :
    review check_1191758c33a3_15 e = .differentLevel ↔
    (e check_1191758c33a3_15).area = .yes ∧ ∃ k, (e check_1191758c33a3_15).category = some k ∧
      k ∉ check_1191758c33a3_15.named := other_level_iff check_1191758c33a3_15 e
example : tests check_1191758c33a3_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第四十二条（节选）　市、县级人民政府体育行政部门应当根据国家、省有关规定和本地实际，会同统计、教育、卫生健康等部门开展国民体质监测和全民健身活动状况调查，定期向社会公布监测和调查结果。
层级履行核对
-/
def check_1191758c33a3_42 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "体育行政部门"), false, .duty, "根据国家、省有关规定和本地实际，会同统计、教育、卫生健康等部门开展国民体质监测和全民健身活动状况调查，定期向社会公布监测和调查结果"⟩
theorem rule_1191758c33a3_42 (e : Evidence) :
    review check_1191758c33a3_42 e = .differentLevel ↔
    (e check_1191758c33a3_42).area = .yes ∧ ∃ k, (e check_1191758c33a3_42).category = some k ∧
      k ∉ check_1191758c33a3_42.named := other_level_iff check_1191758c33a3_42 e
example : tests check_1191758c33a3_42 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第二十四条（节选）　市、县级人民政府应当综合运用城市更新、乡村振兴等政策措施，逐步疏解与历史文化保护传承不相适应的功能业态，优化功能布局，保持适宜的人口密度与社会结构。
层级履行核对
-/
def check_58cdca8ade8f_24 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "综合运用城市更新、乡村振兴等政策措施，逐步疏解与历史文化保护传承不相适应的功能业态，优化功能布局，保持适宜的人口密度与社会结构"⟩
theorem rule_58cdca8ade8f_24 (e : Evidence) :
    review check_58cdca8ade8f_24 e = .differentLevel ↔
    (e check_58cdca8ade8f_24).area = .yes ∧ ∃ k, (e check_58cdca8ade8f_24).category = some k ∧
      k ∉ check_58cdca8ade8f_24.named := other_level_iff check_58cdca8ade8f_24 e
example : tests check_58cdca8ade8f_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第四十七条（节选）　市、县级人民政府应当搭建网络平台，丰富展示方式，以文字、视听、数字等多种形式展现保定文明的影响力、凝聚力和感召力，借助数字网络平台展示市域历史文化资源。
层级履行核对
-/
def check_58cdca8ade8f_47 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "搭建网络平台，丰富展示方式，以文字、视听、数字等多种形式展现保定文明的影响力、凝聚力和感召力，借助数字网络平台展示市域历史文化资源"⟩
theorem rule_58cdca8ade8f_47 (e : Evidence) :
    review check_58cdca8ade8f_47 e = .differentLevel ↔
    (e check_58cdca8ade8f_47).area = .yes ∧ ∃ k, (e check_58cdca8ade8f_47).category = some k ∧
      k ∉ check_58cdca8ade8f_47.named := other_level_iff check_58cdca8ade8f_47 e
example : tests check_58cdca8ade8f_47 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第二十三条（节选）　市、县级人民政府交通运输主管部门应当根据规模经营、适度竞争的原则，综合考虑企业的信用状况、运营方案、车辆设备状况、安全保障措施等因素，通过服务质量招投标的方式选择运营企业；
层级履行核对
-/
def check_5d78b5f33c4b_23 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "交通运输主管部门"), false, .duty, "根据规模经营、适度竞争的原则，综合考虑企业的信用状况、运营方案、车辆设备状况、安全保障措施等因素，通过服务质量招投标的方式选择运营企业"⟩
theorem rule_5d78b5f33c4b_23 (e : Evidence) :
    review check_5d78b5f33c4b_23 e = .differentLevel ↔
    (e check_5d78b5f33c4b_23).area = .yes ∧ ∃ k, (e check_5d78b5f33c4b_23).category = some k ∧
      k ∉ check_5d78b5f33c4b_23.named := other_level_iff check_5d78b5f33c4b_23 e
example : tests check_5d78b5f33c4b_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第三十一条（节选）　市、县级人民政府及有关部门应当完善城市公共汽车和电车客运的成品油价格补贴、新能源车辆购车补贴、充电站（桩）建设补贴等政策。
层级履行核对
-/
def check_5d78b5f33c4b_31 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "完善城市公共汽车和电车客运的成品油价格补贴、新能源车辆购车补贴、充电站（桩）建设补贴等政策"⟩
theorem rule_5d78b5f33c4b_31 (e : Evidence) :
    review check_5d78b5f33c4b_31 e = .differentLevel ↔
    (e check_5d78b5f33c4b_31).area = .yes ∧ ∃ k, (e check_5d78b5f33c4b_31).category = some k ∧
      k ∉ check_5d78b5f33c4b_31.named := other_level_iff check_5d78b5f33c4b_31 e
example : tests check_5d78b5f33c4b_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第二十七条（节选）　市、县级人民政府应当建立与城市空间承载能力、公众出行需求相适应的互联网租赁自行车投放机制，合理设定投放总量，引导企业合理有序投放车辆，维护良好城市秩序。
层级履行核对
-/
def check_85481e54e05b_27 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立与城市空间承载能力、公众出行需求相适应的互联网租赁自行车投放机制，合理设定投放总量，引导企业合理有序投放车辆，维护良好城市秩序"⟩
theorem rule_85481e54e05b_27 (e : Evidence) :
    review check_85481e54e05b_27 e = .differentLevel ↔
    (e check_85481e54e05b_27).area = .yes ∧ ∃ k, (e check_85481e54e05b_27).category = some k ∧
      k ∉ check_85481e54e05b_27.named := other_level_iff check_85481e54e05b_27 e
example : tests check_85481e54e05b_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第十四条（节选）　县级人民政府应当依据全市削减计划，按照公平、公正、公开的原则，将重点大气污染物排放年度和日的总量控制指标分解落实到有关排污单位。
层级履行核对
-/
def check_a1c784951de7_14 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], none, false, .duty, "依据全市削减计划，按照公平、公正、公开的原则，将重点大气污染物排放年度和日的总量控制指标分解落实到有关排污单位"⟩
theorem rule_a1c784951de7_14 (e : Evidence) :
    review check_a1c784951de7_14 e = .differentLevel ↔
    (e check_a1c784951de7_14).area = .yes ∧ ∃ k, (e check_a1c784951de7_14).category = some k ∧
      k ∉ check_a1c784951de7_14.named := other_level_iff check_a1c784951de7_14 e
example : tests check_a1c784951de7_14 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第二十三条（节选）　市、县级人民政府应当对煤炭经营场所统筹规划，合理布局，加强煤炭市场管理。
层级履行核对
-/
def check_a1c784951de7_23 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对煤炭经营场所统筹规划，合理布局，加强煤炭市场管理"⟩
theorem rule_a1c784951de7_23 (e : Evidence) :
    review check_a1c784951de7_23 e = .differentLevel ↔
    (e check_a1c784951de7_23).area = .yes ∧ ∃ k, (e check_a1c784951de7_23).category = some k ∧
      k ∉ check_a1c784951de7_23.named := other_level_iff check_a1c784951de7_23 e
example : tests check_a1c784951de7_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第三十四条（节选）　市、县级人民政府可以根据本市大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域。
层级权限核对
-/
def check_a1c784951de7_34 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .power, "根据本市大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域"⟩
theorem rule_a1c784951de7_34 (e : Evidence) :
    review check_a1c784951de7_34 e = .differentLevel ↔
    (e check_a1c784951de7_34).area = .yes ∧ ∃ k, (e check_a1c784951de7_34).category = some k ∧
      k ∉ check_a1c784951de7_34.named := other_level_iff check_a1c784951de7_34 e
example : tests check_a1c784951de7_34 =
    [.differentLevel, .empowered, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《保定市定窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
原文节选
第十九条（节选）　市人民政府应当向列入定窑文化资源保护名录的技艺代表人颁发证书，在同等条件下，将其作为认定或者推荐各级非物质文化遗产项目代表性传承人的优先人选。
层级履行核对
-/
def check_269d24d62c1c_19 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "向列入定窑文化资源保护名录的技艺代表人颁发证书，在同等条件下，将其作为认定或者推荐各级非物质文化遗产项目代表性传承人的优先人选"⟩
theorem rule_269d24d62c1c_19 (e : Evidence) :
    review check_269d24d62c1c_19 e = .differentLevel ↔
    (e check_269d24d62c1c_19).area = .yes ∧ ∃ k, (e check_269d24d62c1c_19).category = some k ∧
      k ∉ check_269d24d62c1c_19.named := other_level_iff check_269d24d62c1c_19 e
example : tests check_269d24d62c1c_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第八条（节选）　市、县（市、区）人民政府和有关部门应当畅通渠道，支持和引导人民团体、社会组织、企业事业单位等社会力量和公众参与诉求办理和社会治理。
层级履行核对
-/
def check_4ef4e43f5313_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "畅通渠道，支持和引导人民团体、社会组织、企业事业单位等社会力量和公众参与诉求办理和社会治理"⟩
theorem rule_4ef4e43f5313_8 (e : Evidence) :
    review check_4ef4e43f5313_8 e = .differentLevel ↔
    (e check_4ef4e43f5313_8).area = .yes ∧ ∃ k, (e check_4ef4e43f5313_8).category = some k ∧
      k ∉ check_4ef4e43f5313_8.named := other_level_iff check_4ef4e43f5313_8 e
example : tests check_4ef4e43f5313_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当聚焦诉求反映集中的高频次、共性问题，开展重点领域和区域治理；
层级履行核对
-/
def check_4ef4e43f5313_33 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "聚焦诉求反映集中的高频次、共性问题，开展重点领域和区域治理"⟩
theorem rule_4ef4e43f5313_33 (e : Evidence) :
    review check_4ef4e43f5313_33 e = .differentLevel ↔
    (e check_4ef4e43f5313_33).area = .yes ∧ ∃ k, (e check_4ef4e43f5313_33).category = some k ∧
      k ∉ check_4ef4e43f5313_33.named := other_level_iff check_4ef4e43f5313_33 e
example : tests check_4ef4e43f5313_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第二十三条（节选）　市、县级人民政府应当科学规划、合理布局、规范设置与文明行为促进工作有关的市政设施、无障碍设施、急救设施和公益宣传设施等。
层级履行核对
-/
def check_2d968b67fcb9_23 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "科学规划、合理布局、规范设置与文明行为促进工作有关的市政设施、无障碍设施、急救设施和公益宣传设施等"⟩
theorem rule_2d968b67fcb9_23 (e : Evidence) :
    review check_2d968b67fcb9_23 e = .differentLevel ↔
    (e check_2d968b67fcb9_23).area = .yes ∧ ∃ k, (e check_2d968b67fcb9_23).category = some k ∧
      k ∉ check_2d968b67fcb9_23.named := other_level_iff check_2d968b67fcb9_23 e
example : tests check_2d968b67fcb9_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第九条（节选）　市、县级人民政府应当采取措施倡导和鼓励简约适度、绿色低碳的生活方式和消费方式。
层级履行核对
-/
def check_78435a9a53f3_9 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采取措施倡导和鼓励简约适度、绿色低碳的生活方式和消费方式"⟩
theorem rule_78435a9a53f3_9 (e : Evidence) :
    review check_78435a9a53f3_9 e = .differentLevel ↔
    (e check_78435a9a53f3_9).area = .yes ∧ ∃ k, (e check_78435a9a53f3_9).category = some k ∧
      k ∉ check_78435a9a53f3_9.named := other_level_iff check_78435a9a53f3_9 e
example : tests check_78435a9a53f3_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第十八条（节选）　市、县级人民政府应当建立生态保护补偿制度，通过协商或者按照市场规则进行生态保护补偿。
层级履行核对
-/
def check_78435a9a53f3_18 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立生态保护补偿制度，通过协商或者按照市场规则进行生态保护补偿"⟩
theorem rule_78435a9a53f3_18 (e : Evidence) :
    review check_78435a9a53f3_18 e = .differentLevel ↔
    (e check_78435a9a53f3_18).area = .yes ∧ ∃ k, (e check_78435a9a53f3_18).category = some k ∧
      k ∉ check_78435a9a53f3_18.named := other_level_iff check_78435a9a53f3_18 e
example : tests check_78435a9a53f3_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第十九条（节选）　市、县级人民政府生态环境主管部门负责指导、监督从事生产和服务的单位做好清洁生产促进工作，推进生产和服务过程清洁化。
层级职责核对
-/
def check_78435a9a53f3_19 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "生态环境主管部门"), false, .assignment, "指导、监督从事生产和服务的单位做好清洁生产促进工作，推进生产和服务过程清洁化"⟩
theorem rule_78435a9a53f3_19 (e : Evidence) :
    review check_78435a9a53f3_19 e = .differentLevel ↔
    (e check_78435a9a53f3_19).area = .yes ∧ ∃ k, (e check_78435a9a53f3_19).category = some k ∧
      k ∉ check_78435a9a53f3_19.named := other_level_iff check_78435a9a53f3_19 e
example : tests check_78435a9a53f3_19 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第二十三条（节选）　市、县级人民政府负责制定集中式饮用水水源地保护区划，落实污染防治措施，保障供水安全。
层级职责核对
-/
def check_78435a9a53f3_23 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "制定集中式饮用水水源地保护区划，落实污染防治措施，保障供水安全"⟩
theorem rule_78435a9a53f3_23 (e : Evidence) :
    review check_78435a9a53f3_23 e = .differentLevel ↔
    (e check_78435a9a53f3_23).area = .yes ∧ ∃ k, (e check_78435a9a53f3_23).category = some k ∧
      k ∉ check_78435a9a53f3_23.named := other_level_iff check_78435a9a53f3_23 e
example : tests check_78435a9a53f3_23 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第三十四条（节选）　市、县级人民政府应当进行土壤环境质量状况调查，建立土壤监测调查评估制度和污染风险管控制度，划定土壤环境质量类别和土壤环境功能区，进行农用地环境安全分类管理与重点行业企业土壤治理与修复，保护和改善土壤环境质量，防范污染地块风险。
层级履行核对
-/
def check_78435a9a53f3_34 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "进行土壤环境质量状况调查，建立土壤监测调查评估制度和污染风险管控制度，划定土壤环境质量类别和土壤环境功能区，进行农用地环境安全分类管理与重点行业企业土壤治理与修复，保护和改善土壤环境质量，防范污染地块风险"⟩
theorem rule_78435a9a53f3_34 (e : Evidence) :
    review check_78435a9a53f3_34 e = .differentLevel ↔
    (e check_78435a9a53f3_34).area = .yes ∧ ∃ k, (e check_78435a9a53f3_34).category = some k ∧
      k ∉ check_78435a9a53f3_34.named := other_level_iff check_78435a9a53f3_34 e
example : tests check_78435a9a53f3_34 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第十一条（节选）　市、县级人民政府应当加强职业教育产教融合实习实训基地建设，组织行业主管部门、工会等群团组织、行业组织、企业等根据区域或者行业职业教育产教融合的需要建设高水平、专业化、开放共享的职业教育产教融合实习实训基地，为职业学校、职业培训机构开展实习实训和企业开展培训提供条件和支持。
层级履行核对
-/
def check_47a37fefe171_11 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强职业教育产教融合实习实训基地建设，组织行业主管部门、工会等群团组织、行业组织、企业等根据区域或者行业职业教育产教融合的需要建设高水平、专业化、开放共享的职业教育产教融合实习实训基地，为职业学校、职业培训机构开展实习实训和企业开展培训提供条件和支持"⟩
theorem rule_47a37fefe171_11 (e : Evidence) :
    review check_47a37fefe171_11 e = .differentLevel ↔
    (e check_47a37fefe171_11).area = .yes ∧ ∃ k, (e check_47a37fefe171_11).category = some k ∧
      k ∉ check_47a37fefe171_11.named := other_level_iff check_47a37fefe171_11 e
example : tests check_47a37fefe171_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第二十六条（节选）　市、县级人民政府应当创造公平就业环境，保障职业学校毕业生与普通学校毕业生就业的平等权益。
层级履行核对
-/
def check_47a37fefe171_26 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "创造公平就业环境，保障职业学校毕业生与普通学校毕业生就业的平等权益"⟩
theorem rule_47a37fefe171_26 (e : Evidence) :
    review check_47a37fefe171_26 e = .differentLevel ↔
    (e check_47a37fefe171_26).area = .yes ∧ ∃ k, (e check_47a37fefe171_26).category = some k ∧
      k ∉ check_47a37fefe171_26.named := other_level_iff check_47a37fefe171_26 e
example : tests check_47a37fefe171_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
