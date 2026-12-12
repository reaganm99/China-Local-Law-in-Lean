import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第二十六条（节选）　县级以上人民政府市场监督管理部门可以聘请第三方机构或者具有相关专业知识的人员，对与价格违法行为有关的问题进行鉴定、评估或者论证。
层级权限核对
-/
def check_5ab207dc2548_26 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "市场监督管理部门"), false, .power, "聘请第三方机构或者具有相关专业知识的人员，对与价格违法行为有关的问题进行鉴定、评估或者论证"⟩
theorem rule_5ab207dc2548_26 (e : Evidence) :
    review check_5ab207dc2548_26 e = .differentLevel ↔
    (e check_5ab207dc2548_26).area = .yes ∧ ∃ k, (e check_5ab207dc2548_26).category = some k ∧
      k ∉ check_5ab207dc2548_26.named := other_level_iff check_5ab207dc2548_26 e
example : tests check_5ab207dc2548_26 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第六十四条（节选）　省人民政府有关部门应当围绕试点事项，着眼产业发展和企业服务，创新支持政策，优化服务保障，加强业务指导。
层级履行核对
-/
def check_7582db11e014_64 : Rule :=
  ⟨"省人民政府", [.province], (some "有关部门"), false, .duty, "围绕试点事项，着眼产业发展和企业服务，创新支持政策，优化服务保障，加强业务指导"⟩
theorem rule_7582db11e014_64 (e : Evidence) :
    review check_7582db11e014_64 e = .differentLevel ↔
    (e check_7582db11e014_64).area = .yes ∧ ∃ k, (e check_7582db11e014_64).category = some k ∧
      k ∉ check_7582db11e014_64.named := other_level_iff check_7582db11e014_64 e
example : tests check_7582db11e014_64 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第四十七条（节选）　县级以上人民政府及其相关部门应当加强茶文化宣传、普及，引导媒体开设茶频道、茶专刊、茶专栏，鼓励茶文化进社区、进校园、进企业、进家庭等，营造茶文化浓厚氛围；
层级履行核对
-/
def check_0bfba7b0e29b_47 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "相关部门"), true, .duty, "加强茶文化宣传、普及，引导媒体开设茶频道、茶专刊、茶专栏，鼓励茶文化进社区、进校园、进企业、进家庭等，营造茶文化浓厚氛围"⟩
theorem rule_0bfba7b0e29b_47 (e : Evidence) :
    review check_0bfba7b0e29b_47 e = .differentLevel ↔
    (e check_0bfba7b0e29b_47).area = .yes ∧ ∃ k, (e check_0bfba7b0e29b_47).category = some k ∧
      k ∉ check_0bfba7b0e29b_47.named := other_level_iff check_0bfba7b0e29b_47 e
example : tests check_0bfba7b0e29b_47 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第五条（节选）　省人民政府司法行政部门负责本省行政区域内司法鉴定活动的监督管理，依法履行司法鉴定机构和司法鉴定人的登记、名册编制、公告等管理工作。
层级职责核对
-/
def check_f750bbe7913a_5 : Rule :=
  ⟨"省人民政府", [.province], (some "司法行政部门"), false, .assignment, "本省行政区域内司法鉴定活动的监督管理，依法履行司法鉴定机构和司法鉴定人的登记、名册编制、公告等管理工作"⟩
theorem rule_f750bbe7913a_5 (e : Evidence) :
    review check_f750bbe7913a_5 e = .differentLevel ↔
    (e check_f750bbe7913a_5).area = .yes ∧ ∃ k, (e check_f750bbe7913a_5).category = some k ∧
      k ∉ check_f750bbe7913a_5.named := other_level_iff check_f750bbe7913a_5 e
example : tests check_f750bbe7913a_5 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第四十条（节选）　省、设区的市人民政府司法行政部门应当建立健全随机抽取检查对象、随机选派检查人员的司法鉴定抽查机制，抽查情况以及查处结果及时向社会公布。
层级履行核对
-/
def check_f750bbe7913a_40 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], (some "司法行政部门"), false, .duty, "建立健全随机抽取检查对象、随机选派检查人员的司法鉴定抽查机制，抽查情况以及查处结果及时向社会公布"⟩
theorem rule_f750bbe7913a_40 (e : Evidence) :
    review check_f750bbe7913a_40 e = .differentLevel ↔
    (e check_f750bbe7913a_40).area = .yes ∧ ∃ k, (e check_f750bbe7913a_40).category = some k ∧
      k ∉ check_f750bbe7913a_40.named := other_level_iff check_f750bbe7913a_40 e
example : tests check_f750bbe7913a_40 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第十六条（节选）　市、县人民政府应当按照公开、公平、公正的原则，通过招标、竞争性谈判等竞争方式，依法选择管道燃气特许经营者。
层级履行核对
-/
def check_5a97323663a8_16 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "按照公开、公平、公正的原则，通过招标、竞争性谈判等竞争方式，依法选择管道燃气特许经营者"⟩
theorem rule_5a97323663a8_16 (e : Evidence) :
    review check_5a97323663a8_16 e = .differentLevel ↔
    (e check_5a97323663a8_16).area = .yes ∧ ∃ k, (e check_5a97323663a8_16).category = some k ∧
      k ∉ check_5a97323663a8_16.named := other_level_iff check_5a97323663a8_16 e
example : tests check_5a97323663a8_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第十一条（节选）　省、设区的市人民政府数据资源主管部门应当依托江淮大数据中心总平台或者子平台，统筹建设本行政区域公共数据共享交换平台、开放平台。
层级履行核对
-/
def check_c9e07fee6bf6_11 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], (some "数据资源主管部门"), false, .duty, "依托江淮大数据中心总平台或者子平台，统筹建设本行政区域公共数据共享交换平台、开放平台"⟩
theorem rule_c9e07fee6bf6_11 (e : Evidence) :
    review check_c9e07fee6bf6_11 e = .differentLevel ↔
    (e check_c9e07fee6bf6_11).area = .yes ∧ ∃ k, (e check_c9e07fee6bf6_11).category = some k ∧
      k ∉ check_c9e07fee6bf6_11.named := other_level_iff check_c9e07fee6bf6_11 e
example : tests check_c9e07fee6bf6_11 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第二十三条（节选）　省、设区的市人民政府应当应用大数据赋能城市治理，统筹建设城市大脑，提升智能感知、数据处理、分析研判、协同指挥和科学治理水平，推动城市管理和服务数字化、智能化、智慧化。
层级履行核对
-/
def check_c9e07fee6bf6_23 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "应用大数据赋能城市治理，统筹建设城市大脑，提升智能感知、数据处理、分析研判、协同指挥和科学治理水平，推动城市管理和服务数字化、智能化、智慧化"⟩
theorem rule_c9e07fee6bf6_23 (e : Evidence) :
    review check_c9e07fee6bf6_23 e = .differentLevel ↔
    (e check_c9e07fee6bf6_23).area = .yes ∧ ∃ k, (e check_c9e07fee6bf6_23).category = some k ∧
      k ∉ check_c9e07fee6bf6_23.named := other_level_iff check_c9e07fee6bf6_23 e
example : tests check_c9e07fee6bf6_23 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第三十条（节选）　县级人民政府教育行政部门应当对幼儿园实行职业准入制度的情况进行监督和检查。
层级履行核对
-/
def check_4a2203e96636_30 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], (some "教育行政部门"), false, .duty, "对幼儿园实行职业准入制度的情况进行监督和检查"⟩
theorem rule_4a2203e96636_30 (e : Evidence) :
    review check_4a2203e96636_30 e = .differentLevel ↔
    (e check_4a2203e96636_30).area = .yes ∧ ∃ k, (e check_4a2203e96636_30).category = some k ∧
      k ∉ check_4a2203e96636_30.named := other_level_iff check_4a2203e96636_30 e
example : tests check_4a2203e96636_30 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第十六条（节选）　县级人民政府教育行政部门应当对学区内学校重大事项的决策和管理实施监督检查。
层级履行核对
-/
def check_32660792da83_16 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], (some "教育行政部门"), false, .duty, "对学区内学校重大事项的决策和管理实施监督检查"⟩
theorem rule_32660792da83_16 (e : Evidence) :
    review check_32660792da83_16 e = .differentLevel ↔
    (e check_32660792da83_16).area = .yes ∧ ∃ k, (e check_32660792da83_16).category = some k ∧
      k ∉ check_32660792da83_16.named := other_level_iff check_32660792da83_16 e
example : tests check_32660792da83_16 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第二十四条（节选）　省人民政府体育行政部门应当优化竞技体育项目结构和布局，持续强化优势项目，大力扶持基础项目，挖掘和培育新兴项目。
层级履行核对
-/
def check_e178674ad6ff_24 : Rule :=
  ⟨"省人民政府", [.province], (some "体育行政部门"), false, .duty, "优化竞技体育项目结构和布局，持续强化优势项目，大力扶持基础项目，挖掘和培育新兴项目"⟩
theorem rule_e178674ad6ff_24 (e : Evidence) :
    review check_e178674ad6ff_24 e = .differentLevel ↔
    (e check_e178674ad6ff_24).area = .yes ∧ ∃ k, (e check_e178674ad6ff_24).category = some k ∧
      k ∉ check_e178674ad6ff_24.named := other_level_iff check_e178674ad6ff_24 e
example : tests check_e178674ad6ff_24 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第三十九条（节选）　省、设区的市人民政府标准化主管部门应当跟踪检查地方标准制定项目计划的执行情况，对有关部门开展地方标准评估、复审等情况进行指导。
层级履行核对
-/
def check_bf4738d333a2_39 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], (some "标准化主管部门"), false, .duty, "跟踪检查地方标准制定项目计划的执行情况，对有关部门开展地方标准评估、复审等情况进行指导"⟩
theorem rule_bf4738d333a2_39 (e : Evidence) :
    review check_bf4738d333a2_39 e = .differentLevel ↔
    (e check_bf4738d333a2_39).area = .yes ∧ ∃ k, (e check_bf4738d333a2_39).category = some k ∧
      k ∉ check_bf4738d333a2_39.named := other_level_iff check_bf4738d333a2_39 e
example : tests check_bf4738d333a2_39 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文节选
第二十七条（节选）　县级以上人民政府应当落实财政、税收、金融、保险、土地、用电、物流等粮食产业支持政策，支持粮食加工企业实施技术改造和设备更新，打造食品和饲料产业集群，推进粮食初加工、精深加工、综合利用加工协调发展，促进粮食适度加工和副产品综合利用，增加绿色、优质、营养粮食加工产品供给，延伸产业链，提升价值链，提高粮食综合生产效益。
层级履行核对
-/
def check_6af9ac4b316a_27 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "落实财政、税收、金融、保险、土地、用电、物流等粮食产业支持政策，支持粮食加工企业实施技术改造和设备更新，打造食品和饲料产业集群，推进粮食初加工、精深加工、综合利用加工协调发展，促进粮食适度加工和副产品综合利用，增加绿色、优质、营养粮食加工产品供给，延伸产业链，提升价值链，提高粮食综合生产效益"⟩
theorem rule_6af9ac4b316a_27 (e : Evidence) :
    review check_6af9ac4b316a_27 e = .differentLevel ↔
    (e check_6af9ac4b316a_27).area = .yes ∧ ∃ k, (e check_6af9ac4b316a_27).category = some k ∧
      k ∉ check_6af9ac4b316a_27.named := other_level_iff check_6af9ac4b316a_27 e
example : tests check_6af9ac4b316a_27 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第四十三条（节选）　县级以上人民政府应当把养老服务人才培养纳入人才培养规划，鼓励和支持高等院校、中等职业学校和职业培训机构设置养老护理、养老服务与管理、康复等相关专业或者培训项目，支持养老服务机构依托有关院校共建产教融合实训基地；
层级履行核对
-/
def check_c7d8836680aa_43 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "把养老服务人才培养纳入人才培养规划，鼓励和支持高等院校、中等职业学校和职业培训机构设置养老护理、养老服务与管理、康复等相关专业或者培训项目，支持养老服务机构依托有关院校共建产教融合实训基地"⟩
theorem rule_c7d8836680aa_43 (e : Evidence) :
    review check_c7d8836680aa_43 e = .differentLevel ↔
    (e check_c7d8836680aa_43).area = .yes ∧ ∃ k, (e check_c7d8836680aa_43).category = some k ∧
      k ∉ check_c7d8836680aa_43.named := other_level_iff check_c7d8836680aa_43 e
example : tests check_c7d8836680aa_43 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文节选
第三十一条（节选）　省人民政府应当制定本省职业学校生均经费标准或者公用经费标准。
层级履行核对
-/
def check_43547675e9f6_31 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "制定本省职业学校生均经费标准或者公用经费标准"⟩
theorem rule_43547675e9f6_31 (e : Evidence) :
    review check_43547675e9f6_31 e = .differentLevel ↔
    (e check_43547675e9f6_31).area = .yes ∧ ∃ k, (e check_43547675e9f6_31).category = some k ∧
      k ∉ check_43547675e9f6_31.named := other_level_iff check_43547675e9f6_31 e
example : tests check_43547675e9f6_31 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第十六条（节选）　县级以上人民政府应当按照国家产业政策和技术政策，及时发布鼓励、限制和禁止项目的目录，优化产业结构。
层级履行核对
-/
def check_0eb8de38e23c_16 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "按照国家产业政策和技术政策，及时发布鼓励、限制和禁止项目的目录，优化产业结构"⟩
theorem rule_0eb8de38e23c_16 (e : Evidence) :
    review check_0eb8de38e23c_16 e = .differentLevel ↔
    (e check_0eb8de38e23c_16).area = .yes ∧ ∃ k, (e check_0eb8de38e23c_16).category = some k ∧
      k ∉ check_0eb8de38e23c_16.named := other_level_iff check_0eb8de38e23c_16 e
example : tests check_0eb8de38e23c_16 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第三十六条（节选）　市、县（区）人民政府应当有计划地建设城市污水集中处理设施，对城市污水进行集中处理，并按照国家规定向排污者收取污水处理费。
层级履行核对
-/
def check_e721475e534e_36 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "有计划地建设城市污水集中处理设施，对城市污水进行集中处理，并按照国家规定向排污者收取污水处理费"⟩
theorem rule_e721475e534e_36 (e : Evidence) :
    review check_e721475e534e_36 e = .differentLevel ↔
    (e check_e721475e534e_36).area = .yes ∧ ∃ k, (e check_e721475e534e_36).category = some k ∧
      k ∉ check_e721475e534e_36.named := other_level_iff check_e721475e534e_36 e
example : tests check_e721475e534e_36 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第十四条（节选）　省、设区的市人民政府应当在工程立项到竣工验收和公共设施接入服务等全过程，分类分阶段优化建设工程审批流程，简化审批手续，提高审批效能。
层级履行核对
-/
def check_7e4076edc1b0_14 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "在工程立项到竣工验收和公共设施接入服务等全过程，分类分阶段优化建设工程审批流程，简化审批手续，提高审批效能"⟩
theorem rule_7e4076edc1b0_14 (e : Evidence) :
    review check_7e4076edc1b0_14 e = .differentLevel ↔
    (e check_7e4076edc1b0_14).area = .yes ∧ ∃ k, (e check_7e4076edc1b0_14).category = some k ∧
      k ∉ check_7e4076edc1b0_14.named := other_level_iff check_7e4076edc1b0_14 e
example : tests check_7e4076edc1b0_14 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第三十九条（节选）　省人民政府生态环境主管部门应当规划和设置水环境质量监测点，在引江济淮工程输水干线及其主要支流入河口、跨设区的市行政区域交界断面设立水质自动监测设施，运用信息化等先进手段对所在地水体水质进行监测。
层级履行核对
-/
def check_69948308459d_39 : Rule :=
  ⟨"省人民政府", [.province], (some "生态环境主管部门"), false, .duty, "规划和设置水环境质量监测点，在引江济淮工程输水干线及其主要支流入河口、跨设区的市行政区域交界断面设立水质自动监测设施，运用信息化等先进手段对所在地水体水质进行监测"⟩
theorem rule_69948308459d_39 (e : Evidence) :
    review check_69948308459d_39 e = .differentLevel ↔
    (e check_69948308459d_39).area = .yes ∧ ∃ k, (e check_69948308459d_39).category = some k ∧
      k ∉ check_69948308459d_39.named := other_level_iff check_69948308459d_39 e
example : tests check_69948308459d_39 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第四十七条（节选）　县级以上人民政府应当依托12345政务服务便民热线建立未成年人保护热线，及时受理、转介侵犯未成年人合法权益的投诉、举报；
层级履行核对
-/
def check_c64f875be52e_47 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "依托12345政务服务便民热线建立未成年人保护热线，及时受理、转介侵犯未成年人合法权益的投诉、举报"⟩
theorem rule_c64f875be52e_47 (e : Evidence) :
    review check_c64f875be52e_47 e = .differentLevel ↔
    (e check_c64f875be52e_47).area = .yes ∧ ∃ k, (e check_c64f875be52e_47).category = some k ∧
      k ∉ check_c64f875be52e_47.named := other_level_iff check_c64f875be52e_47 e
example : tests check_c64f875be52e_47 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第八条（节选）　县级以上人民政府司法行政部门负责法治宣传教育日常工作，履行制定并组织实施法治宣传教育规划和年度计划，协调、指导、检查法治宣传教育工作，总结推广法治宣传教育经验等职责。
层级职责核对
-/
def check_2c3c4f340eb3_8 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "司法行政部门"), false, .assignment, "法治宣传教育日常工作，履行制定并组织实施法治宣传教育规划和年度计划，协调、指导、检查法治宣传教育工作，总结推广法治宣传教育经验等职责"⟩
theorem rule_2c3c4f340eb3_8 (e : Evidence) :
    review check_2c3c4f340eb3_8 e = .differentLevel ↔
    (e check_2c3c4f340eb3_8).area = .yes ∧ ∃ k, (e check_2c3c4f340eb3_8).category = some k ∧
      k ∉ check_2c3c4f340eb3_8.named := other_level_iff check_2c3c4f340eb3_8 e
example : tests check_2c3c4f340eb3_8 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第四条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内测绘地理信息工作的统一监督管理，其他有关部门按照职责分工负责本部门有关的测绘地理信息工作。
层级职责核对
-/
def check_90df118e1e40_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "自然资源主管部门"), false, .assignment, "本行政区域内测绘地理信息工作的统一监督管理，其他有关部门按照职责分工负责本部门有关的测绘地理信息工作"⟩
theorem rule_90df118e1e40_4 (e : Evidence) :
    review check_90df118e1e40_4 e = .differentLevel ↔
    (e check_90df118e1e40_4).area = .yes ∧ ∃ k, (e check_90df118e1e40_4).category = some k ∧
      k ∉ check_90df118e1e40_4.named := other_level_iff check_90df118e1e40_4 e
example : tests check_90df118e1e40_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第四十五条（节选）　县级以上人民政府应当为消费者权益保护委员会办事机构配备必要人员；
层级履行核对
-/
def check_eb3019d1c5c5_45 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "为消费者权益保护委员会办事机构配备必要人员"⟩
theorem rule_eb3019d1c5c5_45 (e : Evidence) :
    review check_eb3019d1c5c5_45 e = .differentLevel ↔
    (e check_eb3019d1c5c5_45).area = .yes ∧ ∃ k, (e check_eb3019d1c5c5_45).category = some k ∧
      k ∉ check_eb3019d1c5c5_45.named := other_level_iff check_eb3019d1c5c5_45 e
example : tests check_eb3019d1c5c5_45 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第四条（节选）　县级以上人民政府负责统筹协调本行政区域内老年教育工作，把老年教育纳入国民经济和社会发展规划以及教育事业发展规划，建立健全老年教育管理制度，将政府举办的老年教育机构经费纳入同级财政预算，并拓宽老年教育经费投入渠道。
层级职责核对
-/
def check_43e4e6395104_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "统筹协调本行政区域内老年教育工作，把老年教育纳入国民经济和社会发展规划以及教育事业发展规划，建立健全老年教育管理制度，将政府举办的老年教育机构经费纳入同级财政预算，并拓宽老年教育经费投入渠道"⟩
theorem rule_43e4e6395104_4 (e : Evidence) :
    review check_43e4e6395104_4 e = .differentLevel ↔
    (e check_43e4e6395104_4).area = .yes ∧ ∃ k, (e check_43e4e6395104_4).category = some k ∧
      k ∉ check_43e4e6395104_4.named := other_level_iff check_43e4e6395104_4 e
example : tests check_43e4e6395104_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第十五条（节选）　市、县人民政府城镇供水行政部门应当对年用水量在五十万立方米以上的用水单位建立用水档案，根据用水定额安排用水量。
层级履行核对
-/
def check_bbd6fd231906_15 : Rule :=
  ⟨"市、县人民政府", [.city, .county], (some "城镇供水行政部门"), false, .duty, "对年用水量在五十万立方米以上的用水单位建立用水档案，根据用水定额安排用水量"⟩
theorem rule_bbd6fd231906_15 (e : Evidence) :
    review check_bbd6fd231906_15 e = .differentLevel ↔
    (e check_bbd6fd231906_15).area = .yes ∧ ∃ k, (e check_bbd6fd231906_15).category = some k ∧
      k ∉ check_bbd6fd231906_15.named := other_level_iff check_bbd6fd231906_15 e
example : tests check_bbd6fd231906_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第六条（节选）　省、设区的市人民政府应当将节能目标分解落实，明确下一级政府、有关部门、重点用能单位责任。
层级履行核对
-/
def check_2b082d3eb167_6 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "将节能目标分解落实，明确下一级政府、有关部门、重点用能单位责任"⟩
theorem rule_2b082d3eb167_6 (e : Evidence) :
    review check_2b082d3eb167_6 e = .differentLevel ↔
    (e check_2b082d3eb167_6).area = .yes ∧ ∃ k, (e check_2b082d3eb167_6).category = some k ∧
      k ∉ check_2b082d3eb167_6.named := other_level_iff check_2b082d3eb167_6 e
example : tests check_2b082d3eb167_6 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第十条（节选）　省和设区的市人民政府文化主管部门应当建立由较高学术水平专家组成的代表性项目评审专家库。
层级履行核对
-/
def check_68013b865e6c_10 : Rule :=
  ⟨"省和设区的市人民政府", [.province, .dividedCity], (some "文化主管部门"), false, .duty, "建立由较高学术水平专家组成的代表性项目评审专家库"⟩
theorem rule_68013b865e6c_10 (e : Evidence) :
    review check_68013b865e6c_10 e = .differentLevel ↔
    (e check_68013b865e6c_10).area = .yes ∧ ∃ k, (e check_68013b865e6c_10).category = some k ∧
      k ∉ check_68013b865e6c_10.named := other_level_iff check_68013b865e6c_10 e
example : tests check_68013b865e6c_10 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第五十二条（节选）　设区的市人民政府食品安全监督管理部门应当制定禁止食品小作坊生产加工的食品目录和禁止食品摊贩经营的食品目录，向社会公布，并根据食品安全监督抽检结果、食品安全风险评估结果和食品安全状况等进行调整。
层级履行核对
-/
def check_fc44524b33ec_52 : Rule :=
  ⟨"设区的市人民政府", [.dividedCity], (some "食品安全监督管理部门"), false, .duty, "制定禁止食品小作坊生产加工的食品目录和禁止食品摊贩经营的食品目录，向社会公布，并根据食品安全监督抽检结果、食品安全风险评估结果和食品安全状况等进行调整"⟩
theorem rule_fc44524b33ec_52 (e : Evidence) :
    review check_fc44524b33ec_52 e = .differentLevel ↔
    (e check_fc44524b33ec_52).area = .yes ∧ ∃ k, (e check_fc44524b33ec_52).category = some k ∧
      k ∉ check_fc44524b33ec_52.named := other_level_iff check_fc44524b33ec_52 e
example : tests check_fc44524b33ec_52 =
    [.differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
