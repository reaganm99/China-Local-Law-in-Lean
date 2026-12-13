import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第三条（节选）　本市行政区域内用人单位与劳动者发生的下列劳动争议，适用本条例：（一）因确认劳动关系发生的争议；（二）因订立、履行、变更、解除和终止劳动合同发生的争议；（三）因除名、辞退和辞职、离职发生的争议；（四）因工作时间、休息休假、社会保险、福利、培训以及劳动保护发生的争议；（五）因劳动报酬、工伤医疗费、经济补偿或者赔偿金等发生的争议；（六）法律、法规规定的其他劳动争议。
连续编号分项核对·列举事项的分项归属
-/
def check_e4657d5ccd5d_3 : Rule :=
  ⟨"本市行政区域内用人单位与劳动者发生的下列劳动争议，适用本条例：", .candidate, ["因确认劳动关系发生的争议", "因订立、履行、变更、解除和终止劳动合同发生的争议", "因除名、辞退和辞职、离职发生的争议", "因工作时间、休息休假、社会保险、福利、培训以及劳动保护发生的争议", "因劳动报酬、工伤医疗费、经济补偿或者赔偿金等发生的争议", "法律、法规规定的其他劳动争议"]⟩
theorem rule_e4657d5ccd5d_3 (e : Evidence) :
    confirmed check_e4657d5ccd5d_3 e = true ↔ e.sameCase = true ∧ e.common check_e4657d5ccd5d_3.head = .yes ∧
      (∃ s ∈ check_e4657d5ccd5d_3.items, matched check_e4657d5ccd5d_3 e s = true) ∧
      (requiresAll check_e4657d5ccd5d_3.mode = true → ∀ s ∈ check_e4657d5ccd5d_3.items, accounted check_e4657d5ccd5d_3 e s = true) :=
  confirmed_iff check_e4657d5ccd5d_3 e
set_option maxRecDepth 4096 in
example : tests check_e4657d5ccd5d_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第八条（节选）　审查国民经济和社会发展计划的重点是：（一）计划的指导思想；（二）中长期计划发展目标、年度计划主要调控目标，包括国内生产总值、工业增加值、粮食总产量、固定资产投资额、本级财政收支、自营出口创汇、城镇居民人均生活费收入和农民人均纯收入、商品零售价格指数、社会消费品零售总额等；（三）本行政区的科技、教育、文化、卫生、环境保护、计划生育、社会治安、社会保障等社会事业发展目标；（四）本行政区的重点建设项目及人民群众关心的重大事项；（五）实现计划的主要措施。
连续编号分项核对·列举事项的分项归属
-/
def check_aec289d514b4_8 : Rule :=
  ⟨"审查国民经济和社会发展计划的重点是：", .candidate, ["计划的指导思想", "中长期计划发展目标、年度计划主要调控目标，包括国内生产总值、工业增加值、粮食总产量、固定资产投资额、本级财政收支、自营出口创汇、城镇居民人均生活费收入和农民人均纯收入、商品零售价格指数、社会消费品零售总额等", "本行政区的科技、教育、文化、卫生、环境保护、计划生育、社会治安、社会保障等社会事业发展目标", "本行政区的重点建设项目及人民群众关心的重大事项", "实现计划的主要措施"]⟩
theorem rule_aec289d514b4_8 (e : Evidence) :
    confirmed check_aec289d514b4_8 e = true ↔ e.sameCase = true ∧ e.common check_aec289d514b4_8.head = .yes ∧
      (∃ s ∈ check_aec289d514b4_8.items, matched check_aec289d514b4_8 e s = true) ∧
      (requiresAll check_aec289d514b4_8.mode = true → ∀ s ∈ check_aec289d514b4_8.items, accounted check_aec289d514b4_8 e s = true) :=
  confirmed_iff check_aec289d514b4_8 e
set_option maxRecDepth 4096 in
example : tests check_aec289d514b4_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第十七条（节选）　绿地建设按照下列规定分工负责：（一）政府投资的公园绿地、道路广场绿地、市政设施绿地、防护绿地等，由市或者区、县（市）城市绿化主管部门组织建设；（二）单位附属绿地，由该单位建设；（三）居住区绿地，由建设单位建设；（四）铁路、公路、机场、河道等管理范围内的防护绿地，由相应的主管部门组织建设；（五）生产绿地，由其经营单位建设。
连续编号分项核对·列举事项的分项归属
-/
def check_a1efe5e31b9a_17 : Rule :=
  ⟨"绿地建设按照下列规定分工负责：", .candidate, ["政府投资的公园绿地、道路广场绿地、市政设施绿地、防护绿地等，由市或者区、县（市）城市绿化主管部门组织建设", "单位附属绿地，由该单位建设", "居住区绿地，由建设单位建设", "铁路、公路、机场、河道等管理范围内的防护绿地，由相应的主管部门组织建设", "生产绿地，由其经营单位建设"]⟩
theorem rule_a1efe5e31b9a_17 (e : Evidence) :
    confirmed check_a1efe5e31b9a_17 e = true ↔ e.sameCase = true ∧ e.common check_a1efe5e31b9a_17.head = .yes ∧
      (∃ s ∈ check_a1efe5e31b9a_17.items, matched check_a1efe5e31b9a_17 e s = true) ∧
      (requiresAll check_a1efe5e31b9a_17.mode = true → ∀ s ∈ check_a1efe5e31b9a_17.items, accounted check_a1efe5e31b9a_17 e s = true) :=
  confirmed_iff check_a1efe5e31b9a_17 e
set_option maxRecDepth 4096 in
example : tests check_a1efe5e31b9a_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第三十三条（节选）　建设项目参与者违反本条例，有以下情形之一的，审批部门应当将其列入违法名单，纳入全市信用征信系统，按照规定向社会公布：（一）提供虚假材料的；（二）未按照要求履行所承诺事项的；（三）其他违反有关法律、法规的行为。
连续编号分项核对·择一事由的触发
-/
def check_0126f2501054_33 : Rule :=
  ⟨"建设项目参与者违反本条例，有以下情形之一的，审批部门应当将其列入违法名单，纳入全市信用征信系统，按照规定向社会公布：", .reason, ["提供虚假材料的", "未按照要求履行所承诺事项的", "其他违反有关法律、法规的行为"]⟩
theorem rule_0126f2501054_33 (e : Evidence) :
    confirmed check_0126f2501054_33 e = true ↔ e.sameCase = true ∧ e.common check_0126f2501054_33.head = .yes ∧
      (∃ s ∈ check_0126f2501054_33.items, matched check_0126f2501054_33 e s = true) ∧
      (requiresAll check_0126f2501054_33.mode = true → ∀ s ∈ check_0126f2501054_33.items, accounted check_0126f2501054_33 e s = true) :=
  confirmed_iff check_0126f2501054_33 e
set_option maxRecDepth 4096 in
example : tests check_0126f2501054_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第三十五条（节选）　有关主管部门及其工作人员违反本条例，有下列情形之一的，由监察机关或者有关部门按照管理权限予以问责，情节严重的，依法给予政务处分：（一）未将涉及空间的规划报经市规划国土主管部门审核的；（二）未按照规定对涉及空间的规划进行审查的；（三）未与综合平台建立数据交换，经多规合一协调管理机构督促，在规定时限内仍未建立的；（四）未按照规定将涉及空间的规划的成果汇总报送市规划国土主管部门的；（五）未将建设项目审批纳入综合平台统一管理的；（六）未按照规定执行权责清单的；（七）擅自调整审批流程的；（八）未按照规定的审查事项、条件、程序、时限实施审批的；（九）其他违反本条例的行为。
连续编号分项核对·择一事由的触发
-/
def check_0126f2501054_35 : Rule :=
  ⟨"有关主管部门及其工作人员违反本条例，有下列情形之一的，由监察机关或者有关部门按照管理权限予以问责，情节严重的，依法给予政务处分：", .reason, ["未将涉及空间的规划报经市规划国土主管部门审核的", "未按照规定对涉及空间的规划进行审查的", "未与综合平台建立数据交换，经多规合一协调管理机构督促，在规定时限内仍未建立的", "未按照规定将涉及空间的规划的成果汇总报送市规划国土主管部门的", "未将建设项目审批纳入综合平台统一管理的", "未按照规定执行权责清单的", "擅自调整审批流程的", "未按照规定的审查事项、条件、程序、时限实施审批的", "其他违反本条例的行为"]⟩
theorem rule_0126f2501054_35 (e : Evidence) :
    confirmed check_0126f2501054_35 e = true ↔ e.sameCase = true ∧ e.common check_0126f2501054_35.head = .yes ∧
      (∃ s ∈ check_0126f2501054_35.items, matched check_0126f2501054_35 e s = true) ∧
      (requiresAll check_0126f2501054_35.mode = true → ∀ s ∈ check_0126f2501054_35.items, accounted check_0126f2501054_35 e s = true) :=
  confirmed_iff check_0126f2501054_35 e
set_option maxRecDepth 4096 in
example : tests check_0126f2501054_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第十条（节选）　工会依法维护劳动者的合法权益，对用人单位遵守劳动法律、法规的下列情况进行监督：（一）执行就业规定的情况；（二）履行集体合同的情况；（三）执行国家有关订立、履行、变更、解除劳动合同规定的情况；（四）执行工作时间、休息休假规定的情况；（五）执行工资支付形式和发放时间、加班工资、最低工资标准等有关工资报酬规定的情况；（六）执行劳动保护、劳动安全卫生、职工伤亡事故和职业病防治以及危害处理规定的情况；（七）执行女职工、未成年工和残疾职工特殊保护规定的情况；（八）执行职工养老、医疗、工伤、失业、生育等社会保险以及住房公积金和福利待遇规定的情况；（九）执行职业、技能培训和考核规定的情况；（十）其他执行劳动法律、法规规定的情况。
连续编号分项核对·列举事项的分项归属
-/
def check_fe5935cf430c_10 : Rule :=
  ⟨"工会依法维护劳动者的合法权益，对用人单位遵守劳动法律、法规的下列情况进行监督：", .candidate, ["执行就业规定的情况", "履行集体合同的情况", "执行国家有关订立、履行、变更、解除劳动合同规定的情况", "执行工作时间、休息休假规定的情况", "执行工资支付形式和发放时间、加班工资、最低工资标准等有关工资报酬规定的情况", "执行劳动保护、劳动安全卫生、职工伤亡事故和职业病防治以及危害处理规定的情况", "执行女职工、未成年工和残疾职工特殊保护规定的情况", "执行职工养老、医疗、工伤、失业、生育等社会保险以及住房公积金和福利待遇规定的情况", "执行职业、技能培训和考核规定的情况", "其他执行劳动法律、法规规定的情况"]⟩
theorem rule_fe5935cf430c_10 (e : Evidence) :
    confirmed check_fe5935cf430c_10 e = true ↔ e.sameCase = true ∧ e.common check_fe5935cf430c_10.head = .yes ∧
      (∃ s ∈ check_fe5935cf430c_10.items, matched check_fe5935cf430c_10 e s = true) ∧
      (requiresAll check_fe5935cf430c_10.mode = true → ∀ s ∈ check_fe5935cf430c_10.items, accounted check_fe5935cf430c_10 e s = true) :=
  confirmed_iff check_fe5935cf430c_10 e
set_option maxRecDepth 4096 in
example : tests check_fe5935cf430c_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第八条（节选）　下列室外区域禁止吸烟：（一）幼儿园、中小学校、青少年活动中心、校外培训机构和儿童福利机构等未成年人集中活动的公共场所的室外区域；（二）文物保护单位的室外区域；（三）妇幼保健机构、儿童医院的室外区域;（四）体育场所、健身场所的比赛区域和坐席区域；（五）人群聚集的公共交通工具的室外等候区域；（六）法律、法规规定的其他室外区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_2b3a1814a6e5_8 : Rule :=
  ⟨"下列室外区域禁止吸烟：", .prohibited, ["幼儿园、中小学校、青少年活动中心、校外培训机构和儿童福利机构等未成年人集中活动的公共场所的室外区域", "文物保护单位的室外区域", "妇幼保健机构、儿童医院的室外区域", "体育场所、健身场所的比赛区域和坐席区域", "人群聚集的公共交通工具的室外等候区域", "法律、法规规定的其他室外区域"]⟩
theorem rule_2b3a1814a6e5_8 (e : Evidence) :
    confirmed check_2b3a1814a6e5_8 e = true ↔ e.sameCase = true ∧ e.common check_2b3a1814a6e5_8.head = .yes ∧
      (∃ s ∈ check_2b3a1814a6e5_8.items, matched check_2b3a1814a6e5_8 e s = true) ∧
      (requiresAll check_2b3a1814a6e5_8.mode = true → ∀ s ∈ check_2b3a1814a6e5_8.items, accounted check_2b3a1814a6e5_8 e s = true) :=
  confirmed_iff check_2b3a1814a6e5_8 e
set_option maxRecDepth 4096 in
example : tests check_2b3a1814a6e5_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第二十二条（节选）　在维护公共环境卫生方面，重点治理以下不文明行为：（一）随地吐痰、随处便溺，犬便不清理；（二）在城市道路、广场、公园、居民小区等公共场所，焚烧冥纸、冥钞和在出殡途中抛撒纸钱、纸花；（三）在医院、影剧院、车站、港口、机场、商场等禁止吸烟的公共场所和公共交通工具内吸烟。
连续编号分项核对·列举事项的分项归属
-/
def check_4d4d502c67ce_22 : Rule :=
  ⟨"在维护公共环境卫生方面，重点治理以下不文明行为：", .candidate, ["随地吐痰、随处便溺，犬便不清理", "在城市道路、广场、公园、居民小区等公共场所，焚烧冥纸、冥钞和在出殡途中抛撒纸钱、纸花", "在医院、影剧院、车站、港口、机场、商场等禁止吸烟的公共场所和公共交通工具内吸烟"]⟩
theorem rule_4d4d502c67ce_22 (e : Evidence) :
    confirmed check_4d4d502c67ce_22 e = true ↔ e.sameCase = true ∧ e.common check_4d4d502c67ce_22.head = .yes ∧
      (∃ s ∈ check_4d4d502c67ce_22.items, matched check_4d4d502c67ce_22 e s = true) ∧
      (requiresAll check_4d4d502c67ce_22.mode = true → ∀ s ∈ check_4d4d502c67ce_22.items, accounted check_4d4d502c67ce_22 e s = true) :=
  confirmed_iff check_4d4d502c67ce_22 e
set_option maxRecDepth 4096 in
example : tests check_4d4d502c67ce_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第三十一条（节选）　发生设备事故停止供热的，供热单位应当按照下列时限进行抢修：（一）一般事故，抢修时限为六小时内；（二）较大事故，抢修时限为二十四小时内；（三）重大事故，抢修时限为七十二小时内。
连续编号分项核对·列举事项的分项归属
-/
def check_8bc4ec1029c8_31 : Rule :=
  ⟨"发生设备事故停止供热的，供热单位应当按照下列时限进行抢修：", .candidate, ["一般事故，抢修时限为六小时内", "较大事故，抢修时限为二十四小时内", "重大事故，抢修时限为七十二小时内"]⟩
theorem rule_8bc4ec1029c8_31 (e : Evidence) :
    confirmed check_8bc4ec1029c8_31 e = true ↔ e.sameCase = true ∧ e.common check_8bc4ec1029c8_31.head = .yes ∧
      (∃ s ∈ check_8bc4ec1029c8_31.items, matched check_8bc4ec1029c8_31 e s = true) ∧
      (requiresAll check_8bc4ec1029c8_31.mode = true → ∀ s ∈ check_8bc4ec1029c8_31.items, accounted check_8bc4ec1029c8_31 e s = true) :=
  confirmed_iff check_8bc4ec1029c8_31 e
set_option maxRecDepth 4096 in
example : tests check_8bc4ec1029c8_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第三十二条（节选）　物业服务主要包括以下内容：（一）提出物业共用部位、共用设施设备维修年度计划，经业主大会通过后组织实施；（二）维修、养护共用设施设备；（三）物业管理区域内公共秩序的维护；（四）日常清扫保洁，将装修以及生活垃圾收集到指定的垃圾中转站；（五）绿地以及附属设施养护管理；（六）物业管理区域内的公共区域的病媒生物防治；（七）物业管理区域内机动车辆停放以及交通秩序的维护；（八）建立完整、准确、及时更新的业主和物业信息档案；（九）业主与物业服务企业约定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_81d0ef21968e_32 : Rule :=
  ⟨"物业服务主要包括以下内容：", .candidate, ["提出物业共用部位、共用设施设备维修年度计划，经业主大会通过后组织实施", "维修、养护共用设施设备", "物业管理区域内公共秩序的维护", "日常清扫保洁，将装修以及生活垃圾收集到指定的垃圾中转站", "绿地以及附属设施养护管理", "物业管理区域内的公共区域的病媒生物防治", "物业管理区域内机动车辆停放以及交通秩序的维护", "建立完整、准确、及时更新的业主和物业信息档案", "业主与物业服务企业约定的其他事项"]⟩
theorem rule_81d0ef21968e_32 (e : Evidence) :
    confirmed check_81d0ef21968e_32 e = true ↔ e.sameCase = true ∧ e.common check_81d0ef21968e_32.head = .yes ∧
      (∃ s ∈ check_81d0ef21968e_32.items, matched check_81d0ef21968e_32 e s = true) ∧
      (requiresAll check_81d0ef21968e_32.mode = true → ∀ s ∈ check_81d0ef21968e_32.items, accounted check_81d0ef21968e_32 e s = true) :=
  confirmed_iff check_81d0ef21968e_32 e
set_option maxRecDepth 4096 in
example : tests check_81d0ef21968e_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第十二条（节选）　公众聚集场所和住宅安装电梯的，依照国家有关规定采取以下安全保护措施：（一）设置双电源、双回路供电系统或者备用电源；（二）具备断电就近自动平层开门功能。
连续编号分项核对·列举事项的分项归属
-/
def check_14b30ad9922a_12 : Rule :=
  ⟨"公众聚集场所和住宅安装电梯的，依照国家有关规定采取以下安全保护措施：", .candidate, ["设置双电源、双回路供电系统或者备用电源", "具备断电就近自动平层开门功能"]⟩
theorem rule_14b30ad9922a_12 (e : Evidence) :
    confirmed check_14b30ad9922a_12 e = true ↔ e.sameCase = true ∧ e.common check_14b30ad9922a_12.head = .yes ∧
      (∃ s ∈ check_14b30ad9922a_12.items, matched check_14b30ad9922a_12 e s = true) ∧
      (requiresAll check_14b30ad9922a_12.mode = true → ∀ s ∈ check_14b30ad9922a_12.items, accounted check_14b30ad9922a_12 e s = true) :=
  confirmed_iff check_14b30ad9922a_12 e
set_option maxRecDepth 4096 in
example : tests check_14b30ad9922a_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第三条（节选）　本条例所称知识产权，是指权利人依法就下列客体享有的专有的权利：（一）作品；（二）发明、实用新型、外观设计；（三）商标；（四）地理标志；（五）商业秘密；（六）集成电路布图设计；（七）植物新品种；（八）法律规定的其他客体。
连续编号分项核对·列举事项的分项归属
-/
def check_e39de1ad2ede_3 : Rule :=
  ⟨"本条例所称知识产权，是指权利人依法就下列客体享有的专有的权利：", .candidate, ["作品", "发明、实用新型、外观设计", "商标", "地理标志", "商业秘密", "集成电路布图设计", "植物新品种", "法律规定的其他客体"]⟩
theorem rule_e39de1ad2ede_3 (e : Evidence) :
    confirmed check_e39de1ad2ede_3 e = true ↔ e.sameCase = true ∧ e.common check_e39de1ad2ede_3.head = .yes ∧
      (∃ s ∈ check_e39de1ad2ede_3.items, matched check_e39de1ad2ede_3 e s = true) ∧
      (requiresAll check_e39de1ad2ede_3.mode = true → ∀ s ∈ check_e39de1ad2ede_3.items, accounted check_e39de1ad2ede_3 e s = true) :=
  confirmed_iff check_e39de1ad2ede_3 e
set_option maxRecDepth 4096 in
example : tests check_e39de1ad2ede_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第二十四条（节选）　有关部门和单位根据履行职责的需要，应当在下列事项中查询公共信用信息，使用社会信用服务:（一）实施行政许可、行政检查、监督抽验和行政处罚裁量;（二）政府采购、招标投标、行政审批、市场准入、资质审核、资金和项目支持、国有土地使用权出让、科研管理等；（三）居住证管理、落户管理、居民身份证异地受理和出入境管理;（四）国家工作人员招录、任用、晋升;（五）人大代表、政协委员候选人人选资格审查;（六）表彰奖励、评优评先、授予荣誉称号;（七）国家、省、市规定的其他工作事项和活动。
连续编号分项核对·列举事项的分项归属
-/
def check_7964b1f8de6f_24 : Rule :=
  ⟨"有关部门和单位根据履行职责的需要，应当在下列事项中查询公共信用信息，使用社会信用服务:", .candidate, ["实施行政许可、行政检查、监督抽验和行政处罚裁量", "政府采购、招标投标、行政审批、市场准入、资质审核、资金和项目支持、国有土地使用权出让、科研管理等", "居住证管理、落户管理、居民身份证异地受理和出入境管理", "国家工作人员招录、任用、晋升", "人大代表、政协委员候选人人选资格审查", "表彰奖励、评优评先、授予荣誉称号", "国家、省、市规定的其他工作事项和活动"]⟩
theorem rule_7964b1f8de6f_24 (e : Evidence) :
    confirmed check_7964b1f8de6f_24 e = true ↔ e.sameCase = true ∧ e.common check_7964b1f8de6f_24.head = .yes ∧
      (∃ s ∈ check_7964b1f8de6f_24.items, matched check_7964b1f8de6f_24 e s = true) ∧
      (requiresAll check_7964b1f8de6f_24.mode = true → ∀ s ∈ check_7964b1f8de6f_24.items, accounted check_7964b1f8de6f_24 e s = true) :=
  confirmed_iff check_7964b1f8de6f_24 e
set_option maxRecDepth 4096 in
example : tests check_7964b1f8de6f_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第二十八条（节选）　市和区、县（市）安全生产监督管理部门根据建设项目可能产生职业病危害的风险程度，按照下列规定对其实行分类管理：（一）职业病危害一般的建设项目，其职业病危害预评价报告应当向安全生产监督管理部门备案，职业病防护设施由建设单位自行组织竣工验收，并将验收情况报安全生产监督管理部门备案；（二）职业病危害较重的建设项目，其职业病危害预评价报告应当报安全生产监督管理部门审核，职业病防护设施竣工后，由安全生产监督管理部门组织验收；（三）职业病危害严重的建设项目，其职业病危害预评价报告应当报安全生产监督管理部门审核，职业病防护设施设计应当报安全生产监督管理部门审查，职业病防护设施竣工后，由安全生产监督管理部门组织验收。
连续编号分项核对·列举事项的分项归属
-/
def check_2510e7210ace_28 : Rule :=
  ⟨"市和区、县（市）安全生产监督管理部门根据建设项目可能产生职业病危害的风险程度，按照下列规定对其实行分类管理：", .candidate, ["职业病危害一般的建设项目，其职业病危害预评价报告应当向安全生产监督管理部门备案，职业病防护设施由建设单位自行组织竣工验收，并将验收情况报安全生产监督管理部门备案", "职业病危害较重的建设项目，其职业病危害预评价报告应当报安全生产监督管理部门审核，职业病防护设施竣工后，由安全生产监督管理部门组织验收", "职业病危害严重的建设项目，其职业病危害预评价报告应当报安全生产监督管理部门审核，职业病防护设施设计应当报安全生产监督管理部门审查，职业病防护设施竣工后，由安全生产监督管理部门组织验收"]⟩
theorem rule_2510e7210ace_28 (e : Evidence) :
    confirmed check_2510e7210ace_28 e = true ↔ e.sameCase = true ∧ e.common check_2510e7210ace_28.head = .yes ∧
      (∃ s ∈ check_2510e7210ace_28.items, matched check_2510e7210ace_28 e s = true) ∧
      (requiresAll check_2510e7210ace_28.mode = true → ∀ s ∈ check_2510e7210ace_28.items, accounted check_2510e7210ace_28 e s = true) :=
  confirmed_iff check_2510e7210ace_28 e
set_option maxRecDepth 4096 in
example : tests check_2510e7210ace_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
