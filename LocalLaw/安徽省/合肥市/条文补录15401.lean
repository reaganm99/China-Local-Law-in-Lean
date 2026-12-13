import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第二十六条（节选）　在下列情形下发生的学生人身伤害事故，学校行为并无不当的，不承担责任，事故责任应当依法认定：（一）在学生自行上学、放学、返校、离校途中发生的；（二）在学生自行外出或者擅自离校期间发生的；（三）在放学后、节假日或者假期等学校工作时间以外，学生自行滞留学校或者自行到校发生的；（四）其他在学校管理职责范围外发生的。
连续编号分项核对·列举事项的分项归属
-/
def check_44043b58d5e1_26 : Rule :=
  ⟨"在下列情形下发生的学生人身伤害事故，学校行为并无不当的，不承担责任，事故责任应当依法认定：", .candidate, ["在学生自行上学、放学、返校、离校途中发生的", "在学生自行外出或者擅自离校期间发生的", "在放学后、节假日或者假期等学校工作时间以外，学生自行滞留学校或者自行到校发生的", "其他在学校管理职责范围外发生的"]⟩
theorem rule_44043b58d5e1_26 (e : Evidence) :
    confirmed check_44043b58d5e1_26 e = true ↔ e.sameCase = true ∧ e.common check_44043b58d5e1_26.head = .yes ∧
      (∃ s ∈ check_44043b58d5e1_26.items, matched check_44043b58d5e1_26 e s = true) ∧
      (requiresAll check_44043b58d5e1_26.mode = true → ∀ s ∈ check_44043b58d5e1_26.items, accounted check_44043b58d5e1_26 e s = true) :=
  confirmed_iff check_44043b58d5e1_26 e
set_option maxRecDepth 4096 in
example : tests check_44043b58d5e1_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第十三条（节选）　公安机关对下列行为应当即时制止、依法处理，并将处理结果通报有关单位和个人：（一）哄抢企业财物；（二）滋扰、冲击企业正常生产经营活动；（三）强揽工程、强行装卸、强买强卖；（四）侵犯投资者、生产经营者人身和财产权益；（五）其他侵犯投资者、生产经营者合法权益的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_ff2f8f34ec24_13 : Rule :=
  ⟨"公安机关对下列行为应当即时制止、依法处理，并将处理结果通报有关单位和个人：", .candidate, ["哄抢企业财物", "滋扰、冲击企业正常生产经营活动", "强揽工程、强行装卸、强买强卖", "侵犯投资者、生产经营者人身和财产权益", "其他侵犯投资者、生产经营者合法权益的行为"]⟩
theorem rule_ff2f8f34ec24_13 (e : Evidence) :
    confirmed check_ff2f8f34ec24_13 e = true ↔ e.sameCase = true ∧ e.common check_ff2f8f34ec24_13.head = .yes ∧
      (∃ s ∈ check_ff2f8f34ec24_13.items, matched check_ff2f8f34ec24_13 e s = true) ∧
      (requiresAll check_ff2f8f34ec24_13.mode = true → ∀ s ∈ check_ff2f8f34ec24_13.items, accounted check_ff2f8f34ec24_13 e s = true) :=
  confirmed_iff check_ff2f8f34ec24_13 e
set_option maxRecDepth 4096 in
example : tests check_ff2f8f34ec24_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第十八条（节选）　市、县（市）区人民政府应当制定措施，鼓励、引导各类金融机构按照有关规定做好下列工作：（一）设立绿色通道，提高贷款效率；（二）扩大对民营企业信用贷款规模，发展免担保、免抵押的信用贷款业务，提供多种便利的信贷产品；（三）对市场前景好、经营诚信但暂时有困难的民营企业，不随意停贷、压贷、抽贷、断贷；（四）开展支持小微企业再贷款、小微企业金融债券、知识产权质押融资等业务，对民营小微企业融资担保给予降低费用、奖励和补贴；（五）增加再贷款再贴现额度，提高对民营企业的贷款占新增公司类贷款的比例；（六）逐步实行无还本续贷，提高中长期贷款比例，根据民营经济组织需求合理确定流动资金贷款期限。
连续编号分项核对·列举事项的分项归属
-/
def check_a9054735f30c_18 : Rule :=
  ⟨"市、县（市）区人民政府应当制定措施，鼓励、引导各类金融机构按照有关规定做好下列工作：", .candidate, ["设立绿色通道，提高贷款效率", "扩大对民营企业信用贷款规模，发展免担保、免抵押的信用贷款业务，提供多种便利的信贷产品", "对市场前景好、经营诚信但暂时有困难的民营企业，不随意停贷、压贷、抽贷、断贷", "开展支持小微企业再贷款、小微企业金融债券、知识产权质押融资等业务，对民营小微企业融资担保给予降低费用、奖励和补贴", "增加再贷款再贴现额度，提高对民营企业的贷款占新增公司类贷款的比例", "逐步实行无还本续贷，提高中长期贷款比例，根据民营经济组织需求合理确定流动资金贷款期限"]⟩
theorem rule_a9054735f30c_18 (e : Evidence) :
    confirmed check_a9054735f30c_18 e = true ↔ e.sameCase = true ∧ e.common check_a9054735f30c_18.head = .yes ∧
      (∃ s ∈ check_a9054735f30c_18.items, matched check_a9054735f30c_18 e s = true) ∧
      (requiresAll check_a9054735f30c_18.mode = true → ∀ s ∈ check_a9054735f30c_18.items, accounted check_a9054735f30c_18 e s = true) :=
  confirmed_iff check_a9054735f30c_18 e
set_option maxRecDepth 4096 in
example : tests check_a9054735f30c_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第十五条（节选）　公园设计应当以人为本、尊重科学、顺应自然、低碳环保，符合有关标准、规范以及功能完善、方便群众的要求，并遵守下列规定：（一）严格控制公园内建筑物、构筑物等配套设施设备建设，绿化用地面积不得少于公园陆地总面积的百分之六十五；（二）严格控制游乐设施的设置，严格控制大广场、大草坪、大水面等；（三）新建公园按照有关要求具备文化娱乐、科普教育、健身休闲、调蓄防涝、防灾避险等综合功能，并在改造提升、扩建时不断完善；（四）融合本地历史、文化、艺术、时代特征、民族特色、传统工艺；（五）保护自然山体、水体、地形、地貌以及湿地、生物物种等资源和风貌；（六）以本地植物、适生植物等培育的健康、全冠、适龄的苗木造景，合理配植乔灌草等，确保物种多样、季相丰富、景观优美；（七）按照规定配备老年人、儿童、残疾人休憩活动空间和设施，座椅、无障碍设施、慢行系统等满足使用需求；（八）法律、法规规定的其他要求。
连续编号分项核对·逐项要求的履行记录
-/
def check_d615cb1ded8d_15 : Rule :=
  ⟨"公园设计应当以人为本、尊重科学、顺应自然、低碳环保，符合有关标准、规范以及功能完善、方便群众的要求，并遵守下列规定：", .duty, ["严格控制公园内建筑物、构筑物等配套设施设备建设，绿化用地面积不得少于公园陆地总面积的百分之六十五", "严格控制游乐设施的设置，严格控制大广场、大草坪、大水面等", "新建公园按照有关要求具备文化娱乐、科普教育、健身休闲、调蓄防涝、防灾避险等综合功能，并在改造提升、扩建时不断完善", "融合本地历史、文化、艺术、时代特征、民族特色、传统工艺", "保护自然山体、水体、地形、地貌以及湿地、生物物种等资源和风貌", "以本地植物、适生植物等培育的健康、全冠、适龄的苗木造景，合理配植乔灌草等，确保物种多样、季相丰富、景观优美", "按照规定配备老年人、儿童、残疾人休憩活动空间和设施，座椅、无障碍设施、慢行系统等满足使用需求", "法律、法规规定的其他要求"]⟩
theorem rule_d615cb1ded8d_15 (e : Evidence) :
    confirmed check_d615cb1ded8d_15 e = true ↔ e.sameCase = true ∧ e.common check_d615cb1ded8d_15.head = .yes ∧
      (∃ s ∈ check_d615cb1ded8d_15.items, matched check_d615cb1ded8d_15 e s = true) ∧
      (requiresAll check_d615cb1ded8d_15.mode = true → ∀ s ∈ check_d615cb1ded8d_15.items, accounted check_d615cb1ded8d_15 e s = true) :=
  confirmed_iff check_d615cb1ded8d_15 e
set_option maxRecDepth 4096 in
example : tests check_d615cb1ded8d_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第二十二条（节选）　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式依法取得国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当持下列材料向城乡规划主管部门申请办理选址意见书：（一）拟建工程的相关证明文件；（二）依据测绘成果绘制的规定比例尺现状地形图；（三）法律、法规、规章规定的其他材料。
连续编号分项核对·列举事项的分项归属
-/
def check_17f0adbb0342_22 : Rule :=
  ⟨"按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式依法取得国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当持下列材料向城乡规划主管部门申请办理选址意见书：", .candidate, ["拟建工程的相关证明文件", "依据测绘成果绘制的规定比例尺现状地形图", "法律、法规、规章规定的其他材料"]⟩
theorem rule_17f0adbb0342_22 (e : Evidence) :
    confirmed check_17f0adbb0342_22 e = true ↔ e.sameCase = true ∧ e.common check_17f0adbb0342_22.head = .yes ∧
      (∃ s ∈ check_17f0adbb0342_22.items, matched check_17f0adbb0342_22 e s = true) ∧
      (requiresAll check_17f0adbb0342_22.mode = true → ∀ s ∈ check_17f0adbb0342_22.items, accounted check_17f0adbb0342_22 e s = true) :=
  confirmed_iff check_17f0adbb0342_22 e
set_option maxRecDepth 4096 in
example : tests check_17f0adbb0342_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第二十五条（节选）　在城市、镇规划区内以划拨方式依法取得国有土地使用权的建设项目，在申请划拨土地前，建设单位应当持下列材料向城乡规划主管部门申请办理建设用地规划许可证：（一）选址意见书；（二）建设工程批准、核准、备案文件；（三）依据测绘成果绘制的规定比例尺现状地形图；（四）法律、法规、规章规定的其他材料。
连续编号分项核对·列举事项的分项归属
-/
def check_17f0adbb0342_25 : Rule :=
  ⟨"在城市、镇规划区内以划拨方式依法取得国有土地使用权的建设项目，在申请划拨土地前，建设单位应当持下列材料向城乡规划主管部门申请办理建设用地规划许可证：", .candidate, ["选址意见书", "建设工程批准、核准、备案文件", "依据测绘成果绘制的规定比例尺现状地形图", "法律、法规、规章规定的其他材料"]⟩
theorem rule_17f0adbb0342_25 (e : Evidence) :
    confirmed check_17f0adbb0342_25 e = true ↔ e.sameCase = true ∧ e.common check_17f0adbb0342_25.head = .yes ∧
      (∃ s ∈ check_17f0adbb0342_25.items, matched check_17f0adbb0342_25 e s = true) ∧
      (requiresAll check_17f0adbb0342_25.mode = true → ∀ s ∈ check_17f0adbb0342_25.items, accounted check_17f0adbb0342_25 e s = true) :=
  confirmed_iff check_17f0adbb0342_25 e
set_option maxRecDepth 4096 in
example : tests check_17f0adbb0342_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第二十六条（节选）　以出让方式依法取得国有土地使用权的建设项目，在签订国有土地使用权出让合同后，建设单位应当持下列材料向城乡规划主管部门申请办理建设用地规划许可证：（一）建设工程批准、核准、备案文件；（二）国有土地使用权出让合同；（三）依据测绘成果绘制的规定比例尺现状地形图；（四）法律、法规、规章规定的其他材料。
连续编号分项核对·列举事项的分项归属
-/
def check_17f0adbb0342_26 : Rule :=
  ⟨"以出让方式依法取得国有土地使用权的建设项目，在签订国有土地使用权出让合同后，建设单位应当持下列材料向城乡规划主管部门申请办理建设用地规划许可证：", .candidate, ["建设工程批准、核准、备案文件", "国有土地使用权出让合同", "依据测绘成果绘制的规定比例尺现状地形图", "法律、法规、规章规定的其他材料"]⟩
theorem rule_17f0adbb0342_26 (e : Evidence) :
    confirmed check_17f0adbb0342_26 e = true ↔ e.sameCase = true ∧ e.common check_17f0adbb0342_26.head = .yes ∧
      (∃ s ∈ check_17f0adbb0342_26.items, matched check_17f0adbb0342_26 e s = true) ∧
      (requiresAll check_17f0adbb0342_26.mode = true → ∀ s ∈ check_17f0adbb0342_26.items, accounted check_17f0adbb0342_26 e s = true) :=
  confirmed_iff check_17f0adbb0342_26 e
set_option maxRecDepth 4096 in
example : tests check_17f0adbb0342_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第二十六条（节选）　市、县（市）区人民政府应当为符合条件的老年人提供下列服务：（一）为符合规定条件的老年人参加城乡居民基本医疗保险个人缴费提供补贴；（二）为享受最低生活保障的老年人和经济困难的孤寡老年人优先分配保障性住房；（三）为经济困难且生活长期不能自理的老年人，根据失能程度给予护理补贴或者购买护理服务；（四）为经济困难等符合法定条件的老年人提供法律援助服务；（五）为行动不便、患病残疾老年人申请公证提供上门预约服务；（六）为六十五周岁以上老年人建立个人健康档案，提供每年一次的免费常规体检，为特困供养老年人提供免费医疗护理服务；（七）为八十周岁以上高龄老年人发放高龄津贴；（八）为一百周岁以上老年人建立长寿档案，发放长寿保健费；（九）国家和地方规定的其他服务。
连续编号分项核对·逐项要求的履行记录
-/
def check_de787ca0874e_26 : Rule :=
  ⟨"市、县（市）区人民政府应当为符合条件的老年人提供下列服务：", .duty, ["为符合规定条件的老年人参加城乡居民基本医疗保险个人缴费提供补贴", "为享受最低生活保障的老年人和经济困难的孤寡老年人优先分配保障性住房", "为经济困难且生活长期不能自理的老年人，根据失能程度给予护理补贴或者购买护理服务", "为经济困难等符合法定条件的老年人提供法律援助服务", "为行动不便、患病残疾老年人申请公证提供上门预约服务", "为六十五周岁以上老年人建立个人健康档案，提供每年一次的免费常规体检，为特困供养老年人提供免费医疗护理服务", "为八十周岁以上高龄老年人发放高龄津贴", "为一百周岁以上老年人建立长寿档案，发放长寿保健费", "国家和地方规定的其他服务"]⟩
theorem rule_de787ca0874e_26 (e : Evidence) :
    confirmed check_de787ca0874e_26 e = true ↔ e.sameCase = true ∧ e.common check_de787ca0874e_26.head = .yes ∧
      (∃ s ∈ check_de787ca0874e_26.items, matched check_de787ca0874e_26 e s = true) ∧
      (requiresAll check_de787ca0874e_26.mode = true → ∀ s ∈ check_de787ca0874e_26.items, accounted check_de787ca0874e_26 e s = true) :=
  confirmed_iff check_de787ca0874e_26 e
set_option maxRecDepth 4096 in
example : tests check_de787ca0874e_26 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第八条（节选）　工会应当依法对用人单位执行劳动法律、法规的下列情况进行监督：（一）劳动合同的订立、履行、变更、解除、终止；（二）集体合同的履行；（三）工资支付形式和发放时间、加班工资、最低工资标准等有关工资报酬；（四）社会保险；（五）工作时间、休息休假；（六）劳动保护、劳动安全卫生、职工伤亡事故和职业病处理；（七）女职工、未成年工、残疾职工特殊保护规定；（八）劳动者平等就业、同工同酬、培训和职业技能考核；（九）法律、法规规定的其他情况。
连续编号分项核对·列举事项的分项归属
-/
def check_d12ec12d1618_8 : Rule :=
  ⟨"工会应当依法对用人单位执行劳动法律、法规的下列情况进行监督：", .candidate, ["劳动合同的订立、履行、变更、解除、终止", "集体合同的履行", "工资支付形式和发放时间、加班工资、最低工资标准等有关工资报酬", "社会保险", "工作时间、休息休假", "劳动保护、劳动安全卫生、职工伤亡事故和职业病处理", "女职工、未成年工、残疾职工特殊保护规定", "劳动者平等就业、同工同酬、培训和职业技能考核", "法律、法规规定的其他情况"]⟩
theorem rule_d12ec12d1618_8 (e : Evidence) :
    confirmed check_d12ec12d1618_8 e = true ↔ e.sameCase = true ∧ e.common check_d12ec12d1618_8.head = .yes ∧
      (∃ s ∈ check_d12ec12d1618_8.items, matched check_d12ec12d1618_8 e s = true) ∧
      (requiresAll check_d12ec12d1618_8.mode = true → ∀ s ∈ check_d12ec12d1618_8.items, accounted check_d12ec12d1618_8 e s = true) :=
  confirmed_iff check_d12ec12d1618_8 e
set_option maxRecDepth 4096 in
example : tests check_d12ec12d1618_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第十四条（节选）　政府举办的学校建设资金由下列渠道筹措：（一）市、区人民政府的财政拨款；（二）市人民政府从土地净收益中按照一定比例提取的学校建设资金，并随土地净收益增加同比增长；（三）依法征收的教育费附加、地方教育附加；（四）企业、社会组织和个人的捐资；（五）其他渠道。
连续编号分项核对·列举事项的分项归属
-/
def check_86919fe9a9e0_14 : Rule :=
  ⟨"政府举办的学校建设资金由下列渠道筹措：", .candidate, ["市、区人民政府的财政拨款", "市人民政府从土地净收益中按照一定比例提取的学校建设资金，并随土地净收益增加同比增长", "依法征收的教育费附加、地方教育附加", "企业、社会组织和个人的捐资", "其他渠道"]⟩
theorem rule_86919fe9a9e0_14 (e : Evidence) :
    confirmed check_86919fe9a9e0_14 e = true ↔ e.sameCase = true ∧ e.common check_86919fe9a9e0_14.head = .yes ∧
      (∃ s ∈ check_86919fe9a9e0_14.items, matched check_86919fe9a9e0_14 e s = true) ∧
      (requiresAll check_86919fe9a9e0_14.mode = true → ∀ s ∈ check_86919fe9a9e0_14.items, accounted check_86919fe9a9e0_14 e s = true) :=
  confirmed_iff check_86919fe9a9e0_14 e
set_option maxRecDepth 4096 in
example : tests check_86919fe9a9e0_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第二十一条（节选）　有关部门和负责人在道路测试、示范应用监督管理工作中出现失误，符合下列条件的，不作负面评价：（一）未违反法律、法规禁止性、义务性规定；（二）决策程序符合法律、法规规定；（三）勤勉尽责、未牟取私利；（四）主动挽回损失、消除不良影响或者有效阻止危害结果发生。
连续编号分项核对·列举事项的分项归属
-/
def check_58d4255729b2_21 : Rule :=
  ⟨"有关部门和负责人在道路测试、示范应用监督管理工作中出现失误，符合下列条件的，不作负面评价：", .candidate, ["未违反法律、法规禁止性、义务性规定", "决策程序符合法律、法规规定", "勤勉尽责、未牟取私利", "主动挽回损失、消除不良影响或者有效阻止危害结果发生"]⟩
theorem rule_58d4255729b2_21 (e : Evidence) :
    confirmed check_58d4255729b2_21 e = true ↔ e.sameCase = true ∧ e.common check_58d4255729b2_21.head = .yes ∧
      (∃ s ∈ check_58d4255729b2_21.items, matched check_58d4255729b2_21 e s = true) ∧
      (requiresAll check_58d4255729b2_21.mode = true → ∀ s ∈ check_58d4255729b2_21.items, accounted check_58d4255729b2_21 e s = true) :=
  confirmed_iff check_58d4255729b2_21 e
set_option maxRecDepth 4096 in
example : tests check_58d4255729b2_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第十五条（节选）　下列路段和区域不得设置机动车路内停车泊位：（一）城市快速路、主干道以及其他交通流量大的城市道路；（二）已建成能够提供充足车位的机动车公共停车场周边一定范围；（三）消防车通道、无障碍设施通道、医疗救护通道；（四）法律、法规禁止机动车临时停放的路段和区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_f48c7f0b6012_15 : Rule :=
  ⟨"下列路段和区域不得设置机动车路内停车泊位：", .prohibited, ["城市快速路、主干道以及其他交通流量大的城市道路", "已建成能够提供充足车位的机动车公共停车场周边一定范围", "消防车通道、无障碍设施通道、医疗救护通道", "法律、法规禁止机动车临时停放的路段和区域"]⟩
theorem rule_f48c7f0b6012_15 (e : Evidence) :
    confirmed check_f48c7f0b6012_15 e = true ↔ e.sameCase = true ∧ e.common check_f48c7f0b6012_15.head = .yes ∧
      (∃ s ∈ check_f48c7f0b6012_15.items, matched check_f48c7f0b6012_15 e s = true) ∧
      (requiresAll check_f48c7f0b6012_15.mode = true → ∀ s ∈ check_f48c7f0b6012_15.items, accounted check_f48c7f0b6012_15 e s = true) :=
  confirmed_iff check_f48c7f0b6012_15 e
set_option maxRecDepth 4096 in
example : tests check_f48c7f0b6012_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第十八条（节选）　燃气经营企业应当按照规定向燃气用户提供服务，建立健全用户服务制度，规范服务行为，并遵守下列规定：（一）建立安全管理机构，制定安全管理制度和安全事故应急预案；（二）主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；（三）公布涉及用户权益的办理条件、程序以及热线电话等信息，按照服务标准和承诺为用户提供服务；（四）制定用户安全用气规定，向用户发放安全用气资料；（五）按照国家或者行业对燃气热值、组份、嗅味、压力和重量、残液的规定供气；（六）保证安全稳定供气，不得无故停止供气；（七）委托具备国家规定的资质条件的机构，对本企业的安全生产条件每三年进行一次安全评价，提出安全评价报告，安全评价报告的内容应当包括对安全生产条件存在的问题进行整改的方案；（八）法律、法规规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_4025f028eb97_18 : Rule :=
  ⟨"燃气经营企业应当按照规定向燃气用户提供服务，建立健全用户服务制度，规范服务行为，并遵守下列规定：", .candidate, ["建立安全管理机构，制定安全管理制度和安全事故应急预案", "主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格", "公布涉及用户权益的办理条件、程序以及热线电话等信息，按照服务标准和承诺为用户提供服务", "制定用户安全用气规定，向用户发放安全用气资料", "按照国家或者行业对燃气热值、组份、嗅味、压力和重量、残液的规定供气", "保证安全稳定供气，不得无故停止供气", "委托具备国家规定的资质条件的机构，对本企业的安全生产条件每三年进行一次安全评价，提出安全评价报告，安全评价报告的内容应当包括对安全生产条件存在的问题进行整改的方案", "法律、法规规定的其他事项"]⟩
theorem rule_4025f028eb97_18 (e : Evidence) :
    confirmed check_4025f028eb97_18 e = true ↔ e.sameCase = true ∧ e.common check_4025f028eb97_18.head = .yes ∧
      (∃ s ∈ check_4025f028eb97_18.items, matched check_4025f028eb97_18 e s = true) ∧
      (requiresAll check_4025f028eb97_18.mode = true → ∀ s ∈ check_4025f028eb97_18.items, accounted check_4025f028eb97_18 e s = true) :=
  confirmed_iff check_4025f028eb97_18 e
set_option maxRecDepth 4096 in
example : tests check_4025f028eb97_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第二十四条（节选）　管理责任人应当按照下列规定设置生活垃圾分类收集容器：（一）居住区应当在生活垃圾集中收集点设置可回收物、有害垃圾、厨余垃圾、其他垃圾四类收集容器；在其他公共区域设置收集容器的，厨余垃圾、其他垃圾两类收集容器应当并列设置；（二）机关、团体、企业事业单位和其他组织的办公或者生产经营场所，应当设置可回收物、有害垃圾、厨余垃圾、其他垃圾四类收集容器；（三）其他公共场所应当设置可回收物、其他垃圾两类收集容器；产生厨余垃圾的公共场所，应当增加设置厨余垃圾收集容器。
连续编号分项核对·列举事项的分项归属
-/
def check_e29b95f24a95_24 : Rule :=
  ⟨"管理责任人应当按照下列规定设置生活垃圾分类收集容器：", .candidate, ["居住区应当在生活垃圾集中收集点设置可回收物、有害垃圾、厨余垃圾、其他垃圾四类收集容器；在其他公共区域设置收集容器的，厨余垃圾、其他垃圾两类收集容器应当并列设置", "机关、团体、企业事业单位和其他组织的办公或者生产经营场所，应当设置可回收物、有害垃圾、厨余垃圾、其他垃圾四类收集容器", "其他公共场所应当设置可回收物、其他垃圾两类收集容器；产生厨余垃圾的公共场所，应当增加设置厨余垃圾收集容器"]⟩
theorem rule_e29b95f24a95_24 (e : Evidence) :
    confirmed check_e29b95f24a95_24 e = true ↔ e.sameCase = true ∧ e.common check_e29b95f24a95_24.head = .yes ∧
      (∃ s ∈ check_e29b95f24a95_24.items, matched check_e29b95f24a95_24 e s = true) ∧
      (requiresAll check_e29b95f24a95_24.mode = true → ∀ s ∈ check_e29b95f24a95_24.items, accounted check_e29b95f24a95_24 e s = true) :=
  confirmed_iff check_e29b95f24a95_24 e
set_option maxRecDepth 4096 in
example : tests check_e29b95f24a95_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第八条（节选）　社会治安综合治理委员会的主要职责是：（一）贯彻执行国家和省有关社会治安综合治理的法律法规和决定，制定本地区社会治安综合治理工作计划，并组织实施；（二）加强社会治安综合治理组织机构工作制度建设，组织落实综合治理的各项措施；（三）建立社会治安综合治理奖惩制度，对辖区内的国家机关、社会团体、企业事业单位的社会治安综合治理工作进行指导、协调和检查、考核，并决定奖惩事项或者向同级、上级人民政府提出奖惩建议；（四）分析社会治安形势，加强分类指导，总结、交流、推广社会治安综合治理工作经验；（五）办理社会治安综合治理的其他事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_4938627d94e0_8 : Rule :=
  ⟨"社会治安综合治理委员会的主要职责是：", .role, ["贯彻执行国家和省有关社会治安综合治理的法律法规和决定，制定本地区社会治安综合治理工作计划，并组织实施", "加强社会治安综合治理组织机构工作制度建设，组织落实综合治理的各项措施", "建立社会治安综合治理奖惩制度，对辖区内的国家机关、社会团体、企业事业单位的社会治安综合治理工作进行指导、协调和检查、考核，并决定奖惩事项或者向同级、上级人民政府提出奖惩建议", "分析社会治安形势，加强分类指导，总结、交流、推广社会治安综合治理工作经验", "办理社会治安综合治理的其他事项"]⟩
theorem rule_4938627d94e0_8 (e : Evidence) :
    confirmed check_4938627d94e0_8 e = true ↔ e.sameCase = true ∧ e.common check_4938627d94e0_8.head = .yes ∧
      (∃ s ∈ check_4938627d94e0_8.items, matched check_4938627d94e0_8 e s = true) ∧
      (requiresAll check_4938627d94e0_8.mode = true → ∀ s ∈ check_4938627d94e0_8.items, accounted check_4938627d94e0_8 e s = true) :=
  confirmed_iff check_4938627d94e0_8 e
set_option maxRecDepth 4096 in
example : tests check_4938627d94e0_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第九条（节选）　其主要职责是：（一）贯彻执行上级有关社会治安综合治理的工作部署；（二）根据本辖区的实际情况制定社会治安综合治理工作计划，在乡村推行文明户、安全村，在城镇创建居民安全小区，对楼群大院实行公寓式管理，检查、推动社会治安综合治理各项措施的落实；（三）开展群防群治和军民、警民治安联防活动，建立、健全治保会、调解委员会和以乡镇、街道为中心的联合防范、联合调解组织；（四）建立健全社会治安综合治理工作例会制度，指导、帮助基层组织，推动、协调本地区其他单位的社会治安综合治理工作；（五）负责与本辖区内的国家机关、社会团体、学校和企业事业单位签订治安责任书，并对执行情况进行检查、考核，提出奖惩建议；（六）办理社会治安综合治理其他事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_4938627d94e0_9 : Rule :=
  ⟨"其主要职责是：", .role, ["贯彻执行上级有关社会治安综合治理的工作部署", "根据本辖区的实际情况制定社会治安综合治理工作计划，在乡村推行文明户、安全村，在城镇创建居民安全小区，对楼群大院实行公寓式管理，检查、推动社会治安综合治理各项措施的落实", "开展群防群治和军民、警民治安联防活动，建立、健全治保会、调解委员会和以乡镇、街道为中心的联合防范、联合调解组织", "建立健全社会治安综合治理工作例会制度，指导、帮助基层组织，推动、协调本地区其他单位的社会治安综合治理工作", "负责与本辖区内的国家机关、社会团体、学校和企业事业单位签订治安责任书，并对执行情况进行检查、考核，提出奖惩建议", "办理社会治安综合治理其他事项"]⟩
theorem rule_4938627d94e0_9 (e : Evidence) :
    confirmed check_4938627d94e0_9 e = true ↔ e.sameCase = true ∧ e.common check_4938627d94e0_9.head = .yes ∧
      (∃ s ∈ check_4938627d94e0_9.items, matched check_4938627d94e0_9 e s = true) ∧
      (requiresAll check_4938627d94e0_9.mode = true → ∀ s ∈ check_4938627d94e0_9.items, accounted check_4938627d94e0_9 e s = true) :=
  confirmed_iff check_4938627d94e0_9 e
set_option maxRecDepth 4096 in
example : tests check_4938627d94e0_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第四十二条（节选）　对绿色建筑发展实行下列扶持措施：（一）建筑物外墙外侧保温隔热层的建筑面积不计入建筑容积率；（二）地源热泵系统应用项目依法减征或者免征水资源费；（三）应用太阳能、浅层地热能、生物质能、空气能等可再生能源的民用建筑，在核算建筑能耗时，其常规能源替代量抵扣相应的能耗量；（四）新建民用建筑实施屋顶绿化、垂直绿化的，按照有关规定折算为附属绿地面积。
连续编号分项核对·列举事项的分项归属
-/
def check_70211215ceab_42 : Rule :=
  ⟨"对绿色建筑发展实行下列扶持措施：", .candidate, ["建筑物外墙外侧保温隔热层的建筑面积不计入建筑容积率", "地源热泵系统应用项目依法减征或者免征水资源费", "应用太阳能、浅层地热能、生物质能、空气能等可再生能源的民用建筑，在核算建筑能耗时，其常规能源替代量抵扣相应的能耗量", "新建民用建筑实施屋顶绿化、垂直绿化的，按照有关规定折算为附属绿地面积"]⟩
theorem rule_70211215ceab_42 (e : Evidence) :
    confirmed check_70211215ceab_42 e = true ↔ e.sameCase = true ∧ e.common check_70211215ceab_42.head = .yes ∧
      (∃ s ∈ check_70211215ceab_42.items, matched check_70211215ceab_42 e s = true) ∧
      (requiresAll check_70211215ceab_42.mode = true → ∀ s ∈ check_70211215ceab_42.items, accounted check_70211215ceab_42 e s = true) :=
  confirmed_iff check_70211215ceab_42 e
set_option maxRecDepth 4096 in
example : tests check_70211215ceab_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第十条（节选）　市、县（区）人大常委会财经（预算）工委根据本条例第四条第二款、第三款的规定，对预算草案进行初审或者进行有关具体工作前，组织开展以下调查：（一）听取有关部门、单位的情况介绍；（二）对有关情况提出询问和进行专题调查；（三）征询人大代表、有关专家和学者的意见；（四）听取本级人民政府审计机关的意见。
连续编号分项核对·列举事项的分项归属
-/
def check_b0a200cd1d0b_10 : Rule :=
  ⟨"市、县（区）人大常委会财经（预算）工委根据本条例第四条第二款、第三款的规定，对预算草案进行初审或者进行有关具体工作前，组织开展以下调查：", .candidate, ["听取有关部门、单位的情况介绍", "对有关情况提出询问和进行专题调查", "征询人大代表、有关专家和学者的意见", "听取本级人民政府审计机关的意见"]⟩
theorem rule_b0a200cd1d0b_10 (e : Evidence) :
    confirmed check_b0a200cd1d0b_10 e = true ↔ e.sameCase = true ∧ e.common check_b0a200cd1d0b_10.head = .yes ∧
      (∃ s ∈ check_b0a200cd1d0b_10.items, matched check_b0a200cd1d0b_10 e s = true) ∧
      (requiresAll check_b0a200cd1d0b_10.mode = true → ∀ s ∈ check_b0a200cd1d0b_10.items, accounted check_b0a200cd1d0b_10 e s = true) :=
  confirmed_iff check_b0a200cd1d0b_10 e
set_option maxRecDepth 4096 in
example : tests check_b0a200cd1d0b_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
