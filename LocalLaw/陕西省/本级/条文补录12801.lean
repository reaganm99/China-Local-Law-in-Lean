import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第十二条（节选）　用人单位依法从劳动者工资中代扣代缴以下费用:(一)劳动者本人工资的个人所得税;(二)劳动者个人应当缴纳的社会保险费;(三)协助执行人民法院判决、裁定由劳动者负担的抚养费、赡养费;(四)法律、法规规定的其他费用。
列举事项的分项归属
-/
def check_0abbfd823baa_12 : Rule :=
  ⟨"用人单位依法从劳动者工资中代扣代缴以下费用:", .candidate, ["劳动者本人工资的个人所得税", "劳动者个人应当缴纳的社会保险费", "协助执行人民法院判决、裁定由劳动者负担的抚养费、赡养费", "法律、法规规定的其他费用"]⟩
theorem rule_0abbfd823baa_12 (e : Evidence) :
    confirmed check_0abbfd823baa_12 e = true ↔ e.sameCase = true ∧ e.common check_0abbfd823baa_12.head = .yes ∧
      (∃ s ∈ check_0abbfd823baa_12.items, matched check_0abbfd823baa_12 e s = true) ∧
      (requiresAll check_0abbfd823baa_12.mode = true → ∀ s ∈ check_0abbfd823baa_12.items, accounted check_0abbfd823baa_12 e s = true) :=
  confirmed_iff check_0abbfd823baa_12 e
set_option maxRecDepth 4096 in
example : tests check_0abbfd823baa_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第十八条（节选）　工资集体协商的内容：（一）工资的分配方案、标准和分配形式；（二）最低工资、加班加点工资、津贴、补贴、奖金；（三）职工年度平均工资水平及调整幅度；（四）计时工资、计件单价、劳动定额等标准；（五）试用期和病事假以及女职工孕期、产期、哺乳期等特殊情况下的工资待遇；（六）工资、生活费支付方式；（七）双方认为应当协商的其他内容。
列举事项的分项归属
-/
def check_99a20e2e8c05_18 : Rule :=
  ⟨"工资集体协商的内容：", .candidate, ["工资的分配方案、标准和分配形式", "最低工资、加班加点工资、津贴、补贴、奖金", "职工年度平均工资水平及调整幅度", "计时工资、计件单价、劳动定额等标准", "试用期和病事假以及女职工孕期、产期、哺乳期等特殊情况下的工资待遇", "工资、生活费支付方式", "双方认为应当协商的其他内容"]⟩
theorem rule_99a20e2e8c05_18 (e : Evidence) :
    confirmed check_99a20e2e8c05_18 e = true ↔ e.sameCase = true ∧ e.common check_99a20e2e8c05_18.head = .yes ∧
      (∃ s ∈ check_99a20e2e8c05_18.items, matched check_99a20e2e8c05_18 e s = true) ∧
      (requiresAll check_99a20e2e8c05_18.mode = true → ∀ s ∈ check_99a20e2e8c05_18.items, accounted check_99a20e2e8c05_18 e s = true) :=
  confirmed_iff check_99a20e2e8c05_18 e
set_option maxRecDepth 4096 in
example : tests check_99a20e2e8c05_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第十九条（节选）　劳动保障行政部门对下列事项进行监督检查：（一）招收、聘用劳动者情况；（二）劳动合同和集体合同订立、履行情况；（三）劳动者工资支付情况；（四）遵守工作时间和休息、休假制度情况；（五）参加社会保险和缴纳社会保险费情况；（六）女职工、未成年工和残疾职工特殊劳动保护情况；（七）遵守职业介绍、职业技能培训和鉴定规定情况；（八）承办对外劳务合作、境外承包工程和组织公民个人出境就业的机构维护境外就业人员合法权益情况；（九）法律、法规规定的有关劳动监察的其他事项。
列举事项的分项归属
-/
def check_f5b1dab6d0c9_19 : Rule :=
  ⟨"劳动保障行政部门对下列事项进行监督检查：", .candidate, ["招收、聘用劳动者情况", "劳动合同和集体合同订立、履行情况", "劳动者工资支付情况", "遵守工作时间和休息、休假制度情况", "参加社会保险和缴纳社会保险费情况", "女职工、未成年工和残疾职工特殊劳动保护情况", "遵守职业介绍、职业技能培训和鉴定规定情况", "承办对外劳务合作、境外承包工程和组织公民个人出境就业的机构维护境外就业人员合法权益情况", "法律、法规规定的有关劳动监察的其他事项"]⟩
theorem rule_f5b1dab6d0c9_19 (e : Evidence) :
    confirmed check_f5b1dab6d0c9_19 e = true ↔ e.sameCase = true ∧ e.common check_f5b1dab6d0c9_19.head = .yes ∧
      (∃ s ∈ check_f5b1dab6d0c9_19.items, matched check_f5b1dab6d0c9_19 e s = true) ∧
      (requiresAll check_f5b1dab6d0c9_19.mode = true → ∀ s ∈ check_f5b1dab6d0c9_19.items, accounted check_f5b1dab6d0c9_19 e s = true) :=
  confirmed_iff check_f5b1dab6d0c9_19 e
set_option maxRecDepth 4096 in
example : tests check_f5b1dab6d0c9_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第十三条（节选）　具备下列条件，且未公布为历史文化街区的老广场、老厂（场）区、老校园、老公园、老车站、历史景观、历史河（驿）道等地区，可以申报历史地段：（一）能够体现某一特定历史时期的城乡建设成就，具有重要历史文化价值；（二）具有一定的规模和真实的物质载体。
列举事项的分项归属
-/
def check_d3e0ed22b841_13 : Rule :=
  ⟨"具备下列条件，且未公布为历史文化街区的老广场、老厂（场）区、老校园、老公园、老车站、历史景观、历史河（驿）道等地区，可以申报历史地段：", .candidate, ["能够体现某一特定历史时期的城乡建设成就，具有重要历史文化价值", "具有一定的规模和真实的物质载体"]⟩
theorem rule_d3e0ed22b841_13 (e : Evidence) :
    confirmed check_d3e0ed22b841_13 e = true ↔ e.sameCase = true ∧ e.common check_d3e0ed22b841_13.head = .yes ∧
      (∃ s ∈ check_d3e0ed22b841_13.items, matched check_d3e0ed22b841_13 e s = true) ∧
      (requiresAll check_d3e0ed22b841_13.mode = true → ∀ s ∈ check_d3e0ed22b841_13.items, accounted check_d3e0ed22b841_13 e s = true) :=
  confirmed_iff check_d3e0ed22b841_13 e
set_option maxRecDepth 4096 in
example : tests check_d3e0ed22b841_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第十一条（节选）　申请司法鉴定执业的人员，应当具备下列条件之一：（一）具有与所申请从事的司法鉴定业务相关的高级专业技术职称；（二）具有与所申请从事的司法鉴定业务相关的专业执业资格或者高等院校相关专业本科以上学历，从事相关工作五年以上；（三）具有与所申请从事的司法鉴定业务相关工作十年以上经历，具有较强的专业技能。
择一事由的触发
-/
def check_081fce7e2528_11 : Rule :=
  ⟨"申请司法鉴定执业的人员，应当具备下列条件之一：", .reason, ["具有与所申请从事的司法鉴定业务相关的高级专业技术职称", "具有与所申请从事的司法鉴定业务相关的专业执业资格或者高等院校相关专业本科以上学历，从事相关工作五年以上", "具有与所申请从事的司法鉴定业务相关工作十年以上经历，具有较强的专业技能"]⟩
theorem rule_081fce7e2528_11 (e : Evidence) :
    confirmed check_081fce7e2528_11 e = true ↔ e.sameCase = true ∧ e.common check_081fce7e2528_11.head = .yes ∧
      (∃ s ∈ check_081fce7e2528_11.items, matched check_081fce7e2528_11 e s = true) ∧
      (requiresAll check_081fce7e2528_11.mode = true → ∀ s ∈ check_081fce7e2528_11.items, accounted check_081fce7e2528_11 e s = true) :=
  confirmed_iff check_081fce7e2528_11 e
set_option maxRecDepth 4096 in
example : tests check_081fce7e2528_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第二十九条（节选）　下列行为属于划拨土地使用权转让：（一）出售、交换、赠与划拨土地使用权的；（二）以划拨土地使用权入股、投资或合作开发房地产的；（三）企业因被兼并土地使用权发生转移的；（四）转让地上建筑物、其他附着物连同转让划拨土地使用权的；（五）以其他方式转让划拨土地使用权的。
列举事项的分项归属
-/
def check_550fe6edd2e0_29 : Rule :=
  ⟨"下列行为属于划拨土地使用权转让：", .candidate, ["出售、交换、赠与划拨土地使用权的", "以划拨土地使用权入股、投资或合作开发房地产的", "企业因被兼并土地使用权发生转移的", "转让地上建筑物、其他附着物连同转让划拨土地使用权的", "以其他方式转让划拨土地使用权的"]⟩
theorem rule_550fe6edd2e0_29 (e : Evidence) :
    confirmed check_550fe6edd2e0_29 e = true ↔ e.sameCase = true ∧ e.common check_550fe6edd2e0_29.head = .yes ∧
      (∃ s ∈ check_550fe6edd2e0_29.items, matched check_550fe6edd2e0_29 e s = true) ∧
      (requiresAll check_550fe6edd2e0_29.mode = true → ∀ s ∈ check_550fe6edd2e0_29.items, accounted check_550fe6edd2e0_29 e s = true) :=
  confirmed_iff check_550fe6edd2e0_29 e
set_option maxRecDepth 4096 in
example : tests check_550fe6edd2e0_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第六条（节选）　农民专业合作社以其成员为主要服务对象，依法开展以下一种或者多种业务：（一）农业生产资料的购买、使用；（二）农产品的生产、销售、加工、运输、贮藏及其他相关服务；（三）农村民间工艺及制品、休闲农业和乡村旅游资源的开发经营等；（四）农业机械作业、生产托管、牲畜托养、植物保护、农业用水及其相关业务的服务；（五）与农业生产经营有关的技术、信息、设施建设运营等服务；（六）与农业、农村相关的其他业务。
列举事项的分项归属
-/
def check_b9076149f48b_6 : Rule :=
  ⟨"农民专业合作社以其成员为主要服务对象，依法开展以下一种或者多种业务：", .candidate, ["农业生产资料的购买、使用", "农产品的生产、销售、加工、运输、贮藏及其他相关服务", "农村民间工艺及制品、休闲农业和乡村旅游资源的开发经营等", "农业机械作业、生产托管、牲畜托养、植物保护、农业用水及其相关业务的服务", "与农业生产经营有关的技术、信息、设施建设运营等服务", "与农业、农村相关的其他业务"]⟩
theorem rule_b9076149f48b_6 (e : Evidence) :
    confirmed check_b9076149f48b_6 e = true ↔ e.sameCase = true ∧ e.common check_b9076149f48b_6.head = .yes ∧
      (∃ s ∈ check_b9076149f48b_6.items, matched check_b9076149f48b_6 e s = true) ∧
      (requiresAll check_b9076149f48b_6.mode = true → ∀ s ∈ check_b9076149f48b_6.items, accounted check_b9076149f48b_6 e s = true) :=
  confirmed_iff check_b9076149f48b_6 e
set_option maxRecDepth 4096 in
example : tests check_b9076149f48b_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第十六条（节选）　财政经济工作监督是指常务委员会依法开展下列监督事项：（一）审查和批准本级决算；（二）国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况；（三）预算执行情况；（四）审查和批准国民经济和社会发展五年规划纲要、计划的调整方案；（五）审查和批准预算调整方案；（六）国有资产管理情况；（七）政府债务管理情况；（八）金融工作情况；（九）预算执行和其他财政收支的审计工作情况、审计查出问题整改情况；（十）财政经济领域其他重要事项。
列举事项的分项归属
-/
def check_221747cf4789_16 : Rule :=
  ⟨"财政经济工作监督是指常务委员会依法开展下列监督事项：", .candidate, ["审查和批准本级决算", "国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况", "预算执行情况", "审查和批准国民经济和社会发展五年规划纲要、计划的调整方案", "审查和批准预算调整方案", "国有资产管理情况", "政府债务管理情况", "金融工作情况", "预算执行和其他财政收支的审计工作情况、审计查出问题整改情况", "财政经济领域其他重要事项"]⟩
theorem rule_221747cf4789_16 (e : Evidence) :
    confirmed check_221747cf4789_16 e = true ↔ e.sameCase = true ∧ e.common check_221747cf4789_16.head = .yes ∧
      (∃ s ∈ check_221747cf4789_16.items, matched check_221747cf4789_16 e s = true) ∧
      (requiresAll check_221747cf4789_16.mode = true → ∀ s ∈ check_221747cf4789_16.items, accounted check_221747cf4789_16 e s = true) :=
  confirmed_iff check_221747cf4789_16 e
set_option maxRecDepth 4096 in
example : tests check_221747cf4789_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第十四条（节选）　居民会议的职权：（一）听取和审议居民委员会的工作报告和财务收支报告；（二）撤换和补选居民委员会主任、副主任、委员；（三）制定、修改居民公约；（四）讨论决定本居住地区发展公益事业所需经费的筹集办法；（五）讨论决定涉及全体居民利益的其他重要事项。
列举事项的分项归属
-/
def check_2d59d7ef1b29_14 : Rule :=
  ⟨"居民会议的职权：", .candidate, ["听取和审议居民委员会的工作报告和财务收支报告", "撤换和补选居民委员会主任、副主任、委员", "制定、修改居民公约", "讨论决定本居住地区发展公益事业所需经费的筹集办法", "讨论决定涉及全体居民利益的其他重要事项"]⟩
theorem rule_2d59d7ef1b29_14 (e : Evidence) :
    confirmed check_2d59d7ef1b29_14 e = true ↔ e.sameCase = true ∧ e.common check_2d59d7ef1b29_14.head = .yes ∧
      (∃ s ∈ check_2d59d7ef1b29_14.items, matched check_2d59d7ef1b29_14 e s = true) ∧
      (requiresAll check_2d59d7ef1b29_14.mode = true → ∀ s ∈ check_2d59d7ef1b29_14.items, accounted check_2d59d7ef1b29_14 e s = true) :=
  confirmed_iff check_2d59d7ef1b29_14 e
set_option maxRecDepth 4096 in
example : tests check_2d59d7ef1b29_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第十四条（节选）　室内装饰装修项目进行招标的标准为：（一）施工、设备、材料、设计、监理单项合同估算价在三十万元以上的；（二）单项合同估算价低于三十万元，但项目总投资在一百万元以上的。
列举事项的分项归属
-/
def check_cea0dbc5abea_14 : Rule :=
  ⟨"室内装饰装修项目进行招标的标准为：", .candidate, ["施工、设备、材料、设计、监理单项合同估算价在三十万元以上的", "单项合同估算价低于三十万元，但项目总投资在一百万元以上的"]⟩
theorem rule_cea0dbc5abea_14 (e : Evidence) :
    confirmed check_cea0dbc5abea_14 e = true ↔ e.sameCase = true ∧ e.common check_cea0dbc5abea_14.head = .yes ∧
      (∃ s ∈ check_cea0dbc5abea_14.items, matched check_cea0dbc5abea_14 e s = true) ∧
      (requiresAll check_cea0dbc5abea_14.mode = true → ∀ s ∈ check_cea0dbc5abea_14.items, accounted check_cea0dbc5abea_14 e s = true) :=
  confirmed_iff check_cea0dbc5abea_14 e
set_option maxRecDepth 4096 in
example : tests check_cea0dbc5abea_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第三条（节选）　本省沙化土地包括：（一）榆林市北部长城沿线风沙区已经沙化的土地和具有明显沙化趋势的土地；（二）榆林市南部及延安市北部具有明显沙化趋势的土地；（三）黄河、渭河、汉江沿线及其他已经沙化的土地和具有明显沙化趋势的土地。
列举事项的分项归属
-/
def check_b330a62c6896_3 : Rule :=
  ⟨"本省沙化土地包括：", .candidate, ["榆林市北部长城沿线风沙区已经沙化的土地和具有明显沙化趋势的土地", "榆林市南部及延安市北部具有明显沙化趋势的土地", "黄河、渭河、汉江沿线及其他已经沙化的土地和具有明显沙化趋势的土地"]⟩
theorem rule_b330a62c6896_3 (e : Evidence) :
    confirmed check_b330a62c6896_3 e = true ↔ e.sameCase = true ∧ e.common check_b330a62c6896_3.head = .yes ∧
      (∃ s ∈ check_b330a62c6896_3.items, matched check_b330a62c6896_3 e s = true) ∧
      (requiresAll check_b330a62c6896_3.mode = true → ∀ s ∈ check_b330a62c6896_3.items, accounted check_b330a62c6896_3 e s = true) :=
  confirmed_iff check_b330a62c6896_3 e
set_option maxRecDepth 4096 in
example : tests check_b330a62c6896_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第十条（节选）　〔选委会职责〕村民选举委员会的职责：（一）宣传选举的目的、意义和有关法律、法规，提供选举咨询；（二）制定本村选举办法，并经村民会议通过；（三）确定和培训选举工作人员；（四）进行选民登记和资格审查，公布选民名单，调查和处理村民对选民名单的意见；（五）组织选民酝酿、提名候选人，确定和公布候选人名单；（六）确定投票时间、地点，并报乡镇村民委员会换届选举工作指导小组同意后公布；（七）组织候选人与村民见面、交流；（八）印制选票和有关表格，确认委托投票手续；（九）主持选举投票，确认选举是否有效，公布和上报选举结果；（十）总结和上报选举工作情况，建立选举工作档案；（十一）承办选举工作中的其他事项。
职责清单中适用项目的记录
-/
def check_9aa1d2537adf_10 : Rule :=
  ⟨"〔选委会职责〕村民选举委员会的职责：", .role, ["宣传选举的目的、意义和有关法律、法规，提供选举咨询", "制定本村选举办法，并经村民会议通过", "确定和培训选举工作人员", "进行选民登记和资格审查，公布选民名单，调查和处理村民对选民名单的意见", "组织选民酝酿、提名候选人，确定和公布候选人名单", "确定投票时间、地点，并报乡镇村民委员会换届选举工作指导小组同意后公布", "组织候选人与村民见面、交流", "印制选票和有关表格，确认委托投票手续", "主持选举投票，确认选举是否有效，公布和上报选举结果", "总结和上报选举工作情况，建立选举工作档案", "承办选举工作中的其他事项"]⟩
theorem rule_9aa1d2537adf_10 (e : Evidence) :
    confirmed check_9aa1d2537adf_10 e = true ↔ e.sameCase = true ∧ e.common check_9aa1d2537adf_10.head = .yes ∧
      (∃ s ∈ check_9aa1d2537adf_10.items, matched check_9aa1d2537adf_10 e s = true) ∧
      (requiresAll check_9aa1d2537adf_10.mode = true → ∀ s ∈ check_9aa1d2537adf_10.items, accounted check_9aa1d2537adf_10 e s = true) :=
  confirmed_iff check_9aa1d2537adf_10 e
set_option maxRecDepth 4096 in
example : tests check_9aa1d2537adf_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第二十三条（节选）　公民可以向县级以上文化主管部门申请非物质文化遗产代表性传承人，并提交以下材料：（一）申请人基本情况；（二）该项目传承谱系以及申请人的学习与实践经历；（三）申请人的技艺特点、成就及相关的证明材料；（四）申请人持有该项目的相关实物、资料等情况；（五）其他有助于说明申请人代表性的材料。
列举事项的分项归属
-/
def check_cd97ca87bbe7_23 : Rule :=
  ⟨"公民可以向县级以上文化主管部门申请非物质文化遗产代表性传承人，并提交以下材料：", .candidate, ["申请人基本情况", "该项目传承谱系以及申请人的学习与实践经历", "申请人的技艺特点、成就及相关的证明材料", "申请人持有该项目的相关实物、资料等情况", "其他有助于说明申请人代表性的材料"]⟩
theorem rule_cd97ca87bbe7_23 (e : Evidence) :
    confirmed check_cd97ca87bbe7_23 e = true ↔ e.sameCase = true ∧ e.common check_cd97ca87bbe7_23.head = .yes ∧
      (∃ s ∈ check_cd97ca87bbe7_23.items, matched check_cd97ca87bbe7_23 e s = true) ∧
      (requiresAll check_cd97ca87bbe7_23.mode = true → ∀ s ∈ check_cd97ca87bbe7_23.items, accounted check_cd97ca87bbe7_23 e s = true) :=
  confirmed_iff check_cd97ca87bbe7_23 e
set_option maxRecDepth 4096 in
example : tests check_cd97ca87bbe7_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
