import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第十四条（节选）　市、县（市、区）人民政府应当利用本区域优势旅游资源，开发相关旅游项目和产品，打造本地旅游品牌。
层级履行核对
-/
def check_3a54d505a63c_14 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "利用本区域优势旅游资源，开发相关旅游项目和产品，打造本地旅游品牌"⟩
theorem rule_3a54d505a63c_14 (e : Evidence) :
    review check_3a54d505a63c_14 e = .differentLevel ↔
    (e check_3a54d505a63c_14).area = .yes ∧ ∃ k, (e check_3a54d505a63c_14).category = some k ∧
      k ∉ check_3a54d505a63c_14.named := other_level_iff check_3a54d505a63c_14 e
example : tests check_3a54d505a63c_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第十八条（节选）　市、县（市、区）人民政府应当因地制宜，结合传统体育、现代赛事、户外运动，积极打造体育旅游精品项目，推进体育旅游产业发展。
层级履行核对
-/
def check_3a54d505a63c_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "因地制宜，结合传统体育、现代赛事、户外运动，积极打造体育旅游精品项目，推进体育旅游产业发展"⟩
theorem rule_3a54d505a63c_18 (e : Evidence) :
    review check_3a54d505a63c_18 e = .differentLevel ↔
    (e check_3a54d505a63c_18).area = .yes ∧ ∃ k, (e check_3a54d505a63c_18).category = some k ∧
      k ∉ check_3a54d505a63c_18.named := other_level_iff check_3a54d505a63c_18 e
example : tests check_3a54d505a63c_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当规划建设休闲娱乐街区、特色美食街区、特色购物街区，培育和打造集休闲、娱乐、购物等功能于一体的特色街区品牌或者商圈品牌。
层级履行核对
-/
def check_3a54d505a63c_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "规划建设休闲娱乐街区、特色美食街区、特色购物街区，培育和打造集休闲、娱乐、购物等功能于一体的特色街区品牌或者商圈品牌"⟩
theorem rule_3a54d505a63c_23 (e : Evidence) :
    review check_3a54d505a63c_23 e = .differentLevel ↔
    (e check_3a54d505a63c_23).area = .yes ∧ ∃ k, (e check_3a54d505a63c_23).category = some k ∧
      k ∉ check_3a54d505a63c_23.named := other_level_iff check_3a54d505a63c_23 e
example : tests check_3a54d505a63c_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当鼓励和支持建设会议型酒店、度假型酒店、公寓型酒店、文化主题型酒店和生态型酒店等，满足旅游市场多样化需求。
层级履行核对
-/
def check_3a54d505a63c_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "鼓励和支持建设会议型酒店、度假型酒店、公寓型酒店、文化主题型酒店和生态型酒店等，满足旅游市场多样化需求"⟩
theorem rule_3a54d505a63c_25 (e : Evidence) :
    review check_3a54d505a63c_25 e = .differentLevel ↔
    (e check_3a54d505a63c_25).area = .yes ∧ ∃ k, (e check_3a54d505a63c_25).category = some k ∧
      k ∉ check_3a54d505a63c_25.named := other_level_iff check_3a54d505a63c_25 e
example : tests check_3a54d505a63c_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当依托智慧旅游平台，逐步提高全域旅游的公共服务、系统营销、监管监测的信息化、智慧化水平。
层级履行核对
-/
def check_3a54d505a63c_38 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依托智慧旅游平台，逐步提高全域旅游的公共服务、系统营销、监管监测的信息化、智慧化水平"⟩
theorem rule_3a54d505a63c_38 (e : Evidence) :
    review check_3a54d505a63c_38 e = .differentLevel ↔
    (e check_3a54d505a63c_38).area = .yes ∧ ∃ k, (e check_3a54d505a63c_38).category = some k ∧
      k ∉ check_3a54d505a63c_38.named := other_level_iff check_3a54d505a63c_38 e
example : tests check_3a54d505a63c_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第五条（节选）　市、县（市、区）人民政府住房和城乡建设部门负责组织历史文化街区和历史建筑的普查调查、申报认定、名录管理、保护规划编制等工作，对历史建筑和历史文化街区内的建筑物、构筑物以及其他设施的结构安全等进行监督管理。
层级职责核对
-/
def check_341b2698eb44_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "住房和城乡建设部门"), false, .assignment, "组织历史文化街区和历史建筑的普查调查、申报认定、名录管理、保护规划编制等工作，对历史建筑和历史文化街区内的建筑物、构筑物以及其他设施的结构安全等进行监督管理"⟩
theorem rule_341b2698eb44_5 (e : Evidence) :
    review check_341b2698eb44_5 e = .differentLevel ↔
    (e check_341b2698eb44_5).area = .yes ∧ ∃ k, (e check_341b2698eb44_5).category = some k ∧
      k ∉ check_341b2698eb44_5.named := other_level_iff check_341b2698eb44_5 e
example : tests check_341b2698eb44_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文节选
第八条（节选）　县（市、区）人民政府应当发展乡镇（街道）区域养老服务中心或者为老服务综合体，推进社区养老服务站点建设和农村互助养老服务设施建设，整合社区综合服务设施、社会公共服务设施、社会福利设施等现有设施，统筹各类资源为居家老年人提供托养、康复护理、膳食供应等养老服务，开展适合老年人的文化娱乐、体育健身、交流互助等活动。
层级履行核对
-/
def check_ee41caa27c41_8 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "发展乡镇（街道）区域养老服务中心或者为老服务综合体，推进社区养老服务站点建设和农村互助养老服务设施建设，整合社区综合服务设施、社会公共服务设施、社会福利设施等现有设施，统筹各类资源为居家老年人提供托养、康复护理、膳食供应等养老服务，开展适合老年人的文化娱乐、体育健身、交流互助等活动"⟩
theorem rule_ee41caa27c41_8 (e : Evidence) :
    review check_ee41caa27c41_8 e = .differentLevel ↔
    (e check_ee41caa27c41_8).area = .yes ∧ ∃ k, (e check_ee41caa27c41_8).category = some k ∧
      k ∉ check_ee41caa27c41_8.named := other_level_iff check_ee41caa27c41_8 e
example : tests check_ee41caa27c41_8 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文节选
第十六条（节选）　市、县（市、区）人民政府应当以满足居家生活照料、起居行动、康复护理等需求为重点，采取政府补贴、引导企业参与等方式，为纳入分散特困供养、城乡低保对象等经济困难的失能、高龄、残疾等老年人家庭，实施无障碍设施改造、居家适老化改造、家庭养老床位建设。
层级履行核对
-/
def check_ee41caa27c41_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "以满足居家生活照料、起居行动、康复护理等需求为重点，采取政府补贴、引导企业参与等方式，为纳入分散特困供养、城乡低保对象等经济困难的失能、高龄、残疾等老年人家庭，实施无障碍设施改造、居家适老化改造、家庭养老床位建设"⟩
theorem rule_ee41caa27c41_16 (e : Evidence) :
    review check_ee41caa27c41_16 e = .differentLevel ↔
    (e check_ee41caa27c41_16).area = .yes ∧ ∃ k, (e check_ee41caa27c41_16).category = some k ∧
      k ∉ check_ee41caa27c41_16.named := other_level_iff check_ee41caa27c41_16 e
example : tests check_ee41caa27c41_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第二十条（节选）　市人民政府可以根据大气环境质量状况，划定禁止使用高排放非道路移动机械的区域，并向社会公告。
层级权限核对
-/
def check_3e0acf13b01c_20 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据大气环境质量状况，划定禁止使用高排放非道路移动机械的区域，并向社会公告"⟩
theorem rule_3e0acf13b01c_20 (e : Evidence) :
    review check_3e0acf13b01c_20 e = .differentLevel ↔
    (e check_3e0acf13b01c_20).area = .yes ∧ ∃ k, (e check_3e0acf13b01c_20).category = some k ∧
      k ∉ check_3e0acf13b01c_20.named := other_level_iff check_3e0acf13b01c_20 e
example : tests check_3e0acf13b01c_20 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第二十四条（节选）　市、县（区）人民政府应当保证贫困、边远的民族地区学校教职工编制的基本需求。
层级履行核对
-/
def check_e5cc2164df2d_24 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "保证贫困、边远的民族地区学校教职工编制的基本需求"⟩
theorem rule_e5cc2164df2d_24 (e : Evidence) :
    review check_e5cc2164df2d_24 e = .differentLevel ↔
    (e check_e5cc2164df2d_24).area = .yes ∧ ∃ k, (e check_e5cc2164df2d_24).category = some k ∧
      k ∉ check_e5cc2164df2d_24.named := other_level_iff check_e5cc2164df2d_24 e
example : tests check_e5cc2164df2d_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文节选
第六条（节选）　市、县人民政府应当规划建设应急气源储备基地，提高燃气应急保障能力。
层级履行核对
-/
def check_03e98c852a3e_6 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "规划建设应急气源储备基地，提高燃气应急保障能力"⟩
theorem rule_03e98c852a3e_6 (e : Evidence) :
    review check_03e98c852a3e_6 e = .differentLevel ↔
    (e check_03e98c852a3e_6).area = .yes ∧ ∃ k, (e check_03e98c852a3e_6).category = some k ∧
      k ∉ check_03e98c852a3e_6.named := other_level_iff check_03e98c852a3e_6 e
example : tests check_03e98c852a3e_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当将健康融入各项政策，把全生命周期健康管理理念贯穿城市规划、建设、管理全过程各环节，对人民政府及其有关部门拟定的重大政策、重大规划和重大项目按照国家有关规定开展健康影响评估，推动健康城市建设。
层级履行核对
-/
def check_5c3f6b84805c_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将健康融入各项政策，把全生命周期健康管理理念贯穿城市规划、建设、管理全过程各环节，对人民政府及其有关部门拟定的重大政策、重大规划和重大项目按照国家有关规定开展健康影响评估，推动健康城市建设"⟩
theorem rule_5c3f6b84805c_24 (e : Evidence) :
    review check_5c3f6b84805c_24 e = .differentLevel ↔
    (e check_5c3f6b84805c_24).area = .yes ∧ ∃ k, (e check_5c3f6b84805c_24).category = some k ∧
      k ∉ check_5c3f6b84805c_24.named := other_level_iff check_5c3f6b84805c_24 e
example : tests check_5c3f6b84805c_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第十条（节选）　市、县（市、区）人民政府应当构建以企业为主力军、各类创新主体紧密合作、创新要素有序流动、创新生态持续优化的科技创新体系，围绕当前科技前沿和区域发展需求，鼓励和支持企业联合高等院校、科研院所等其他创新主体开展科技创新活动。
层级履行核对
-/
def check_2148dbf131d9_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "构建以企业为主力军、各类创新主体紧密合作、创新要素有序流动、创新生态持续优化的科技创新体系，围绕当前科技前沿和区域发展需求，鼓励和支持企业联合高等院校、科研院所等其他创新主体开展科技创新活动"⟩
theorem rule_2148dbf131d9_10 (e : Evidence) :
    review check_2148dbf131d9_10 e = .differentLevel ↔
    (e check_2148dbf131d9_10).area = .yes ∧ ∃ k, (e check_2148dbf131d9_10).category = some k ∧
      k ∉ check_2148dbf131d9_10.named := other_level_iff check_2148dbf131d9_10 e
example : tests check_2148dbf131d9_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第十三条（节选）　市、县（市、区）人民政府应当大力发展以攻克关键共性技术、推进工艺创新、加快科技成果转化、培育新兴产业集群、支撑产业创新发展为主要功能的新型研发机构，采取运营经费补贴、财政资金股权投资等方式给予支持。
层级履行核对
-/
def check_2148dbf131d9_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "大力发展以攻克关键共性技术、推进工艺创新、加快科技成果转化、培育新兴产业集群、支撑产业创新发展为主要功能的新型研发机构，采取运营经费补贴、财政资金股权投资等方式给予支持"⟩
theorem rule_2148dbf131d9_13 (e : Evidence) :
    review check_2148dbf131d9_13 e = .differentLevel ↔
    (e check_2148dbf131d9_13).area = .yes ∧ ∃ k, (e check_2148dbf131d9_13).category = some k ∧
      k ∉ check_2148dbf131d9_13.named := other_level_iff check_2148dbf131d9_13 e
example : tests check_2148dbf131d9_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第十八条（节选）　市人民政府应当围绕重大工程建设、重大平台应用、数字政府建设、数字社会治理、数字产业发展、传统产业升级、新兴产业培育、人才效能提升等重要领域，搭建科技创新需求和成果转化应用场景，发布应用场景创新清单，举办应用场景供需对接会等活动，促进各行业上下游产业链以及产业链之间需求融合对接，增加新技术新产品市场机会，促进新技术、新产品、新业态在本地落地、转化、发展。
层级履行核对
-/
def check_2148dbf131d9_18 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "围绕重大工程建设、重大平台应用、数字政府建设、数字社会治理、数字产业发展、传统产业升级、新兴产业培育、人才效能提升等重要领域，搭建科技创新需求和成果转化应用场景，发布应用场景创新清单，举办应用场景供需对接会等活动，促进各行业上下游产业链以及产业链之间需求融合对接，增加新技术新产品市场机会，促进新技术、新产品、新业态在本地落地、转化、发展"⟩
theorem rule_2148dbf131d9_18 (e : Evidence) :
    review check_2148dbf131d9_18 e = .differentLevel ↔
    (e check_2148dbf131d9_18).area = .yes ∧ ∃ k, (e check_2148dbf131d9_18).category = some k ∧
      k ∉ check_2148dbf131d9_18.named := other_level_iff check_2148dbf131d9_18 e
example : tests check_2148dbf131d9_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第二十条（节选）　市、县（市、区）人民政府应当持续推动科技与金融深度融合，加大金融资源用于促进科技创新、先进制造、绿色发展的投入，大力支持实施创新驱动发展战略。
层级履行核对
-/
def check_2148dbf131d9_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "持续推动科技与金融深度融合，加大金融资源用于促进科技创新、先进制造、绿色发展的投入，大力支持实施创新驱动发展战略"⟩
theorem rule_2148dbf131d9_20 (e : Evidence) :
    review check_2148dbf131d9_20 e = .differentLevel ↔
    (e check_2148dbf131d9_20).area = .yes ∧ ∃ k, (e check_2148dbf131d9_20).category = some k ∧
      k ∉ check_2148dbf131d9_20.named := other_level_iff check_2148dbf131d9_20 e
example : tests check_2148dbf131d9_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第四条（节选）　市人民政府负责统筹推进邕江滨水区域规划、建设和管理，建立工作协调机制，研究解决重大问题，指导和监督邕江滨水区域各项工作。
层级职责核对
-/
def check_720546f42490_4 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "统筹推进邕江滨水区域规划、建设和管理，建立工作协调机制，研究解决重大问题，指导和监督邕江滨水区域各项工作"⟩
theorem rule_720546f42490_4 (e : Evidence) :
    review check_720546f42490_4 e = .differentLevel ↔
    (e check_720546f42490_4).area = .yes ∧ ∃ k, (e check_720546f42490_4).category = some k ∧
      k ∉ check_720546f42490_4.named := other_level_iff check_720546f42490_4 e
example : tests check_720546f42490_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第十五条（节选）　市、县（区）人民政府应当在本市行政区域内的汇入郁江干流的主要内河划定生态功能保护区，建立健全流域水环境生态保护补偿机制，增加生态保护补偿资金的投入。
层级履行核对
-/
def check_04302eb74247_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在本市行政区域内的汇入郁江干流的主要内河划定生态功能保护区，建立健全流域水环境生态保护补偿机制，增加生态保护补偿资金的投入"⟩
theorem rule_04302eb74247_15 (e : Evidence) :
    review check_04302eb74247_15 e = .differentLevel ↔
    (e check_04302eb74247_15).area = .yes ∧ ∃ k, (e check_04302eb74247_15).category = some k ∧
      k ∉ check_04302eb74247_15.named := other_level_iff check_04302eb74247_15 e
example : tests check_04302eb74247_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第四条（节选）　市、县（区）人民政府应当制定并组织实施本行政区域饮用水水源保护规划、具体措施和饮用水水源污染事故处理应急预案，将饮用水水源保护工作纳入国民经济与社会发展规划和城乡建设总体规划。
层级履行核对
-/
def check_0c6ee43ad832_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "制定并组织实施本行政区域饮用水水源保护规划、具体措施和饮用水水源污染事故处理应急预案，将饮用水水源保护工作纳入国民经济与社会发展规划和城乡建设总体规划"⟩
theorem rule_0c6ee43ad832_4 (e : Evidence) :
    review check_0c6ee43ad832_4 e = .differentLevel ↔
    (e check_0c6ee43ad832_4).area = .yes ∧ ∃ k, (e check_0c6ee43ad832_4).category = some k ∧
      k ∉ check_0c6ee43ad832_4.named := other_level_iff check_0c6ee43ad832_4 e
example : tests check_0c6ee43ad832_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
