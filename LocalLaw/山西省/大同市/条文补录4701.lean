import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第六条（节选）　市、县（区）人民政府应当对在农村公路养护管理工作中做出突出贡献的单位和个人给予表彰和奖励。
层级履行核对
-/
def check_fdc9dd0261d6_6 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对在农村公路养护管理工作中做出突出贡献的单位和个人给予表彰和奖励"⟩
theorem rule_fdc9dd0261d6_6 (e : Evidence) :
    review check_fdc9dd0261d6_6 e = .differentLevel ↔
    (e check_fdc9dd0261d6_6).area = .yes ∧ ∃ k, (e check_fdc9dd0261d6_6).category = some k ∧
      k ∉ check_fdc9dd0261d6_6.named := other_level_iff check_fdc9dd0261d6_6 e
example : tests check_fdc9dd0261d6_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第七条（节选）　市、县（区）人民政府应当保障排水与污水处理设施新增建设用地需求。
层级履行核对
-/
def check_81893798a640_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "保障排水与污水处理设施新增建设用地需求"⟩
theorem rule_81893798a640_7 (e : Evidence) :
    review check_81893798a640_7 e = .differentLevel ↔
    (e check_81893798a640_7).area = .yes ∧ ∃ k, (e check_81893798a640_7).category = some k ∧
      k ∉ check_81893798a640_7.named := other_level_iff check_81893798a640_7 e
example : tests check_81893798a640_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第四条（节选）　市、县（区）人民政府应当对本行政区域的大气环境质量负责，将大气污染防治工作纳入国民经济和社会发展规划，加大财政投入，创新管理模式，调整政策导向，依托科技进步，通过优化产业结构、能源结构、城市空间布局等，有效改善大气环境质量。
层级履行核对
-/
def check_6937638dab03_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对本行政区域的大气环境质量负责，将大气污染防治工作纳入国民经济和社会发展规划，加大财政投入，创新管理模式，调整政策导向，依托科技进步，通过优化产业结构、能源结构、城市空间布局等，有效改善大气环境质量"⟩
theorem rule_6937638dab03_4 (e : Evidence) :
    review check_6937638dab03_4 e = .differentLevel ↔
    (e check_6937638dab03_4).area = .yes ∧ ∃ k, (e check_6937638dab03_4).category = some k ∧
      k ∉ check_6937638dab03_4.named := other_level_iff check_6937638dab03_4 e
example : tests check_6937638dab03_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第十三条（节选）　市人民政府应当按照省人民政府的规定，控制或者削减本市的重点大气污染物排放总量，在综合考虑大气环境容量等因素的基础上，将重点大气污染物排放总量控制指标分解到县（区）人民政府，再由县（区）人民政府分解到各排污单位。
层级履行核对
-/
def check_6937638dab03_13 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "按照省人民政府的规定，控制或者削减本市的重点大气污染物排放总量，在综合考虑大气环境容量等因素的基础上，将重点大气污染物排放总量控制指标分解到县（区）人民政府，再由县（区）人民政府分解到各排污单位"⟩
theorem rule_6937638dab03_13 (e : Evidence) :
    review check_6937638dab03_13 e = .differentLevel ↔
    (e check_6937638dab03_13).area = .yes ∧ ∃ k, (e check_6937638dab03_13).category = some k ∧
      k ∉ check_6937638dab03_13.named := other_level_iff check_6937638dab03_13 e
example : tests check_6937638dab03_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第十二条（节选）　市、县（区）人民政府水行政主管部门应当利用地下水位监测系统，对本辖区内地下水实行水量、水位控制管理，严格限制地下水开采量。
层级履行核对
-/
def check_d55b51104188_12 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "水行政主管部门"), false, .duty, "利用地下水位监测系统，对本辖区内地下水实行水量、水位控制管理，严格限制地下水开采量"⟩
theorem rule_d55b51104188_12 (e : Evidence) :
    review check_d55b51104188_12 e = .differentLevel ↔
    (e check_d55b51104188_12).area = .yes ∧ ∃ k, (e check_d55b51104188_12).category = some k ∧
      k ∉ check_d55b51104188_12.named := other_level_iff check_d55b51104188_12 e
example : tests check_d55b51104188_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第六条（节选）　市、县人民政府应当对发展散装水泥和预拌混凝土事业做出显著贡献的单位及个人给予表彰或奖励。
层级履行核对
-/
def check_7eb7bb3d4109_6 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "对发展散装水泥和预拌混凝土事业做出显著贡献的单位及个人给予表彰或奖励"⟩
theorem rule_7eb7bb3d4109_6 (e : Evidence) :
    review check_7eb7bb3d4109_6 e = .differentLevel ↔
    (e check_7eb7bb3d4109_6).area = .yes ∧ ∃ k, (e check_7eb7bb3d4109_6).category = some k ∧
      k ∉ check_7eb7bb3d4109_6.named := other_level_iff check_7eb7bb3d4109_6 e
example : tests check_7eb7bb3d4109_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第三十五条（节选）　市、县（区）人民政府应当对景区、景点现有不符合旅游资源保护规划，破坏旅游环境，损害旅游景观的旅游服务设施，采取有效措施，依法责令搬迁或者限期拆除。
层级履行核对
-/
def check_6749ea80942f_35 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对景区、景点现有不符合旅游资源保护规划，破坏旅游环境，损害旅游景观的旅游服务设施，采取有效措施，依法责令搬迁或者限期拆除"⟩
theorem rule_6749ea80942f_35 (e : Evidence) :
    review check_6749ea80942f_35 e = .differentLevel ↔
    (e check_6749ea80942f_35).area = .yes ∧ ∃ k, (e check_6749ea80942f_35).category = some k ∧
      k ∉ check_6749ea80942f_35.named := other_level_iff check_6749ea80942f_35 e
example : tests check_6749ea80942f_35 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第十条（节选）　市、县（区）人民政府应当按照新标准、新要求，以物联网开放体系架构、城市开放信息平台、城市运行指挥中心、网络空间安全体系为重点，构建泛在先进、安全可靠的智慧城市基础设施体系，推进城际互联互通和信息共享，形成开放共享的智慧城市体系架构。
层级履行核对
-/
def check_e5835f755be7_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "按照新标准、新要求，以物联网开放体系架构、城市开放信息平台、城市运行指挥中心、网络空间安全体系为重点，构建泛在先进、安全可靠的智慧城市基础设施体系，推进城际互联互通和信息共享，形成开放共享的智慧城市体系架构"⟩
theorem rule_e5835f755be7_10 (e : Evidence) :
    review check_e5835f755be7_10 e = .differentLevel ↔
    (e check_e5835f755be7_10).area = .yes ∧ ∃ k, (e check_e5835f755be7_10).category = some k ∧
      k ∉ check_e5835f755be7_10.named := other_level_iff check_e5835f755be7_10 e
example : tests check_e5835f755be7_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第十一条（节选）　市、县（区）人民政府应当整合和提升既有基础网络，完善时空信息基础设施，加速基础网络建设，提升网速，扩大覆盖，加速建设光网城市、无线城市，推进电子政务网与互联网、物联网之间多网融合，打造共性基础一张网，为城市服务治理精准感知、信息系统互联互通、惠民服务无处不在提供支撑。
层级履行核对
-/
def check_e5835f755be7_11 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "整合和提升既有基础网络，完善时空信息基础设施，加速基础网络建设，提升网速，扩大覆盖，加速建设光网城市、无线城市，推进电子政务网与互联网、物联网之间多网融合，打造共性基础一张网，为城市服务治理精准感知、信息系统互联互通、惠民服务无处不在提供支撑"⟩
theorem rule_e5835f755be7_11 (e : Evidence) :
    review check_e5835f755be7_11 e = .differentLevel ↔
    (e check_e5835f755be7_11).area = .yes ∧ ∃ k, (e check_e5835f755be7_11).category = some k ∧
      k ∉ check_e5835f755be7_11.named := other_level_iff check_e5835f755be7_11 e
example : tests check_e5835f755be7_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第十二条（节选）　市、县（区）人民政府应当整合各类共性平台，汇集各级各类信息、数据、应用，构建智慧城市通用功能平台；
层级履行核对
-/
def check_e5835f755be7_12 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "整合各类共性平台，汇集各级各类信息、数据、应用，构建智慧城市通用功能平台"⟩
theorem rule_e5835f755be7_12 (e : Evidence) :
    review check_e5835f755be7_12 e = .differentLevel ↔
    (e check_e5835f755be7_12).area = .yes ∧ ∃ k, (e check_e5835f755be7_12).category = some k ∧
      k ∉ check_e5835f755be7_12.named := other_level_iff check_e5835f755be7_12 e
example : tests check_e5835f755be7_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第十三条（节选）　市、县（区）人民政府应当加快智慧城市时空信息云平台建设，以地理空间框架为基础，叠加各部门、各行业信息资源，汇集物联网、互联网信息资源，建设智慧城市大数据中心，将各类信息数据总和、过滤、存储，依托城市开放信息平台向社会开放。
层级履行核对
-/
def check_e5835f755be7_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加快智慧城市时空信息云平台建设，以地理空间框架为基础，叠加各部门、各行业信息资源，汇集物联网、互联网信息资源，建设智慧城市大数据中心，将各类信息数据总和、过滤、存储，依托城市开放信息平台向社会开放"⟩
theorem rule_e5835f755be7_13 (e : Evidence) :
    review check_e5835f755be7_13 e = .differentLevel ↔
    (e check_e5835f755be7_13).area = .yes ∧ ∃ k, (e check_e5835f755be7_13).category = some k ∧
      k ∉ check_e5835f755be7_13.named := other_level_iff check_e5835f755be7_13 e
example : tests check_e5835f755be7_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第二十一条（节选）　市、县（区）人民政府应当整合民生领域的各类服务平台，构建统一全面、普惠便民的智慧民生服务体系，建立一站式便民服务平台，向市场和社会提供全程、全时、全位的信息服务。
层级履行核对
-/
def check_e5835f755be7_21 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "整合民生领域的各类服务平台，构建统一全面、普惠便民的智慧民生服务体系，建立一站式便民服务平台，向市场和社会提供全程、全时、全位的信息服务"⟩
theorem rule_e5835f755be7_21 (e : Evidence) :
    review check_e5835f755be7_21 e = .differentLevel ↔
    (e check_e5835f755be7_21).area = .yes ∧ ∃ k, (e check_e5835f755be7_21).category = some k ∧
      k ∉ check_e5835f755be7_21.named := other_level_iff check_e5835f755be7_21 e
example : tests check_e5835f755be7_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第二十二条（节选）　市、县（区）人民政府应当推广市民一卡通和城市APP应用，集成公交、金融、缴费等公共服务卡的多项应用，实现一卡通用和一号通用。
层级履行核对
-/
def check_e5835f755be7_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "推广市民一卡通和城市APP应用，集成公交、金融、缴费等公共服务卡的多项应用，实现一卡通用和一号通用"⟩
theorem rule_e5835f755be7_22 (e : Evidence) :
    review check_e5835f755be7_22 e = .differentLevel ↔
    (e check_e5835f755be7_22).area = .yes ∧ ∃ k, (e check_e5835f755be7_22).category = some k ∧
      k ∉ check_e5835f755be7_22.named := other_level_iff check_e5835f755be7_22 e
example : tests check_e5835f755be7_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第二十三条（节选）　市、县（区）人民政府应当利用物联网、云计算、大数据、移动互联网等新一代信息技术的集成应用，推进智慧物业服务、电子商务服务、智慧养老服务、智慧居家服务等智慧应用，构建设施智能、服务便捷、管理精细、环境宜居的智慧化社区，为社区居民提供一个安全、舒适、便利的现代化、智慧化生活环境。
层级履行核对
-/
def check_e5835f755be7_23 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "利用物联网、云计算、大数据、移动互联网等新一代信息技术的集成应用，推进智慧物业服务、电子商务服务、智慧养老服务、智慧居家服务等智慧应用，构建设施智能、服务便捷、管理精细、环境宜居的智慧化社区，为社区居民提供一个安全、舒适、便利的现代化、智慧化生活环境"⟩
theorem rule_e5835f755be7_23 (e : Evidence) :
    review check_e5835f755be7_23 e = .differentLevel ↔
    (e check_e5835f755be7_23).area = .yes ∧ ∃ k, (e check_e5835f755be7_23).category = some k ∧
      k ∉ check_e5835f755be7_23.named := other_level_iff check_e5835f755be7_23 e
example : tests check_e5835f755be7_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第三十一条（节选）　市、县（区）人民政府应当加快以政务、营商、社会、司法等领域为主体的社会信用体系建设，推进各类信用信息平台互联共享，建立统一的信用平台，为改善经济社会运行环境提供保障。
层级履行核对
-/
def check_e5835f755be7_31 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加快以政务、营商、社会、司法等领域为主体的社会信用体系建设，推进各类信用信息平台互联共享，建立统一的信用平台，为改善经济社会运行环境提供保障"⟩
theorem rule_e5835f755be7_31 (e : Evidence) :
    review check_e5835f755be7_31 e = .differentLevel ↔
    (e check_e5835f755be7_31).area = .yes ∧ ∃ k, (e check_e5835f755be7_31).category = some k ∧
      k ∉ check_e5835f755be7_31.named := other_level_iff check_e5835f755be7_31 e
example : tests check_e5835f755be7_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第四十二条（节选）　市、县（区）人民政府应当整合产业数据信息、政策数据信息、资源数据信息，打造一站式招商平台，实现精准招商，吸引埠外资本投资大同经济、文化、社会、生态建设。
层级履行核对
-/
def check_e5835f755be7_42 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "整合产业数据信息、政策数据信息、资源数据信息，打造一站式招商平台，实现精准招商，吸引埠外资本投资大同经济、文化、社会、生态建设"⟩
theorem rule_e5835f755be7_42 (e : Evidence) :
    review check_e5835f755be7_42 e = .differentLevel ↔
    (e check_e5835f755be7_42).area = .yes ∧ ∃ k, (e check_e5835f755be7_42).category = some k ∧
      k ∉ check_e5835f755be7_42.named := other_level_iff check_e5835f755be7_42 e
example : tests check_e5835f755be7_42 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第五条（节选）　市、县（区）人民政府及其有关部门应当通过报刊、广播、电视、网络等媒体，做好海绵城市建设的宣传和推广。
层级履行核对
-/
def check_f1fbfd5b9a98_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "通过报刊、广播、电视、网络等媒体，做好海绵城市建设的宣传和推广"⟩
theorem rule_f1fbfd5b9a98_5 (e : Evidence) :
    review check_f1fbfd5b9a98_5 e = .differentLevel ↔
    (e check_f1fbfd5b9a98_5).area = .yes ∧ ∃ k, (e check_f1fbfd5b9a98_5).category = some k ∧
      k ∉ check_f1fbfd5b9a98_5.named := other_level_iff check_f1fbfd5b9a98_5 e
example : tests check_f1fbfd5b9a98_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文节选
第十七条（节选）　市、县（区）人民政府应当坚持自然恢复为主、自然恢复和人工修复相结合的原则，按照国家和省有关规定组织对生态功能退化的湿地开展修复工作。
层级履行核对
-/
def check_cf50ac249548_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "坚持自然恢复为主、自然恢复和人工修复相结合的原则，按照国家和省有关规定组织对生态功能退化的湿地开展修复工作"⟩
theorem rule_cf50ac249548_17 (e : Evidence) :
    review check_cf50ac249548_17 e = .differentLevel ↔
    (e check_cf50ac249548_17).area = .yes ∧ ∃ k, (e check_cf50ac249548_17).category = some k ∧
      k ∉ check_cf50ac249548_17.named := other_level_iff check_cf50ac249548_17 e
example : tests check_cf50ac249548_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第九条（节选）　市、县（区）人民政府应当对在勘查、开发利用和保护煤炭资源方面成绩显著的单位和个人给予奖励。
层级履行核对
-/
def check_a58592d3c24a_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对在勘查、开发利用和保护煤炭资源方面成绩显著的单位和个人给予奖励"⟩
theorem rule_a58592d3c24a_9 (e : Evidence) :
    review check_a58592d3c24a_9 e = .differentLevel ↔
    (e check_a58592d3c24a_9).area = .yes ∧ ∃ k, (e check_a58592d3c24a_9).category = some k ∧
      k ∉ check_a58592d3c24a_9.named := other_level_iff check_a58592d3c24a_9 e
example : tests check_a58592d3c24a_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第八条（节选）　市、县（区）人民政府应当调整能源结构，根据燃煤总量控制目标，制定燃煤削减和总量控制计划，逐步降低燃煤在一次能源消费中的比重，减少煤炭在生产、加工、储运、销售、使用过程中大气污染物的排放。
层级履行核对
-/
def check_712ad7bfcee8_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "调整能源结构，根据燃煤总量控制目标，制定燃煤削减和总量控制计划，逐步降低燃煤在一次能源消费中的比重，减少煤炭在生产、加工、储运、销售、使用过程中大气污染物的排放"⟩
theorem rule_712ad7bfcee8_8 (e : Evidence) :
    review check_712ad7bfcee8_8 e = .differentLevel ↔
    (e check_712ad7bfcee8_8).area = .yes ∧ ∃ k, (e check_712ad7bfcee8_8).category = some k ∧
      k ∉ check_712ad7bfcee8_8.named := other_level_iff check_712ad7bfcee8_8 e
example : tests check_712ad7bfcee8_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第十三条（节选）　市、县（区）人民政府应当保障生活垃圾处理设施建设用地。
层级履行核对
-/
def check_08e395906c66_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "保障生活垃圾处理设施建设用地"⟩
theorem rule_08e395906c66_13 (e : Evidence) :
    review check_08e395906c66_13 e = .differentLevel ↔
    (e check_08e395906c66_13).area = .yes ∧ ∃ k, (e check_08e395906c66_13).category = some k ∧
      k ∉ check_08e395906c66_13.named := other_level_iff check_08e395906c66_13 e
example : tests check_08e395906c66_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第十八条（节选）　市人民政府市容环境卫生主管部门负责制定公布城乡生活垃圾具体分类目录和投放规范，指导城乡居民分类投放垃圾。
层级职责核对
-/
def check_08e395906c66_18 : Rule :=
  ⟨"市人民政府", [.city], (some "市容环境卫生主管部门"), false, .assignment, "制定公布城乡生活垃圾具体分类目录和投放规范，指导城乡居民分类投放垃圾"⟩
theorem rule_08e395906c66_18 (e : Evidence) :
    review check_08e395906c66_18 e = .differentLevel ↔
    (e check_08e395906c66_18).area = .yes ∧ ∃ k, (e check_08e395906c66_18).category = some k ∧
      k ∉ check_08e395906c66_18.named := other_level_iff check_08e395906c66_18 e
example : tests check_08e395906c66_18 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第十五条（节选）　市、县（区）人民政府应当建立行政问责制度，对因故意或者过失，不履行法定职责或者不正确履行法定职责，影响行政管理秩序和执法效率，或者损害行政管理相对人合法权益的行政执法机关主要负责人实施责任追究。
层级履行核对
-/
def check_5fe93e8bc769_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建立行政问责制度，对因故意或者过失，不履行法定职责或者不正确履行法定职责，影响行政管理秩序和执法效率，或者损害行政管理相对人合法权益的行政执法机关主要负责人实施责任追究"⟩
theorem rule_5fe93e8bc769_15 (e : Evidence) :
    review check_5fe93e8bc769_15 e = .differentLevel ↔
    (e check_5fe93e8bc769_15).area = .yes ∧ ∃ k, (e check_5fe93e8bc769_15).category = some k ∧
      k ∉ check_5fe93e8bc769_15.named := other_level_iff check_5fe93e8bc769_15 e
example : tests check_5fe93e8bc769_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文节选
第六条（节选）　市、县（区）人民政府应当对在饮用水水源保护工作中做出显著成绩的单位和个人给予表彰和奖励。
层级履行核对
-/
def check_c27d2bfe9133_6 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对在饮用水水源保护工作中做出显著成绩的单位和个人给予表彰和奖励"⟩
theorem rule_c27d2bfe9133_6 (e : Evidence) :
    review check_c27d2bfe9133_6 e = .differentLevel ↔
    (e check_c27d2bfe9133_6).area = .yes ∧ ∃ k, (e check_c27d2bfe9133_6).category = some k ∧
      k ∉ check_c27d2bfe9133_6.named := other_level_iff check_c27d2bfe9133_6 e
example : tests check_c27d2bfe9133_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文节选
第十一条（节选）　市、县（区）人民政府应当在已划定的饮用水水源保护区的边界设定明确的界碑或者界桩，设置明显的警示标志，禁止任何单位和个人擅自改变、移动或者损毁。
层级履行核对
-/
def check_c27d2bfe9133_11 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在已划定的饮用水水源保护区的边界设定明确的界碑或者界桩，设置明显的警示标志，禁止任何单位和个人擅自改变、移动或者损毁"⟩
theorem rule_c27d2bfe9133_11 (e : Evidence) :
    review check_c27d2bfe9133_11 e = .differentLevel ↔
    (e check_c27d2bfe9133_11).area = .yes ∧ ∃ k, (e check_c27d2bfe9133_11).category = some k ∧
      k ∉ check_c27d2bfe9133_11.named := other_level_iff check_c27d2bfe9133_11 e
example : tests check_c27d2bfe9133_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
