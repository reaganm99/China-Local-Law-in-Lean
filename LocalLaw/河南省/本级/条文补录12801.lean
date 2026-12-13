import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第二十条（节选）　公共人力资源服务机构提供下列服务不得收费，所需经费由财政予以保障：（一）人力资源供求、市场工资指导价位、职业培训等信息发布；（二）职业介绍、职业指导和创业开业指导；（三）就业创业和人才政策法规咨询；（四）对就业困难人员实施就业援助；（五）办理就业登记、失业登记等事务；（六）办理高等学校、中等职业学校、技工学校毕业生接收手续；（七）流动人员人事档案管理；（八）县级以上人民政府确定的其他服务。
列举禁令的行为命中
-/
def check_60274f72c4ac_20 : Rule :=
  ⟨"公共人力资源服务机构提供下列服务不得收费，所需经费由财政予以保障：", .prohibited, ["人力资源供求、市场工资指导价位、职业培训等信息发布", "职业介绍、职业指导和创业开业指导", "就业创业和人才政策法规咨询", "对就业困难人员实施就业援助", "办理就业登记、失业登记等事务", "办理高等学校、中等职业学校、技工学校毕业生接收手续", "流动人员人事档案管理", "县级以上人民政府确定的其他服务"]⟩
theorem rule_60274f72c4ac_20 (e : Evidence) :
    confirmed check_60274f72c4ac_20 e = true ↔ e.sameCase = true ∧ e.common check_60274f72c4ac_20.head = .yes ∧
      (∃ s ∈ check_60274f72c4ac_20.items, matched check_60274f72c4ac_20 e s = true) ∧
      (requiresAll check_60274f72c4ac_20.mode = true → ∀ s ∈ check_60274f72c4ac_20.items, accounted check_60274f72c4ac_20 e s = true) :=
  confirmed_iff check_60274f72c4ac_20 e
set_option maxRecDepth 4096 in
example : tests check_60274f72c4ac_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省人民代表大会常务委员会济源产城融合示范区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194011abc4e0266
原文节选
第七条（节选）　济源示范区人大工委按照省人大常委会工作安排，结合济源示范区具体情况，承担下列具体工作：（一）保证宪法、法律、法规以及全国人大及其常委会和省人大及其常委会决议、决定在本区域内的遵守和执行；（二）受省人大常委会主任会议委托，对拟列入省人大常委会会议审议的有关事项，开展调查研究，提出意见、建议；（三）承办省人大常委会在本区域内开展的相关执法检查、规范性文件备案审查和听取济源产城融合示范区管委会、济源产城融合示范区监察工作委员会、济源中级人民法院、河南省人民检察院济源分院的专题汇报；（四）联系济源示范区内的省人大代表，组织代表活动；（五）办理省人大常委会交办的其他工作。
列举事项的分项归属
-/
def check_c4b9f16e0b73_7 : Rule :=
  ⟨"济源示范区人大工委按照省人大常委会工作安排，结合济源示范区具体情况，承担下列具体工作：", .candidate, ["保证宪法、法律、法规以及全国人大及其常委会和省人大及其常委会决议、决定在本区域内的遵守和执行", "受省人大常委会主任会议委托，对拟列入省人大常委会会议审议的有关事项，开展调查研究，提出意见、建议", "承办省人大常委会在本区域内开展的相关执法检查、规范性文件备案审查和听取济源产城融合示范区管委会、济源产城融合示范区监察工作委员会、济源中级人民法院、河南省人民检察院济源分院的专题汇报", "联系济源示范区内的省人大代表，组织代表活动", "办理省人大常委会交办的其他工作"]⟩
theorem rule_c4b9f16e0b73_7 (e : Evidence) :
    confirmed check_c4b9f16e0b73_7 e = true ↔ e.sameCase = true ∧ e.common check_c4b9f16e0b73_7.head = .yes ∧
      (∃ s ∈ check_c4b9f16e0b73_7.items, matched check_c4b9f16e0b73_7 e s = true) ∧
      (requiresAll check_c4b9f16e0b73_7.mode = true → ∀ s ∈ check_c4b9f16e0b73_7.items, accounted check_c4b9f16e0b73_7 e s = true) :=
  confirmed_iff check_c4b9f16e0b73_7 e
set_option maxRecDepth 4096 in
example : tests check_c4b9f16e0b73_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第二十二条（节选）　其他价格违法行为：（一）不执行价格监审、价格申报、价格备案制度，不执行调控措施、最高限价和最低限价，不执行有关价格调节基金规定的；（二）采取不正当价格手段变相涨价、进行价格欺诈或牟取暴利的；（三）利用行业垄断地位操纵市场价格的；（四）生产经营者之间或行业组织之间通过相互串通或订立协议哄抬价格的；（五）不执行商品或服务明码标价规定的；（六）泄露国家价格秘密的；（七）其他违反价格法律、法规和规章的行为。
列举事项的分项归属
-/
def check_36cc2c82e290_22 : Rule :=
  ⟨"其他价格违法行为：", .candidate, ["不执行价格监审、价格申报、价格备案制度，不执行调控措施、最高限价和最低限价，不执行有关价格调节基金规定的", "采取不正当价格手段变相涨价、进行价格欺诈或牟取暴利的", "利用行业垄断地位操纵市场价格的", "生产经营者之间或行业组织之间通过相互串通或订立协议哄抬价格的", "不执行商品或服务明码标价规定的", "泄露国家价格秘密的", "其他违反价格法律、法规和规章的行为"]⟩
theorem rule_36cc2c82e290_22 (e : Evidence) :
    confirmed check_36cc2c82e290_22 e = true ↔ e.sameCase = true ∧ e.common check_36cc2c82e290_22.head = .yes ∧
      (∃ s ∈ check_36cc2c82e290_22.items, matched check_36cc2c82e290_22 e s = true) ∧
      (requiresAll check_36cc2c82e290_22.mode = true → ∀ s ∈ check_36cc2c82e290_22.items, accounted check_36cc2c82e290_22 e s = true) :=
  confirmed_iff check_36cc2c82e290_22 e
set_option maxRecDepth 4096 in
example : tests check_36cc2c82e290_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第七条（节选）　集体合同的内容包括：（一）劳动报酬；（二）工作时间与休息休假；（三）保险福利；（四）职业技能培训；（五）劳动安全卫生条件；（六）女职工和未成年工的特殊保护；（七）企业经济性裁员的条件和程序；（八）企业工会经费计提拨缴；（九）集体合同的期限；（十）变更、解除、终止集体合同的条件和程序；（十一）履行集体合同发生争议时协商处理的约定；（十二）双方履行集体合同的权利义务及违约责任；（十三）双方约定的其他事项。
列举事项的分项归属
-/
def check_7badb2e6bccf_7 : Rule :=
  ⟨"集体合同的内容包括：", .candidate, ["劳动报酬", "工作时间与休息休假", "保险福利", "职业技能培训", "劳动安全卫生条件", "女职工和未成年工的特殊保护", "企业经济性裁员的条件和程序", "企业工会经费计提拨缴", "集体合同的期限", "变更、解除、终止集体合同的条件和程序", "履行集体合同发生争议时协商处理的约定", "双方履行集体合同的权利义务及违约责任", "双方约定的其他事项"]⟩
theorem rule_7badb2e6bccf_7 (e : Evidence) :
    confirmed check_7badb2e6bccf_7 e = true ↔ e.sameCase = true ∧ e.common check_7badb2e6bccf_7.head = .yes ∧
      (∃ s ∈ check_7badb2e6bccf_7.items, matched check_7badb2e6bccf_7 e s = true) ∧
      (requiresAll check_7badb2e6bccf_7.mode = true → ∀ s ∈ check_7badb2e6bccf_7.items, accounted check_7badb2e6bccf_7 e s = true) :=
  confirmed_iff check_7badb2e6bccf_7 e
set_option maxRecDepth 4096 in
example : tests check_7badb2e6bccf_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第二十九条（节选）　乡镇人民政府和街道办事处负责具体组织实施下列居家社区养老服务工作：（一）组织、指导村（居）民委员会、企业事业单位、社会组织和个人参与居家社区养老服务，并做好监督管理工作；（二）组织对辖区内老年人的健康状况、家庭情况和服务需求等进行调查，并将调查结果录入养老服务信息平台；（三）组织老年人开展文体娱乐、社会交往、互助养老等活动；（四）在社区推行为老年人服务志愿者登记和激励制度，组织开展为老年人志愿服务活动。
列举事项的分项归属
-/
def check_6c7ad6bbc85f_29 : Rule :=
  ⟨"乡镇人民政府和街道办事处负责具体组织实施下列居家社区养老服务工作：", .candidate, ["组织、指导村（居）民委员会、企业事业单位、社会组织和个人参与居家社区养老服务，并做好监督管理工作", "组织对辖区内老年人的健康状况、家庭情况和服务需求等进行调查，并将调查结果录入养老服务信息平台", "组织老年人开展文体娱乐、社会交往、互助养老等活动", "在社区推行为老年人服务志愿者登记和激励制度，组织开展为老年人志愿服务活动"]⟩
theorem rule_6c7ad6bbc85f_29 (e : Evidence) :
    confirmed check_6c7ad6bbc85f_29 e = true ↔ e.sameCase = true ∧ e.common check_6c7ad6bbc85f_29.head = .yes ∧
      (∃ s ∈ check_6c7ad6bbc85f_29.items, matched check_6c7ad6bbc85f_29 e s = true) ∧
      (requiresAll check_6c7ad6bbc85f_29.mode = true → ∀ s ∈ check_6c7ad6bbc85f_29.items, accounted check_6c7ad6bbc85f_29 e s = true) :=
  confirmed_iff check_6c7ad6bbc85f_29 e
set_option maxRecDepth 4096 in
example : tests check_6c7ad6bbc85f_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第十二条（节选）　农民专业合作社以其成员为主要服务对象，开展以下一种或者多种业务：（一）农业生产资料的购买、使用；（二）农产品的生产、销售、加工、运输、贮藏；（三）农村民间工艺及制品、休闲农业和乡村旅游资源的开发经营等；（四）农业机械作业及维修服务，农业生产托管服务，农业技术、信息服务，农业用水服务；（五）农业生产经营有关的设施建设运营等服务；（六）依法开展的其他农业生产经营、服务活动。
列举事项的分项归属
-/
def check_7d6005b5c16f_12 : Rule :=
  ⟨"农民专业合作社以其成员为主要服务对象，开展以下一种或者多种业务：", .candidate, ["农业生产资料的购买、使用", "农产品的生产、销售、加工、运输、贮藏", "农村民间工艺及制品、休闲农业和乡村旅游资源的开发经营等", "农业机械作业及维修服务，农业生产托管服务，农业技术、信息服务，农业用水服务", "农业生产经营有关的设施建设运营等服务", "依法开展的其他农业生产经营、服务活动"]⟩
theorem rule_7d6005b5c16f_12 (e : Evidence) :
    confirmed check_7d6005b5c16f_12 e = true ↔ e.sameCase = true ∧ e.common check_7d6005b5c16f_12.head = .yes ∧
      (∃ s ∈ check_7d6005b5c16f_12.items, matched check_7d6005b5c16f_12 e s = true) ∧
      (requiresAll check_7d6005b5c16f_12.mode = true → ∀ s ∈ check_7d6005b5c16f_12.items, accounted check_7d6005b5c16f_12 e s = true) :=
  confirmed_iff check_7d6005b5c16f_12 e
set_option maxRecDepth 4096 in
example : tests check_7d6005b5c16f_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文节选
第十条（节选）　劳动保障监察的内容：（一）用人单位制定劳动和社会保障管理规章制度和备案审查情况；（二）订立劳动合同和集体合同情况；（三）遵守工作时间和休息、休假制度情况；（四）职工工资支付和最低工资保障情况；（五）遵守女职工和未成年工特殊保护规定情况；（六）遵守职业培训、技能鉴定和职业资格证书规定情况；（七）遵守社会保险登记、申报和缴费等有关规定情况；（八）承办境外承包工程、对外劳务合作、公民个人出境就业的机构维护境外就业人员合法权益的情况；（九）法律、法规规定的其他内容。
列举事项的分项归属
-/
def check_693524add130_10 : Rule :=
  ⟨"劳动保障监察的内容：", .candidate, ["用人单位制定劳动和社会保障管理规章制度和备案审查情况", "订立劳动合同和集体合同情况", "遵守工作时间和休息、休假制度情况", "职工工资支付和最低工资保障情况", "遵守女职工和未成年工特殊保护规定情况", "遵守职业培训、技能鉴定和职业资格证书规定情况", "遵守社会保险登记、申报和缴费等有关规定情况", "承办境外承包工程、对外劳务合作、公民个人出境就业的机构维护境外就业人员合法权益的情况", "法律、法规规定的其他内容"]⟩
theorem rule_693524add130_10 (e : Evidence) :
    confirmed check_693524add130_10 e = true ↔ e.sameCase = true ∧ e.common check_693524add130_10.head = .yes ∧
      (∃ s ∈ check_693524add130_10.items, matched check_693524add130_10 e s = true) ∧
      (requiresAll check_693524add130_10.mode = true → ∀ s ∈ check_693524add130_10.items, accounted check_693524add130_10 e s = true) :=
  confirmed_iff check_693524add130_10 e
set_option maxRecDepth 4096 in
example : tests check_693524add130_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第三十四条（节选）　县级以上人民代表大会常务委员会对发展规划实施情况中期评估和总结评估的监督重点是：（一）本级人民代表大会批准的发展规划决议落实情况；（二）主要目标特别是约束性指标完成情况、重大战略任务和重大工程项目进展情况、重大政策举措落实情况；（三）发展规划实施过程中存在的主要困难、问题及其原因，未达到预期进度指标和任务的有关情况；（四）推动发展规划顺利完成的政策和措施。
列举事项的分项归属
-/
def check_d8803f276de1_34 : Rule :=
  ⟨"县级以上人民代表大会常务委员会对发展规划实施情况中期评估和总结评估的监督重点是：", .candidate, ["本级人民代表大会批准的发展规划决议落实情况", "主要目标特别是约束性指标完成情况、重大战略任务和重大工程项目进展情况、重大政策举措落实情况", "发展规划实施过程中存在的主要困难、问题及其原因，未达到预期进度指标和任务的有关情况", "推动发展规划顺利完成的政策和措施"]⟩
theorem rule_d8803f276de1_34 (e : Evidence) :
    confirmed check_d8803f276de1_34 e = true ↔ e.sameCase = true ∧ e.common check_d8803f276de1_34.head = .yes ∧
      (∃ s ∈ check_d8803f276de1_34.items, matched check_d8803f276de1_34 e s = true) ∧
      (requiresAll check_d8803f276de1_34.mode = true → ∀ s ∈ check_d8803f276de1_34.items, accounted check_d8803f276de1_34 e s = true) :=
  confirmed_iff check_d8803f276de1_34 e
set_option maxRecDepth 4096 in
example : tests check_d8803f276de1_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第十二条（节选）　土地使用权出让前，县级以上人民政府土地管理部门应会同有关部门向申请用地者提供下列资料：（一）土地的位置、面积、四至、地图、地上地下现状和基础设施情况；（二）土地用途、建筑密度、容积率和净空限制；（三）环境保护、绿化、交通、抗震等要求；（四）出让年限和方式；（五）其他与土地使用权出让有关的资料。
列举事项的分项归属
-/
def check_169e13b00238_12 : Rule :=
  ⟨"土地使用权出让前，县级以上人民政府土地管理部门应会同有关部门向申请用地者提供下列资料：", .candidate, ["土地的位置、面积、四至、地图、地上地下现状和基础设施情况", "土地用途、建筑密度、容积率和净空限制", "环境保护、绿化、交通、抗震等要求", "出让年限和方式", "其他与土地使用权出让有关的资料"]⟩
theorem rule_169e13b00238_12 (e : Evidence) :
    confirmed check_169e13b00238_12 e = true ↔ e.sameCase = true ∧ e.common check_169e13b00238_12.head = .yes ∧
      (∃ s ∈ check_169e13b00238_12.items, matched check_169e13b00238_12 e s = true) ∧
      (requiresAll check_169e13b00238_12.mode = true → ∀ s ∈ check_169e13b00238_12.items, accounted check_169e13b00238_12 e s = true) :=
  confirmed_iff check_169e13b00238_12 e
set_option maxRecDepth 4096 in
example : tests check_169e13b00238_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第二十五条（节选）　财政经济工作监督，是指常务委员会依法对下列事项进行监督：（一）审查和批准本级决算；（二）国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况；（三）预算执行情况；（四）审查和批准国民经济和社会发展五年规划纲要、计划的调整方案；（五）审查和批准预算调整方案；（六）国有资产管理情况；（七）政府债务管理情况；（八）金融工作情况；（九）预算执行和其他财政收支的审计工作情况、审计查出问题整改情况；（十）财政经济领域其他重要事项。
列举事项的分项归属
-/
def check_139da42093eb_25 : Rule :=
  ⟨"财政经济工作监督，是指常务委员会依法对下列事项进行监督：", .candidate, ["审查和批准本级决算", "国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况", "预算执行情况", "审查和批准国民经济和社会发展五年规划纲要、计划的调整方案", "审查和批准预算调整方案", "国有资产管理情况", "政府债务管理情况", "金融工作情况", "预算执行和其他财政收支的审计工作情况、审计查出问题整改情况", "财政经济领域其他重要事项"]⟩
theorem rule_139da42093eb_25 (e : Evidence) :
    confirmed check_139da42093eb_25 e = true ↔ e.sameCase = true ∧ e.common check_139da42093eb_25.head = .yes ∧
      (∃ s ∈ check_139da42093eb_25.items, matched check_139da42093eb_25 e s = true) ∧
      (requiresAll check_139da42093eb_25.mode = true → ∀ s ∈ check_139da42093eb_25.items, accounted check_139da42093eb_25 e s = true) :=
  confirmed_iff check_139da42093eb_25 e
set_option maxRecDepth 4096 in
example : tests check_139da42093eb_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第三十九条（节选）　县级以上人民政府水行政主管部门及其水政监督检查人员履行本办法规定的监督检查职责时，有权采取下列措施：（一）要求被检查单位提供有关文件、证照、资料；（二）要求被检查单位就执行本办法的有关问题作出说明；（三）进入被检查单位的生产场所进行调查；（四）责令被检查单位停止违反本办法的行为，履行法定义务。
列举事项的分项归属
-/
def check_3241d34b8d9a_39 : Rule :=
  ⟨"县级以上人民政府水行政主管部门及其水政监督检查人员履行本办法规定的监督检查职责时，有权采取下列措施：", .candidate, ["要求被检查单位提供有关文件、证照、资料", "要求被检查单位就执行本办法的有关问题作出说明", "进入被检查单位的生产场所进行调查", "责令被检查单位停止违反本办法的行为，履行法定义务"]⟩
theorem rule_3241d34b8d9a_39 (e : Evidence) :
    confirmed check_3241d34b8d9a_39 e = true ↔ e.sameCase = true ∧ e.common check_3241d34b8d9a_39.head = .yes ∧
      (∃ s ∈ check_3241d34b8d9a_39.items, matched check_3241d34b8d9a_39 e s = true) ∧
      (requiresAll check_3241d34b8d9a_39.mode = true → ∀ s ∈ check_3241d34b8d9a_39.items, accounted check_3241d34b8d9a_39 e s = true) :=
  confirmed_iff check_3241d34b8d9a_39 e
set_option maxRecDepth 4096 in
example : tests check_3241d34b8d9a_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第二十一条（节选）　开采下列矿产资源的，由省辖市地质矿产管理部门审批，并颁发采矿许可证：（一）开采本办法第二十条规定以外的，其可供开采的矿产储量规模为小型的矿产资源；（二）省地质矿产主管部门授权审批登记的矿产资源；（三）矿区范围跨县（市、区）行政区域的矿产资源。
列举事项的分项归属
-/
def check_82a48a07c49f_21 : Rule :=
  ⟨"开采下列矿产资源的，由省辖市地质矿产管理部门审批，并颁发采矿许可证：", .candidate, ["开采本办法第二十条规定以外的，其可供开采的矿产储量规模为小型的矿产资源", "省地质矿产主管部门授权审批登记的矿产资源", "矿区范围跨县（市、区）行政区域的矿产资源"]⟩
theorem rule_82a48a07c49f_21 (e : Evidence) :
    confirmed check_82a48a07c49f_21 e = true ↔ e.sameCase = true ∧ e.common check_82a48a07c49f_21.head = .yes ∧
      (∃ s ∈ check_82a48a07c49f_21.items, matched check_82a48a07c49f_21 e s = true) ∧
      (requiresAll check_82a48a07c49f_21.mode = true → ∀ s ∈ check_82a48a07c49f_21.items, accounted check_82a48a07c49f_21 e s = true) :=
  confirmed_iff check_82a48a07c49f_21 e
set_option maxRecDepth 4096 in
example : tests check_82a48a07c49f_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第十三条（节选）　工伤保险基金用于下列支出项目：（一）工伤保险待遇；（二）劳动能力鉴定费；（三）工伤预防费；（四）法律、法规规定的用于工伤保险的其他费用。
列举事项的分项归属
-/
def check_8c347c7af640_13 : Rule :=
  ⟨"工伤保险基金用于下列支出项目：", .candidate, ["工伤保险待遇", "劳动能力鉴定费", "工伤预防费", "法律、法规规定的用于工伤保险的其他费用"]⟩
theorem rule_8c347c7af640_13 (e : Evidence) :
    confirmed check_8c347c7af640_13 e = true ↔ e.sameCase = true ∧ e.common check_8c347c7af640_13.head = .yes ∧
      (∃ s ∈ check_8c347c7af640_13.items, matched check_8c347c7af640_13 e s = true) ∧
      (requiresAll check_8c347c7af640_13.mode = true → ∀ s ∈ check_8c347c7af640_13.items, accounted check_8c347c7af640_13 e s = true) :=
  confirmed_iff check_8c347c7af640_13 e
set_option maxRecDepth 4096 in
example : tests check_8c347c7af640_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第二十一条（节选）　政府投资建设项目前期准备阶段审计的内容：（一）建设规模和建设标准是否和经批准的可行性研究报告相符；（二）政府投资的建设资金到位情况；（三）征地、拆迁费用支出情况；（四）供水、供电、道路、通讯和场地平整等前期费用支出情况。
列举事项的分项归属
-/
def check_53c7c4463d2e_21 : Rule :=
  ⟨"政府投资建设项目前期准备阶段审计的内容：", .candidate, ["建设规模和建设标准是否和经批准的可行性研究报告相符", "政府投资的建设资金到位情况", "征地、拆迁费用支出情况", "供水、供电、道路、通讯和场地平整等前期费用支出情况"]⟩
theorem rule_53c7c4463d2e_21 (e : Evidence) :
    confirmed check_53c7c4463d2e_21 e = true ↔ e.sameCase = true ∧ e.common check_53c7c4463d2e_21.head = .yes ∧
      (∃ s ∈ check_53c7c4463d2e_21.items, matched check_53c7c4463d2e_21 e s = true) ∧
      (requiresAll check_53c7c4463d2e_21.mode = true → ∀ s ∈ check_53c7c4463d2e_21.items, accounted check_53c7c4463d2e_21 e s = true) :=
  confirmed_iff check_53c7c4463d2e_21 e
set_option maxRecDepth 4096 in
example : tests check_53c7c4463d2e_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第二十二条（节选）　政府投资建设项目预算执行情况审计的内容：（一）项目资金使用情况；（二）项目合同中与建设资金相关条款内容及履行情况；（三）现场签证及设计变更情况；（四）工程造价情况；（五）项目设备、材料等物资采购情况；（六）项目的财务收支情况；（七）项目的勘察、设计、施工、监理、采购、供货、咨询、代理等单位收费情况。
列举事项的分项归属
-/
def check_53c7c4463d2e_22 : Rule :=
  ⟨"政府投资建设项目预算执行情况审计的内容：", .candidate, ["项目资金使用情况", "项目合同中与建设资金相关条款内容及履行情况", "现场签证及设计变更情况", "工程造价情况", "项目设备、材料等物资采购情况", "项目的财务收支情况", "项目的勘察、设计、施工、监理、采购、供货、咨询、代理等单位收费情况"]⟩
theorem rule_53c7c4463d2e_22 (e : Evidence) :
    confirmed check_53c7c4463d2e_22 e = true ↔ e.sameCase = true ∧ e.common check_53c7c4463d2e_22.head = .yes ∧
      (∃ s ∈ check_53c7c4463d2e_22.items, matched check_53c7c4463d2e_22 e s = true) ∧
      (requiresAll check_53c7c4463d2e_22.mode = true → ∀ s ∈ check_53c7c4463d2e_22.items, accounted check_53c7c4463d2e_22 e s = true) :=
  confirmed_iff check_53c7c4463d2e_22 e
set_option maxRecDepth 4096 in
example : tests check_53c7c4463d2e_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第二十三条（节选）　政府投资建设项目竣工决算审计的内容：（一）竣工决算报告的真实、合法情况；（二）项目规模及总投资预算的执行和资金到位情况；（三）征地拆迁、勘察、设计、监理、采购、供货、咨询、代理等费用支出情况；（四）招标、投标的财务收支情况；（五）建筑安装工程投资、设备投资、待摊投资、其他投资和分摊、转出、核销情况，建设单位的管理费提取和支出情况；（六）交付使用资产情况；（七）项目收入的来源、分配、上缴和留成使用情况；（八）工程造价及工程价款结算和支付情况；（九）税费的缴纳情况；（十）项目尾工工程的未完工程量和预留建设资金情况；（十一）现场签证和设计变更情况；（十二）法律、法规规定需要审计的其他事项。
列举事项的分项归属
-/
def check_53c7c4463d2e_23 : Rule :=
  ⟨"政府投资建设项目竣工决算审计的内容：", .candidate, ["竣工决算报告的真实、合法情况", "项目规模及总投资预算的执行和资金到位情况", "征地拆迁、勘察、设计、监理、采购、供货、咨询、代理等费用支出情况", "招标、投标的财务收支情况", "建筑安装工程投资、设备投资、待摊投资、其他投资和分摊、转出、核销情况，建设单位的管理费提取和支出情况", "交付使用资产情况", "项目收入的来源、分配、上缴和留成使用情况", "工程造价及工程价款结算和支付情况", "税费的缴纳情况", "项目尾工工程的未完工程量和预留建设资金情况", "现场签证和设计变更情况", "法律、法规规定需要审计的其他事项"]⟩
theorem rule_53c7c4463d2e_23 (e : Evidence) :
    confirmed check_53c7c4463d2e_23 e = true ↔ e.sameCase = true ∧ e.common check_53c7c4463d2e_23.head = .yes ∧
      (∃ s ∈ check_53c7c4463d2e_23.items, matched check_53c7c4463d2e_23 e s = true) ∧
      (requiresAll check_53c7c4463d2e_23.mode = true → ∀ s ∈ check_53c7c4463d2e_23.items, accounted check_53c7c4463d2e_23 e s = true) :=
  confirmed_iff check_53c7c4463d2e_23 e
set_option maxRecDepth 4096 in
example : tests check_53c7c4463d2e_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第三十八条（节选）　县级以上人民代表大会有关专门委员会对决算草案初步审查的主要内容：（一）决算编制是否符合有关法律、法规的规定；（二）预算收支总体情况；（三）部门决算草案；（四）支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况；（五）结转资金使用情况；（六）资金结余情况；（七）预算调整变化情况；（八）财政转移支付安排执行情况；（九）政府债务的规模、结构、使用和偿还等情况；（十）预备费使用情况；（十一）超收收入的安排情况，预算稳定调节基金、预算周转金的规模和使用情况；（十二）预算绩效管理工作开展情况；（十三）本级人民代表大会批准的预算决议落实情况；（十四）其他与决算有关的重要情况。
列举事项的分项归属
-/
def check_cf2a0aa1c7dd_38 : Rule :=
  ⟨"县级以上人民代表大会有关专门委员会对决算草案初步审查的主要内容：", .candidate, ["决算编制是否符合有关法律、法规的规定", "预算收支总体情况", "部门决算草案", "支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况", "结转资金使用情况", "资金结余情况", "预算调整变化情况", "财政转移支付安排执行情况", "政府债务的规模、结构、使用和偿还等情况", "预备费使用情况", "超收收入的安排情况，预算稳定调节基金、预算周转金的规模和使用情况", "预算绩效管理工作开展情况", "本级人民代表大会批准的预算决议落实情况", "其他与决算有关的重要情况"]⟩
theorem rule_cf2a0aa1c7dd_38 (e : Evidence) :
    confirmed check_cf2a0aa1c7dd_38 e = true ↔ e.sameCase = true ∧ e.common check_cf2a0aa1c7dd_38.head = .yes ∧
      (∃ s ∈ check_cf2a0aa1c7dd_38.items, matched check_cf2a0aa1c7dd_38 e s = true) ∧
      (requiresAll check_cf2a0aa1c7dd_38.mode = true → ∀ s ∈ check_cf2a0aa1c7dd_38.items, accounted check_cf2a0aa1c7dd_38 e s = true) :=
  confirmed_iff check_cf2a0aa1c7dd_38 e
set_option maxRecDepth 4096 in
example : tests check_cf2a0aa1c7dd_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
