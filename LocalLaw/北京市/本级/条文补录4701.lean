import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第三十一条（节选）　市人民政府应当不断加大科技资金的投入；
层级履行核对
-/
def check_735b9808b856_31 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "不断加大科技资金的投入"⟩
theorem rule_735b9808b856_31 (e : Evidence) :
    review check_735b9808b856_31 e = .differentLevel ↔
    (e check_735b9808b856_31).area = .yes ∧ ∃ k, (e check_735b9808b856_31).category = some k ∧
      k ∉ check_735b9808b856_31.named := other_level_iff check_735b9808b856_31 e
example : tests check_735b9808b856_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第五十五条（节选）　市和区、县人民政府及有关部门应当通过多种方式，主动公开对示范区建设所采取的支持措施的适用范围、标准和条件、申请程序以及其他相关信息，方便组织和个人查询。
层级履行核对
-/
def check_735b9808b856_55 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "通过多种方式，主动公开对示范区建设所采取的支持措施的适用范围、标准和条件、申请程序以及其他相关信息，方便组织和个人查询"⟩
theorem rule_735b9808b856_55 (e : Evidence) :
    review check_735b9808b856_55 e = .differentLevel ↔
    (e check_735b9808b856_55).area = .yes ∧ ∃ k, (e check_735b9808b856_55).category = some k ∧
      k ∉ check_735b9808b856_55.named := other_level_iff check_735b9808b856_55 e
example : tests check_735b9808b856_55 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第五十六条（节选）　市和区、县人民政府及有关部门应当加强与协会等社会组织的沟通协调，支持社会组织参与相关政策、规划、计划的起草和拟订，归集、反映行业动态或者成员诉求，反馈相关政策实施情况。
层级履行核对
-/
def check_735b9808b856_56 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "加强与协会等社会组织的沟通协调，支持社会组织参与相关政策、规划、计划的起草和拟订，归集、反映行业动态或者成员诉求，反馈相关政策实施情况"⟩
theorem rule_735b9808b856_56 (e : Evidence) :
    review check_735b9808b856_56 e = .differentLevel ↔
    (e check_735b9808b856_56).area = .yes ∧ ∃ k, (e check_735b9808b856_56).category = some k ∧
      k ∉ check_735b9808b856_56.named := other_level_iff check_735b9808b856_56 e
example : tests check_735b9808b856_56 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第六十条（节选）　市和区、县人民政府及有关部门应当为示范区内的组织和个人开展国际经济技术交流与合作提供便利，支持企业在境外开展生产、研发、服务、投资等跨国经营活动。
层级履行核对
-/
def check_735b9808b856_60 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "为示范区内的组织和个人开展国际经济技术交流与合作提供便利，支持企业在境外开展生产、研发、服务、投资等跨国经营活动"⟩
theorem rule_735b9808b856_60 (e : Evidence) :
    review check_735b9808b856_60 e = .differentLevel ↔
    (e check_735b9808b856_60).area = .yes ∧ ∃ k, (e check_735b9808b856_60).category = some k ∧
      k ∉ check_735b9808b856_60.named := other_level_iff check_735b9808b856_60 e
example : tests check_735b9808b856_60 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第五条（节选）　市人民政府负责历史文化名城保护工作，将北京历史文化名城保护纳入本市国民经济和社会发展规划、计划，统筹安排保护资金，完善体制机制和政策保障，推进世界遗产申报和历史文化名城保护与发展。
层级职责核对
-/
def check_dfbd274d6aa0_5 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "历史文化名城保护工作，将北京历史文化名城保护纳入本市国民经济和社会发展规划、计划，统筹安排保护资金，完善体制机制和政策保障，推进世界遗产申报和历史文化名城保护与发展"⟩
theorem rule_dfbd274d6aa0_5 (e : Evidence) :
    review check_dfbd274d6aa0_5 e = .differentLevel ↔
    (e check_dfbd274d6aa0_5).area = .yes ∧ ∃ k, (e check_dfbd274d6aa0_5).category = some k ∧
      k ∉ check_dfbd274d6aa0_5.named := other_level_iff check_dfbd274d6aa0_5 e
example : tests check_dfbd274d6aa0_5 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第六十五条（节选）　市、区人民政府应当贯彻总体国家安全观，建立科技安全风险监测预警工作机制，加强科技安全治理，强化重点产业供应链和关键信息基础设施安全保障，防范和化解科技领域重大风险。
层级履行核对
-/
def check_a06ed38236a5_65 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "贯彻总体国家安全观，建立科技安全风险监测预警工作机制，加强科技安全治理，强化重点产业供应链和关键信息基础设施安全保障，防范和化解科技领域重大风险"⟩
theorem rule_a06ed38236a5_65 (e : Evidence) :
    review check_a06ed38236a5_65 e = .differentLevel ↔
    (e check_a06ed38236a5_65).area = .yes ∧ ∃ k, (e check_a06ed38236a5_65).category = some k ∧
      k ∉ check_a06ed38236a5_65.named := other_level_iff check_a06ed38236a5_65 e
example : tests check_a06ed38236a5_65 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第十条（节选）　市、区人民政府及有关部门应当支持个人、法人或者其他组织依法投资创办中小企业，为中小企业创造公平的市场竞争环境和平等的市场准入条件。
层级履行核对
-/
def check_6c2c6488da41_10 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "支持个人、法人或者其他组织依法投资创办中小企业，为中小企业创造公平的市场竞争环境和平等的市场准入条件"⟩
theorem rule_6c2c6488da41_10 (e : Evidence) :
    review check_6c2c6488da41_10 e = .differentLevel ↔
    (e check_6c2c6488da41_10).area = .yes ∧ ∃ k, (e check_6c2c6488da41_10).category = some k ∧
      k ∉ check_6c2c6488da41_10.named := other_level_iff check_6c2c6488da41_10 e
example : tests check_6c2c6488da41_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第三十一条（节选）　市、区人民政府应当逐步提高科学技术经费的财政投入总体水平，统筹安排财政资金，支持开展科技成果转化相关工作，促进重大科技成果在本市落地转化。
层级履行核对
-/
def check_832c2986d018_31 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "逐步提高科学技术经费的财政投入总体水平，统筹安排财政资金，支持开展科技成果转化相关工作，促进重大科技成果在本市落地转化"⟩
theorem rule_832c2986d018_31 (e : Evidence) :
    review check_832c2986d018_31 e = .differentLevel ↔
    (e check_832c2986d018_31).area = .yes ∧ ∃ k, (e check_832c2986d018_31).category = some k ∧
      k ∉ check_832c2986d018_31.named := other_level_iff check_832c2986d018_31 e
example : tests check_832c2986d018_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第十三条（节选）　市、区人民政府应当按照均衡配置、严格预留、规模适当、功能优先、经济适用、节能环保的原则，结合经济和社会发展水平、人口状况、环境条件、文化特色，合理确定公共文化设施种类、数量、规模和布局，统筹规划、建设公共文化设施，形成覆盖城乡的公共文化设施网络。
层级履行核对
-/
def check_70b7445c1a91_13 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "按照均衡配置、严格预留、规模适当、功能优先、经济适用、节能环保的原则，结合经济和社会发展水平、人口状况、环境条件、文化特色，合理确定公共文化设施种类、数量、规模和布局，统筹规划、建设公共文化设施，形成覆盖城乡的公共文化设施网络"⟩
theorem rule_70b7445c1a91_13 (e : Evidence) :
    review check_70b7445c1a91_13 e = .differentLevel ↔
    (e check_70b7445c1a91_13).area = .yes ∧ ∃ k, (e check_70b7445c1a91_13).category = some k ∧
      k ∉ check_70b7445c1a91_13.named := other_level_iff check_70b7445c1a91_13 e
example : tests check_70b7445c1a91_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第九条（节选）　市人民政府应当根据国家基本养老服务清单，结合本市经济社会发展水平和不同年龄、不同身体状况、不同经济状况老年人的养老需求，制定、公布、适时调整本市基本养老服务清单，分类明确服务对象、内容、标准；
层级履行核对
-/
def check_a5d1e412c3da_9 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "根据国家基本养老服务清单，结合本市经济社会发展水平和不同年龄、不同身体状况、不同经济状况老年人的养老需求，制定、公布、适时调整本市基本养老服务清单，分类明确服务对象、内容、标准"⟩
theorem rule_a5d1e412c3da_9 (e : Evidence) :
    review check_a5d1e412c3da_9 e = .differentLevel ↔
    (e check_a5d1e412c3da_9).area = .yes ∧ ∃ k, (e check_a5d1e412c3da_9).category = some k ∧
      k ∉ check_a5d1e412c3da_9.named := other_level_iff check_a5d1e412c3da_9 e
example : tests check_a5d1e412c3da_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第十三条（节选）　市、区人民政府应当健全完善养老服务产业发展扶持政策，规范养老服务市场秩序，支持各类市场主体参与养老服务，丰富养老服务产品，满足多层次、多样化养老服务需求。
层级履行核对
-/
def check_a5d1e412c3da_13 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "健全完善养老服务产业发展扶持政策，规范养老服务市场秩序，支持各类市场主体参与养老服务，丰富养老服务产品，满足多层次、多样化养老服务需求"⟩
theorem rule_a5d1e412c3da_13 (e : Evidence) :
    review check_a5d1e412c3da_13 e = .differentLevel ↔
    (e check_a5d1e412c3da_13).area = .yes ∧ ∃ k, (e check_a5d1e412c3da_13).category = some k ∧
      k ∉ check_a5d1e412c3da_13.named := other_level_iff check_a5d1e412c3da_13 e
example : tests check_a5d1e412c3da_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第二十六条（节选）　区人民政府应当综合考虑辖区内老年人口分布、助餐服务需求等因素，依托养老服务中心、养老服务站、养老机构内部食堂、餐饮企业等建设养老助餐点，按照运营规范和服务标准为老年人提供助餐服务。
层级履行核对
-/
def check_a5d1e412c3da_26 : Rule :=
  ⟨"区人民政府", [.district], none, false, .duty, "综合考虑辖区内老年人口分布、助餐服务需求等因素，依托养老服务中心、养老服务站、养老机构内部食堂、餐饮企业等建设养老助餐点，按照运营规范和服务标准为老年人提供助餐服务"⟩
theorem rule_a5d1e412c3da_26 (e : Evidence) :
    review check_a5d1e412c3da_26 e = .differentLevel ↔
    (e check_a5d1e412c3da_26).area = .yes ∧ ∃ k, (e check_a5d1e412c3da_26).category = some k ∧
      k ∉ check_a5d1e412c3da_26.named := other_level_iff check_a5d1e412c3da_26 e
example : tests check_a5d1e412c3da_26 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第五条（节选）　市人民政府负责对本市地方金融监督管理工作的组织领导，统筹本市金融改革发展、金融风险防范处置等重大事项，建立金融工作议事协调机制，完善地方金融监督管理体系，加强监管力量，合理保障工作经费并列入本级预算，按照国家有关规定承担地方金融风险防范处置属地责任。
层级职责核对
-/
def check_29dd9e4fd8af_5 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "对本市地方金融监督管理工作的组织领导，统筹本市金融改革发展、金融风险防范处置等重大事项，建立金融工作议事协调机制，完善地方金融监督管理体系，加强监管力量，合理保障工作经费并列入本级预算，按照国家有关规定承担地方金融风险防范处置属地责任"⟩
theorem rule_29dd9e4fd8af_5 (e : Evidence) :
    review check_29dd9e4fd8af_5 e = .differentLevel ↔
    (e check_29dd9e4fd8af_5).area = .yes ∧ ∃ k, (e check_29dd9e4fd8af_5).category = some k ∧
      k ∉ check_29dd9e4fd8af_5.named := other_level_iff check_29dd9e4fd8af_5 e
example : tests check_29dd9e4fd8af_5 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第十四条（节选）　市人民政府应当定期制定或者修订禁止新建、扩建的高污染工业项目名录、高污染工业行业调整名录和高污染工艺设备淘汰名录，并向社会公布。
层级履行核对
-/
def check_070b03337fb1_14 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "定期制定或者修订禁止新建、扩建的高污染工业项目名录、高污染工业行业调整名录和高污染工艺设备淘汰名录，并向社会公布"⟩
theorem rule_070b03337fb1_14 (e : Evidence) :
    review check_070b03337fb1_14 e = .differentLevel ↔
    (e check_070b03337fb1_14).area = .yes ∧ ∃ k, (e check_070b03337fb1_14).category = some k ∧
      k ∉ check_070b03337fb1_14.named := other_level_iff check_070b03337fb1_14 e
example : tests check_070b03337fb1_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第十五条（节选）　市、区人民政府应当制定和推行有利于防治大气污染的经济政策，引导企业调整能源结构，促进污染企业进行技术改造与产业升级，或者转产、退出。
层级履行核对
-/
def check_070b03337fb1_15 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "制定和推行有利于防治大气污染的经济政策，引导企业调整能源结构，促进污染企业进行技术改造与产业升级，或者转产、退出"⟩
theorem rule_070b03337fb1_15 (e : Evidence) :
    review check_070b03337fb1_15 e = .differentLevel ↔
    (e check_070b03337fb1_15).area = .yes ∧ ∃ k, (e check_070b03337fb1_15).category = some k ∧
      k ∉ check_070b03337fb1_15.named := other_level_iff check_070b03337fb1_15 e
example : tests check_070b03337fb1_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第七十二条（节选）　市人民政府应当创造条件方便公众选择公共交通、自行车、步行的出行方式，减少机动车排放污染。
层级履行核对
-/
def check_070b03337fb1_72 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "创造条件方便公众选择公共交通、自行车、步行的出行方式，减少机动车排放污染"⟩
theorem rule_070b03337fb1_72 (e : Evidence) :
    review check_070b03337fb1_72 e = .differentLevel ↔
    (e check_070b03337fb1_72).area = .yes ∧ ∃ k, (e check_070b03337fb1_72).category = some k ∧
      k ∉ check_070b03337fb1_72.named := other_level_iff check_070b03337fb1_72 e
example : tests check_070b03337fb1_72 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第七条（节选）　区人民政府应当对本行政区域内未核定为文物保护单位的不可移动文物建立档案；
层级履行核对
-/
def check_d7fd767c9e16_7 : Rule :=
  ⟨"区人民政府", [.district], none, false, .duty, "对本行政区域内未核定为文物保护单位的不可移动文物建立档案"⟩
theorem rule_d7fd767c9e16_7 (e : Evidence) :
    review check_d7fd767c9e16_7 e = .differentLevel ↔
    (e check_d7fd767c9e16_7).area = .yes ∧ ∃ k, (e check_d7fd767c9e16_7).category = some k ∧
      k ∉ check_d7fd767c9e16_7.named := other_level_iff check_d7fd767c9e16_7 e
example : tests check_d7fd767c9e16_7 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第三十九条（节选）　市、区人民政府应当对村级综合服务设施建设给予支持。
层级履行核对
-/
def check_7a1c3c943ebe_39 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "对村级综合服务设施建设给予支持"⟩
theorem rule_7a1c3c943ebe_39 (e : Evidence) :
    review check_7a1c3c943ebe_39 e = .differentLevel ↔
    (e check_7a1c3c943ebe_39).area = .yes ∧ ∃ k, (e check_7a1c3c943ebe_39).category = some k ∧
      k ∉ check_7a1c3c943ebe_39.named := other_level_iff check_7a1c3c943ebe_39 e
example : tests check_7a1c3c943ebe_39 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第三条（节选）　市和区、县人民政府应当鼓励、支持、引导民办教育事业健康发展。
层级履行核对
-/
def check_637859406bb9_3 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], none, false, .duty, "鼓励、支持、引导民办教育事业健康发展"⟩
theorem rule_637859406bb9_3 (e : Evidence) :
    review check_637859406bb9_3 e = .differentLevel ↔
    (e check_637859406bb9_3).area = .yes ∧ ∃ k, (e check_637859406bb9_3).category = some k ∧
      k ∉ check_637859406bb9_3.named := other_level_iff check_637859406bb9_3 e
example : tests check_637859406bb9_3 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第二十四条（节选）　市和区、县人民政府应当建立突发事件应对专业人才库，根据实际需要聘请有关专家组成专家组，为突发事件应对工作提供决策和处置建议。
层级履行核对
-/
def check_c747a087ce4a_24 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], none, false, .duty, "建立突发事件应对专业人才库，根据实际需要聘请有关专家组成专家组，为突发事件应对工作提供决策和处置建议"⟩
theorem rule_c747a087ce4a_24 (e : Evidence) :
    review check_c747a087ce4a_24 e = .differentLevel ↔
    (e check_c747a087ce4a_24).area = .yes ∧ ∃ k, (e check_c747a087ce4a_24).category = some k ∧
      k ∉ check_c747a087ce4a_24.named := other_level_iff check_c747a087ce4a_24 e
example : tests check_c747a087ce4a_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第五十七条（节选）　市和区人民政府应当安排民用建筑节能资金，支持民用建筑节能的科学技术研究和标准制定、既有建筑围护结构和供热系统的节能改造、可再生能源的应用，以及民用建筑节能示范工程、节能项目的推广。
层级履行核对
-/
def check_5f0023bddd78_57 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "安排民用建筑节能资金，支持民用建筑节能的科学技术研究和标准制定、既有建筑围护结构和供热系统的节能改造、可再生能源的应用，以及民用建筑节能示范工程、节能项目的推广"⟩
theorem rule_5f0023bddd78_57 (e : Evidence) :
    review check_5f0023bddd78_57 e = .differentLevel ↔
    (e check_5f0023bddd78_57).area = .yes ∧ ∃ k, (e check_5f0023bddd78_57).category = some k ∧
      k ∉ check_5f0023bddd78_57.named := other_level_iff check_5f0023bddd78_57 e
example : tests check_5f0023bddd78_57 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第二十七条（节选）　市和区人民政府应当对外迁居民妥善安置。
层级履行核对
-/
def check_48a8b1488034_27 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "对外迁居民妥善安置"⟩
theorem rule_48a8b1488034_27 (e : Evidence) :
    review check_48a8b1488034_27 e = .differentLevel ↔
    (e check_48a8b1488034_27).area = .yes ∧ ∃ k, (e check_48a8b1488034_27).category = some k ∧
      k ∉ check_48a8b1488034_27.named := other_level_iff check_48a8b1488034_27 e
example : tests check_48a8b1488034_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第十五条（节选）　市和区人民政府及其有关部门应当帮助民族乡加强农业、林业、水利、电力、交通等基础设施建设。
层级履行核对
-/
def check_3a418b23f3a3_15 : Rule :=
  ⟨"市和区人民政府", [.city, .district], (some "有关部门"), true, .duty, "帮助民族乡加强农业、林业、水利、电力、交通等基础设施建设"⟩
theorem rule_3a418b23f3a3_15 (e : Evidence) :
    review check_3a418b23f3a3_15 e = .differentLevel ↔
    (e check_3a418b23f3a3_15).area = .yes ∧ ∃ k, (e check_3a418b23f3a3_15).category = some k ∧
      k ∉ check_3a418b23f3a3_15.named := other_level_iff check_3a418b23f3a3_15 e
example : tests check_3a418b23f3a3_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第五条（节选）　市、区人民政府应当建设公平竞争、规范有序的技术市场环境。
层级履行核对
-/
def check_c045ca4c6261_5 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "建设公平竞争、规范有序的技术市场环境"⟩
theorem rule_c045ca4c6261_5 (e : Evidence) :
    review check_c045ca4c6261_5 e = .differentLevel ↔
    (e check_c045ca4c6261_5).area = .yes ∧ ∃ k, (e check_c045ca4c6261_5).category = some k ∧
      k ∉ check_c045ca4c6261_5.named := other_level_iff check_c045ca4c6261_5 e
example : tests check_c045ca4c6261_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第六条（节选）　市、区人民政府和有关部门应当采取措施、畅通渠道，支持和引导人民团体，行业协会商会、公益慈善、城乡社区服务等社会组织，企事业单位等社会力量和公众参与诉求办理和社会治理。
层级履行核对
-/
def check_d0b8878945dc_6 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "采取措施、畅通渠道，支持和引导人民团体，行业协会商会、公益慈善、城乡社区服务等社会组织，企事业单位等社会力量和公众参与诉求办理和社会治理"⟩
theorem rule_d0b8878945dc_6 (e : Evidence) :
    review check_d0b8878945dc_6 e = .differentLevel ↔
    (e check_d0b8878945dc_6).area = .yes ∧ ∃ k, (e check_d0b8878945dc_6).category = some k ∧
      k ∉ check_d0b8878945dc_6.named := other_level_iff check_d0b8878945dc_6 e
example : tests check_d0b8878945dc_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第二十四条（节选）　市、区人民政府应当聚焦诉求反映集中的高频次、共性问题，开展重点领域和区域治理；
层级履行核对
-/
def check_d0b8878945dc_24 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "聚焦诉求反映集中的高频次、共性问题，开展重点领域和区域治理"⟩
theorem rule_d0b8878945dc_24 (e : Evidence) :
    review check_d0b8878945dc_24 e = .differentLevel ↔
    (e check_d0b8878945dc_24).area = .yes ∧ ∃ k, (e check_d0b8878945dc_24).category = some k ∧
      k ∉ check_d0b8878945dc_24.named := other_level_iff check_d0b8878945dc_24 e
example : tests check_d0b8878945dc_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第五十五条（节选）　市、区人民政府及其有关部门应当加强数字经济领域相关法律法规、政策和知识的宣传普及，办好政府网站国内版、国际版，深化数字经济理论和实践研究，营造促进数字经济的良好氛围。
层级履行核对
-/
def check_38d40b066a52_55 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "加强数字经济领域相关法律法规、政策和知识的宣传普及，办好政府网站国内版、国际版，深化数字经济理论和实践研究，营造促进数字经济的良好氛围"⟩
theorem rule_38d40b066a52_55 (e : Evidence) :
    review check_38d40b066a52_55 e = .differentLevel ↔
    (e check_38d40b066a52_55).area = .yes ∧ ∃ k, (e check_38d40b066a52_55).category = some k ∧
      k ∉ check_38d40b066a52_55.named := other_level_iff check_38d40b066a52_55 e
example : tests check_38d40b066a52_55 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第十条（节选）　市、区人民政府应当在财政预算中安排资金，加强旅游基础设施建设、旅游公共服务、旅游形象推广和旅游资源保护。
层级履行核对
-/
def check_4c578a87a59e_10 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "在财政预算中安排资金，加强旅游基础设施建设、旅游公共服务、旅游形象推广和旅游资源保护"⟩
theorem rule_4c578a87a59e_10 (e : Evidence) :
    review check_4c578a87a59e_10 e = .differentLevel ↔
    (e check_4c578a87a59e_10).area = .yes ∧ ∃ k, (e check_4c578a87a59e_10).category = some k ∧
      k ∉ check_4c578a87a59e_10.named := other_level_iff check_4c578a87a59e_10 e
example : tests check_4c578a87a59e_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第十条（节选）　市、区人民政府应当针对本行政区域内水环境的特点和水污染防治的需求，采取措施，加强水污染物排放控制、再生水利用、水生态修复等方面的科学技术研究和示范推广，提高水环境保护的科学技术水平。
层级履行核对
-/
def check_c07088b7d566_10 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "针对本行政区域内水环境的特点和水污染防治的需求，采取措施，加强水污染物排放控制、再生水利用、水生态修复等方面的科学技术研究和示范推广，提高水环境保护的科学技术水平"⟩
theorem rule_c07088b7d566_10 (e : Evidence) :
    review check_c07088b7d566_10 e = .differentLevel ↔
    (e check_c07088b7d566_10).area = .yes ∧ ∃ k, (e check_c07088b7d566_10).category = some k ∧
      k ∉ check_c07088b7d566_10.named := other_level_iff check_c07088b7d566_10 e
example : tests check_c07088b7d566_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第四十九条（节选）　市、区人民政府应当制定政策，鼓励、引导建设集中式畜禽粪污综合利用或者无害化处理设施，引入市场化机制进行运营。
层级履行核对
-/
def check_c07088b7d566_49 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "制定政策，鼓励、引导建设集中式畜禽粪污综合利用或者无害化处理设施，引入市场化机制进行运营"⟩
theorem rule_c07088b7d566_49 (e : Evidence) :
    review check_c07088b7d566_49 e = .differentLevel ↔
    (e check_c07088b7d566_49).area = .yes ∧ ∃ k, (e check_c07088b7d566_49).category = some k ∧
      k ∉ check_c07088b7d566_49.named := other_level_iff check_c07088b7d566_49 e
example : tests check_c07088b7d566_49 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第七条（节选）　乡、镇人民政府应当按照管辖权限，建立健全管理机构或者确定管理人员，落实河湖管护责任。
层级履行核对
-/
def check_67ba9cb96090_7 : Rule :=
  ⟨"乡、镇人民政府", [.township, .town], none, false, .duty, "按照管辖权限，建立健全管理机构或者确定管理人员，落实河湖管护责任"⟩
theorem rule_67ba9cb96090_7 (e : Evidence) :
    review check_67ba9cb96090_7 e = .differentLevel ↔
    (e check_67ba9cb96090_7).area = .yes ∧ ∃ k, (e check_67ba9cb96090_7).category = some k ∧
      k ∉ check_67ba9cb96090_7.named := other_level_iff check_67ba9cb96090_7 e
example : tests check_67ba9cb96090_7 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第三条（节选）　市和区、县人民政府应当采取措施积极推动法律援助工作，将法律援助经费列入同级财政预算，保障法律援助事业与经济、社会协调发展。
层级履行核对
-/
def check_6e07009da71d_3 : Rule :=
  ⟨"市和区、县人民政府", [.city, .county, .district], none, false, .duty, "采取措施积极推动法律援助工作，将法律援助经费列入同级财政预算，保障法律援助事业与经济、社会协调发展"⟩
theorem rule_6e07009da71d_3 (e : Evidence) :
    review check_6e07009da71d_3 e = .differentLevel ↔
    (e check_6e07009da71d_3).area = .yes ∧ ∃ k, (e check_6e07009da71d_3).category = some k ∧
      k ∉ check_6e07009da71d_3.named := other_level_iff check_6e07009da71d_3 e
example : tests check_6e07009da71d_3 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第四条（节选）　区人民政府负责本行政区域内的生活垃圾管理工作，将生活垃圾管理事业纳入区国民经济和社会发展规划，保障生活垃圾治理的资金投入，组织落实市人民政府确定的生活垃圾管理目标和本区生活垃圾源头总量控制计划；
层级职责核对
-/
def check_1cbc7a1b3f49_4 : Rule :=
  ⟨"区人民政府", [.district], none, false, .assignment, "本行政区域内的生活垃圾管理工作，将生活垃圾管理事业纳入区国民经济和社会发展规划，保障生活垃圾治理的资金投入，组织落实市人民政府确定的生活垃圾管理目标和本区生活垃圾源头总量控制计划"⟩
theorem rule_1cbc7a1b3f49_4 (e : Evidence) :
    review check_1cbc7a1b3f49_4 e = .differentLevel ↔
    (e check_1cbc7a1b3f49_4).area = .yes ∧ ∃ k, (e check_1cbc7a1b3f49_4).category = some k ∧
      k ∉ check_1cbc7a1b3f49_4.named := other_level_iff check_1cbc7a1b3f49_4 e
example : tests check_1cbc7a1b3f49_4 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第二十三条（节选）　市、区人民政府有关工作部门应当通过多种形式听取街道办事处意见和建议，并书面向其反馈采纳情况。
层级履行核对
-/
def check_bb64a57ec8c1_23 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关工作部门"), false, .duty, "通过多种形式听取街道办事处意见和建议，并书面向其反馈采纳情况"⟩
theorem rule_bb64a57ec8c1_23 (e : Evidence) :
    review check_bb64a57ec8c1_23 e = .differentLevel ↔
    (e check_bb64a57ec8c1_23).area = .yes ∧ ∃ k, (e check_bb64a57ec8c1_23).category = some k ∧
      k ∉ check_bb64a57ec8c1_23.named := other_level_iff check_bb64a57ec8c1_23 e
example : tests check_bb64a57ec8c1_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第四十一条（节选）　市、区人民政府应当结合国家文化和自然遗产日，传统节庆、庙会等民俗活动以及国际交往活动，对代表性项目和保护成果进行宣传、展示。
层级履行核对
-/
def check_b5d83e6244aa_41 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "结合国家文化和自然遗产日，传统节庆、庙会等民俗活动以及国际交往活动，对代表性项目和保护成果进行宣传、展示"⟩
theorem rule_b5d83e6244aa_41 (e : Evidence) :
    review check_b5d83e6244aa_41 e = .differentLevel ↔
    (e check_b5d83e6244aa_41).area = .yes ∧ ∃ k, (e check_b5d83e6244aa_41).category = some k ∧
      k ∉ check_b5d83e6244aa_41.named := other_level_iff check_b5d83e6244aa_41 e
example : tests check_b5d83e6244aa_41 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第四十二条（节选）　市、区人民政府应当根据需要，合理利用不可移动文物、历史建筑、工业遗址等，或者建设非物质文化遗产展示场馆，为代表性项目的保存、研究、宣传、展示、交流等提供场所。
层级履行核对
-/
def check_b5d83e6244aa_42 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "根据需要，合理利用不可移动文物、历史建筑、工业遗址等，或者建设非物质文化遗产展示场馆，为代表性项目的保存、研究、宣传、展示、交流等提供场所"⟩
theorem rule_b5d83e6244aa_42 (e : Evidence) :
    review check_b5d83e6244aa_42 e = .differentLevel ↔
    (e check_b5d83e6244aa_42).area = .yes ∧ ∃ k, (e check_b5d83e6244aa_42).category = some k ∧
      k ∉ check_b5d83e6244aa_42.named := other_level_iff check_b5d83e6244aa_42 e
example : tests check_b5d83e6244aa_42 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
