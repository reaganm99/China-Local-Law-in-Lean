import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第二十六条（节选）　市、县（区）人民政府应当按照以下规定确定历史文化街区、历史风貌区、历史文化名镇、历史文化名村的保护责任人，并向社会公布：（一）历史文化街区、历史风貌区所在地的街道办事处为保护责任人；（二）历史文化名镇所在地的镇人民政府为保护责任人；（三）历史文化名村所在地的村民委员会为保护责任人；市、县(区)人民政府已设立保护组织的，该组织为保护责任人。
连续编号分项核对·列举事项的分项归属
-/
def check_1b54e1fab548_26 : Rule :=
  ⟨"市、县（区）人民政府应当按照以下规定确定历史文化街区、历史风貌区、历史文化名镇、历史文化名村的保护责任人，并向社会公布：", .candidate, ["历史文化街区、历史风貌区所在地的街道办事处为保护责任人", "历史文化名镇所在地的镇人民政府为保护责任人", "历史文化名村所在地的村民委员会为保护责任人；市、县(区)人民政府已设立保护组织的，该组织为保护责任人"]⟩
theorem rule_1b54e1fab548_26 (e : Evidence) :
    confirmed check_1b54e1fab548_26 e = true ↔ e.sameCase = true ∧ e.common check_1b54e1fab548_26.head = .yes ∧
      (∃ s ∈ check_1b54e1fab548_26.items, matched check_1b54e1fab548_26 e s = true) ∧
      (requiresAll check_1b54e1fab548_26.mode = true → ∀ s ∈ check_1b54e1fab548_26.items, accounted check_1b54e1fab548_26 e s = true) :=
  confirmed_iff check_1b54e1fab548_26 e
set_option maxRecDepth 4096 in
example : tests check_1b54e1fab548_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第二十二条（节选）　环境卫生清扫保洁按照下列规定分工负责：（一）主、次干道和公共广场由环境卫生专业单位负责；（二）街巷、居住区由街道办事处、镇（乡）人民政府负责，已实行物业管理的居住区由物业管理单位负责；（三）机关、团体、部队、企事业单位和个体工商户负责市容环境卫生主管部门划定的卫生责任区；（四）飞机场、火车站、长途汽车站、公共汽车始末站、港口、影剧院、图书馆、博物馆、展览馆、纪念馆、体育馆（场）、市（商）场、公园和公共绿地等公共场所由管理单位负责；（五）市区内铁路、公路沿线和公共水域由责任单位负责；（六）商品交易市场由主办单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_839286ba6fc9_22 : Rule :=
  ⟨"环境卫生清扫保洁按照下列规定分工负责：", .candidate, ["主、次干道和公共广场由环境卫生专业单位负责", "街巷、居住区由街道办事处、镇（乡）人民政府负责，已实行物业管理的居住区由物业管理单位负责", "机关、团体、部队、企事业单位和个体工商户负责市容环境卫生主管部门划定的卫生责任区", "飞机场、火车站、长途汽车站、公共汽车始末站、港口、影剧院、图书馆、博物馆、展览馆、纪念馆、体育馆（场）、市（商）场、公园和公共绿地等公共场所由管理单位负责", "市区内铁路、公路沿线和公共水域由责任单位负责", "商品交易市场由主办单位负责"]⟩
theorem rule_839286ba6fc9_22 (e : Evidence) :
    confirmed check_839286ba6fc9_22 e = true ↔ e.sameCase = true ∧ e.common check_839286ba6fc9_22.head = .yes ∧
      (∃ s ∈ check_839286ba6fc9_22.items, matched check_839286ba6fc9_22 e s = true) ∧
      (requiresAll check_839286ba6fc9_22.mode = true → ∀ s ∈ check_839286ba6fc9_22.items, accounted check_839286ba6fc9_22 e s = true) :=
  confirmed_iff check_839286ba6fc9_22 e
set_option maxRecDepth 4096 in
example : tests check_839286ba6fc9_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第二十八条（节选）　市、区城市管理主管部门负责建立健全建筑垃圾管理信息共享平台，有关部门应当按照下列规定提供并及时更新相关信息：（一）城市管理主管部门提供建筑垃圾处置许可、建筑垃圾综合利用需求、建筑垃圾运输车辆安装行驶记录和卫星定位等电子装置、监督管理等信息；（二）公安机关交通管理部门提供建筑垃圾运输车辆交通违法行为查处情况、交通事故等信息；（三）城市管理行政执法部门提供未按照规定办理建筑垃圾处置证，沿途遗撒、泄漏和随意倾倒建筑垃圾等违法行为查处情况等信息；（四）道路运输管理机构提供运输单位的道路运输经营资质、运输车辆营运资质、驾驶人员从业资格及违法行为查处情况等信息；（五）国土资源主管部门提供建设用地审批、土地利用和非法用地查处等信息；（六）城乡建设主管部门提供建设工程施工许可、施工场地出入口车辆冲洗平台设立使用情况等信息；（七）需要共享的其他信息。
连续编号分项核对·列举事项的分项归属
-/
def check_d6e0ab594e11_28 : Rule :=
  ⟨"市、区城市管理主管部门负责建立健全建筑垃圾管理信息共享平台，有关部门应当按照下列规定提供并及时更新相关信息：", .candidate, ["城市管理主管部门提供建筑垃圾处置许可、建筑垃圾综合利用需求、建筑垃圾运输车辆安装行驶记录和卫星定位等电子装置、监督管理等信息", "公安机关交通管理部门提供建筑垃圾运输车辆交通违法行为查处情况、交通事故等信息", "城市管理行政执法部门提供未按照规定办理建筑垃圾处置证，沿途遗撒、泄漏和随意倾倒建筑垃圾等违法行为查处情况等信息", "道路运输管理机构提供运输单位的道路运输经营资质、运输车辆营运资质、驾驶人员从业资格及违法行为查处情况等信息", "国土资源主管部门提供建设用地审批、土地利用和非法用地查处等信息", "城乡建设主管部门提供建设工程施工许可、施工场地出入口车辆冲洗平台设立使用情况等信息", "需要共享的其他信息"]⟩
theorem rule_d6e0ab594e11_28 (e : Evidence) :
    confirmed check_d6e0ab594e11_28 e = true ↔ e.sameCase = true ∧ e.common check_d6e0ab594e11_28.head = .yes ∧
      (∃ s ∈ check_d6e0ab594e11_28.items, matched check_d6e0ab594e11_28 e s = true) ∧
      (requiresAll check_d6e0ab594e11_28.mode = true → ∀ s ∈ check_d6e0ab594e11_28.items, accounted check_d6e0ab594e11_28 e s = true) :=
  confirmed_iff check_d6e0ab594e11_28 e
set_option maxRecDepth 4096 in
example : tests check_d6e0ab594e11_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第二十五条（节选）　城市绿化按照下列分工进行管理：（一）市管的公共绿地、行道树、干道绿化带、风景湖泊的绿化，由市城市绿化主管部门管理；（二）区管的公共绿地、行道树、干道绿化带、风景湖泊和居住区的绿化，由所在区城市绿化主管部门管理；（三）单位自建的公园和附属绿地的绿化，由该单位管理；（四）单位管界内的风景林地、防护绿地和责任地段内的绿化，由该单位按照有关规定管理；（五）苗圃、花圃、草圃等生产绿地，由其经营单位管理。
连续编号分项核对·列举事项的分项归属
-/
def check_a6ecceefda9d_25 : Rule :=
  ⟨"城市绿化按照下列分工进行管理：", .candidate, ["市管的公共绿地、行道树、干道绿化带、风景湖泊的绿化，由市城市绿化主管部门管理", "区管的公共绿地、行道树、干道绿化带、风景湖泊和居住区的绿化，由所在区城市绿化主管部门管理", "单位自建的公园和附属绿地的绿化，由该单位管理", "单位管界内的风景林地、防护绿地和责任地段内的绿化，由该单位按照有关规定管理", "苗圃、花圃、草圃等生产绿地，由其经营单位管理"]⟩
theorem rule_a6ecceefda9d_25 (e : Evidence) :
    confirmed check_a6ecceefda9d_25 e = true ↔ e.sameCase = true ∧ e.common check_a6ecceefda9d_25.head = .yes ∧
      (∃ s ∈ check_a6ecceefda9d_25.items, matched check_a6ecceefda9d_25 e s = true) ∧
      (requiresAll check_a6ecceefda9d_25.mode = true → ∀ s ∈ check_a6ecceefda9d_25.items, accounted check_a6ecceefda9d_25 e s = true) :=
  confirmed_iff check_a6ecceefda9d_25 e
set_option maxRecDepth 4096 in
example : tests check_a6ecceefda9d_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第三十条（节选）　严禁下列损害公共绿地和绿化设施的行为：（一）刻画树木、攀折树枝、采摘花朵果实；（二）利用树木、绿篱、护栏等牵线挂灯、搭晒衣物、牵拉钢筋；（三）在草坪、花坛、绿篱、苗圃、草圃、风景湖泊、风景林地等绿地内堆物作业、倾倒垃圾、排入污水、停放车辆、焚烧物品、燃放鞭炮、挖砂、取土、采石、放牧、打猎；（四）距草地、绿篱、花坛、行道树干边缘1.5米内设置有炉灶的摊点；（五）其他损毁公共绿地和绿化设施的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_a6ecceefda9d_30 : Rule :=
  ⟨"严禁下列损害公共绿地和绿化设施的行为：", .prohibited, ["刻画树木、攀折树枝、采摘花朵果实", "利用树木、绿篱、护栏等牵线挂灯、搭晒衣物、牵拉钢筋", "在草坪、花坛、绿篱、苗圃、草圃、风景湖泊、风景林地等绿地内堆物作业、倾倒垃圾、排入污水、停放车辆、焚烧物品、燃放鞭炮、挖砂、取土、采石、放牧、打猎", "距草地、绿篱、花坛、行道树干边缘1.5米内设置有炉灶的摊点", "其他损毁公共绿地和绿化设施的行为"]⟩
theorem rule_a6ecceefda9d_30 (e : Evidence) :
    confirmed check_a6ecceefda9d_30 e = true ↔ e.sameCase = true ∧ e.common check_a6ecceefda9d_30.head = .yes ∧
      (∃ s ∈ check_a6ecceefda9d_30.items, matched check_a6ecceefda9d_30 e s = true) ∧
      (requiresAll check_a6ecceefda9d_30.mode = true → ∀ s ∈ check_a6ecceefda9d_30.items, accounted check_a6ecceefda9d_30 e s = true) :=
  confirmed_iff check_a6ecceefda9d_30 e
set_option maxRecDepth 4096 in
example : tests check_a6ecceefda9d_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第三十六条（节选）　新建和改建各种管线时，管线与行道树的间距必须符合以下要求：（一）一般地下管线的外缘与树干外缘的距离不得少于1米；（二）电线杆、消防栓的外缘与树干外缘的距离不得少于3米。
连续编号分项核对·逐项要求的履行记录
-/
def check_a6ecceefda9d_36 : Rule :=
  ⟨"新建和改建各种管线时，管线与行道树的间距必须符合以下要求：", .duty, ["一般地下管线的外缘与树干外缘的距离不得少于1米", "电线杆、消防栓的外缘与树干外缘的距离不得少于3米"]⟩
theorem rule_a6ecceefda9d_36 (e : Evidence) :
    confirmed check_a6ecceefda9d_36 e = true ↔ e.sameCase = true ∧ e.common check_a6ecceefda9d_36.head = .yes ∧
      (∃ s ∈ check_a6ecceefda9d_36.items, matched check_a6ecceefda9d_36 e s = true) ∧
      (requiresAll check_a6ecceefda9d_36.mode = true → ∀ s ∈ check_a6ecceefda9d_36.items, accounted check_a6ecceefda9d_36 e s = true) :=
  confirmed_iff check_a6ecceefda9d_36 e
set_option maxRecDepth 4096 in
example : tests check_a6ecceefda9d_36 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第二十条（节选）　举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：（一）未依法申请或申请未获许可的；（二）未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的；（三）在进行中出现危害公共安全或者严重破坏社会秩序情况的。
连续编号分项核对·择一事由的触发
-/
def check_372f3d8903c5_20 : Rule :=
  ⟨"举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：", .reason, ["未依法申请或申请未获许可的", "未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的", "在进行中出现危害公共安全或者严重破坏社会秩序情况的"]⟩
theorem rule_372f3d8903c5_20 (e : Evidence) :
    confirmed check_372f3d8903c5_20 e = true ↔ e.sameCase = true ∧ e.common check_372f3d8903c5_20.head = .yes ∧
      (∃ s ∈ check_372f3d8903c5_20.items, matched check_372f3d8903c5_20 e s = true) ∧
      (requiresAll check_372f3d8903c5_20.mode = true → ∀ s ∈ check_372f3d8903c5_20.items, accounted check_372f3d8903c5_20 e s = true) :=
  confirmed_iff check_372f3d8903c5_20 e
set_option maxRecDepth 4096 in
example : tests check_372f3d8903c5_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第二十九条（节选）　基层医疗机构应当为居家老年人提供下列服务：（一）提供体检服务以及疾病预防、健康教育、卫生保健等健康指导，为老年人建立健康档案，通过居家养老服务综合信息平台实现信息共享；（二）为老年人提供优先就诊服务，设立医疗转诊平台为老年人提供便捷服务；（三）开展家庭医生签约服务，做好老年人慢性病管理和康复护理；（四）根据需要与居家养老服务机构开展合作，为老年人提供医疗卫生服务。
连续编号分项核对·逐项要求的履行记录
-/
def check_4883b5fc2504_29 : Rule :=
  ⟨"基层医疗机构应当为居家老年人提供下列服务：", .duty, ["提供体检服务以及疾病预防、健康教育、卫生保健等健康指导，为老年人建立健康档案，通过居家养老服务综合信息平台实现信息共享", "为老年人提供优先就诊服务，设立医疗转诊平台为老年人提供便捷服务", "开展家庭医生签约服务，做好老年人慢性病管理和康复护理", "根据需要与居家养老服务机构开展合作，为老年人提供医疗卫生服务"]⟩
theorem rule_4883b5fc2504_29 (e : Evidence) :
    confirmed check_4883b5fc2504_29 e = true ↔ e.sameCase = true ∧ e.common check_4883b5fc2504_29.head = .yes ∧
      (∃ s ∈ check_4883b5fc2504_29.items, matched check_4883b5fc2504_29 e s = true) ∧
      (requiresAll check_4883b5fc2504_29.mode = true → ∀ s ∈ check_4883b5fc2504_29.items, accounted check_4883b5fc2504_29 e s = true) :=
  confirmed_iff check_4883b5fc2504_29 e
set_option maxRecDepth 4096 in
example : tests check_4883b5fc2504_29 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第六条（节选）　工会有权对用人单位遵守劳动法律、法规和规章规定的下列情况进行监督：（一）劳动者平等就业权利保障；（二）劳动合同和集体合同订立、履行、变更、解除、终止；（三）劳动定额管理；（四）工资报酬支付、最低工资标准执行；（五）工作时间、休息休假；（六）劳务派遣、非全日制用工；（七）职业培训和职业技能考核；（八）劳动者养老、医疗、工伤、失业、生育等社会保险以及住房公积金和福利待遇；（九）劳动保护、劳动安全卫生、职工伤亡事故和职业病防治以及危害处理；（十）女职工、未成年工和残疾职工特殊权益保护；（十一）劳动者参与用人单位民主管理；（十二）劳动法律、法规和规章规定的其他情况。
连续编号分项核对·列举事项的分项归属
-/
def check_e02a24ca1f51_6 : Rule :=
  ⟨"工会有权对用人单位遵守劳动法律、法规和规章规定的下列情况进行监督：", .candidate, ["劳动者平等就业权利保障", "劳动合同和集体合同订立、履行、变更、解除、终止", "劳动定额管理", "工资报酬支付、最低工资标准执行", "工作时间、休息休假", "劳务派遣、非全日制用工", "职业培训和职业技能考核", "劳动者养老、医疗、工伤、失业、生育等社会保险以及住房公积金和福利待遇", "劳动保护、劳动安全卫生、职工伤亡事故和职业病防治以及危害处理", "女职工、未成年工和残疾职工特殊权益保护", "劳动者参与用人单位民主管理", "劳动法律、法规和规章规定的其他情况"]⟩
theorem rule_e02a24ca1f51_6 (e : Evidence) :
    confirmed check_e02a24ca1f51_6 e = true ↔ e.sameCase = true ∧ e.common check_e02a24ca1f51_6.head = .yes ∧
      (∃ s ∈ check_e02a24ca1f51_6.items, matched check_e02a24ca1f51_6 e s = true) ∧
      (requiresAll check_e02a24ca1f51_6.mode = true → ∀ s ∈ check_e02a24ca1f51_6.items, accounted check_e02a24ca1f51_6 e s = true) :=
  confirmed_iff check_e02a24ca1f51_6 e
set_option maxRecDepth 4096 in
example : tests check_e02a24ca1f51_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第十条（节选）　工会劳动法律监督委员会职责为：（一）受理对用人单位违反劳动法律、法规和规章行为的举报投诉；（二）对用人单位违反劳动法律、法规和规章行为进行调查；（三）对用人单位违反劳动法律、法规和规章行为，草拟监督意见书或者监督建议书；（四）在参与制定用人单位的职工福利待遇、社会保险、安全生产等规章制度时，提供意见和建议。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_e02a24ca1f51_10 : Rule :=
  ⟨"工会劳动法律监督委员会职责为：", .role, ["受理对用人单位违反劳动法律、法规和规章行为的举报投诉", "对用人单位违反劳动法律、法规和规章行为进行调查", "对用人单位违反劳动法律、法规和规章行为，草拟监督意见书或者监督建议书", "在参与制定用人单位的职工福利待遇、社会保险、安全生产等规章制度时，提供意见和建议"]⟩
theorem rule_e02a24ca1f51_10 (e : Evidence) :
    confirmed check_e02a24ca1f51_10 e = true ↔ e.sameCase = true ∧ e.common check_e02a24ca1f51_10.head = .yes ∧
      (∃ s ∈ check_e02a24ca1f51_10.items, matched check_e02a24ca1f51_10 e s = true) ∧
      (requiresAll check_e02a24ca1f51_10.mode = true → ∀ s ∈ check_e02a24ca1f51_10.items, accounted check_e02a24ca1f51_10 e s = true) :=
  confirmed_iff check_e02a24ca1f51_10 e
set_option maxRecDepth 4096 in
example : tests check_e02a24ca1f51_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第十二条（节选）　市政工程设施养护、维修经费按照以下规定承担：（一）市政行政管理部门组织建设和管理的市政工程设施，由同级财政部门按照国家规定的市政工程设施维护定额标准核拨；（二）单位投资建设和管理的市政工程设施，由投资建设的单位承担。
连续编号分项核对·列举事项的分项归属
-/
def check_626236e74fa5_12 : Rule :=
  ⟨"市政工程设施养护、维修经费按照以下规定承担：", .candidate, ["市政行政管理部门组织建设和管理的市政工程设施，由同级财政部门按照国家规定的市政工程设施维护定额标准核拨", "单位投资建设和管理的市政工程设施，由投资建设的单位承担"]⟩
theorem rule_626236e74fa5_12 (e : Evidence) :
    confirmed check_626236e74fa5_12 e = true ↔ e.sameCase = true ∧ e.common check_626236e74fa5_12.head = .yes ∧
      (∃ s ∈ check_626236e74fa5_12.items, matched check_626236e74fa5_12 e s = true) ∧
      (requiresAll check_626236e74fa5_12.mode = true → ∀ s ∈ check_626236e74fa5_12.items, accounted check_626236e74fa5_12 e s = true) :=
  confirmed_iff check_626236e74fa5_12 e
set_option maxRecDepth 4096 in
example : tests check_626236e74fa5_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第十八条（节选）　在城市道路范围内禁止下列行为：（一）进行集市贸易；（二）擅自施工作业、堆放物料；（三）擅自设置台阶、门坡、阳台、站台、书报亭、电话亭、治安亭、指路牌、井具、广告牌等；（四）擅自改装人行道板；（五）设置化粪池；（六）焚烧物品、向路面排水；（七）在人行道上行驶或者擅自停放机动车辆；（八）其他损害、侵占城市道路的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_626236e74fa5_18 : Rule :=
  ⟨"在城市道路范围内禁止下列行为：", .prohibited, ["进行集市贸易", "擅自施工作业、堆放物料", "擅自设置台阶、门坡、阳台、站台、书报亭、电话亭、治安亭、指路牌、井具、广告牌等", "擅自改装人行道板", "设置化粪池", "焚烧物品、向路面排水", "在人行道上行驶或者擅自停放机动车辆", "其他损害、侵占城市道路的行为"]⟩
theorem rule_626236e74fa5_18 (e : Evidence) :
    confirmed check_626236e74fa5_18 e = true ↔ e.sameCase = true ∧ e.common check_626236e74fa5_18.head = .yes ∧
      (∃ s ∈ check_626236e74fa5_18.items, matched check_626236e74fa5_18 e s = true) ∧
      (requiresAll check_626236e74fa5_18.mode = true → ∀ s ∈ check_626236e74fa5_18.items, accounted check_626236e74fa5_18 e s = true) :=
  confirmed_iff check_626236e74fa5_18 e
set_option maxRecDepth 4096 in
example : tests check_626236e74fa5_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
原文节选
第十条（节选）　禁止下列伪造排放检验结果或者出具虚假排放检验报告的行为：（一）未经检验出具检验报告的；（二）伪造、变造原始数据、记录，或者未按照标准等规定采用原始数据、记录的；（三）减少、遗漏或者变更标准等规定的应当检验的项目，或者改变关键检验条件的；（四）调换机动车和非道路移动机械或者改变其原有状态进行检验的；（五）临时更换污染控制装置进行检验的；（六）伪造检验机构公章或者检验专用章，或者伪造授权签字人签名或者签发时间的；（七）其他伪造排放检验结果或者出具虚假排放检验报告的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_f786fecdf63c_10 : Rule :=
  ⟨"禁止下列伪造排放检验结果或者出具虚假排放检验报告的行为：", .prohibited, ["未经检验出具检验报告的", "伪造、变造原始数据、记录，或者未按照标准等规定采用原始数据、记录的", "减少、遗漏或者变更标准等规定的应当检验的项目，或者改变关键检验条件的", "调换机动车和非道路移动机械或者改变其原有状态进行检验的", "临时更换污染控制装置进行检验的", "伪造检验机构公章或者检验专用章，或者伪造授权签字人签名或者签发时间的", "其他伪造排放检验结果或者出具虚假排放检验报告的行为"]⟩
theorem rule_f786fecdf63c_10 (e : Evidence) :
    confirmed check_f786fecdf63c_10 e = true ↔ e.sameCase = true ∧ e.common check_f786fecdf63c_10.head = .yes ∧
      (∃ s ∈ check_f786fecdf63c_10.items, matched check_f786fecdf63c_10 e s = true) ∧
      (requiresAll check_f786fecdf63c_10.mode = true → ∀ s ∈ check_f786fecdf63c_10.items, accounted check_f786fecdf63c_10 e s = true) :=
  confirmed_iff check_f786fecdf63c_10 e
set_option maxRecDepth 4096 in
example : tests check_f786fecdf63c_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第四十六条（节选）　本条例所称严重事故隐患，包括以下情形：（一）电梯未取得许可生产、国家明令淘汰、已经报废或者达到报废条件，继续使用的；（二）电梯未经监督检验或者经检验、检测不合格，继续使用的；（三）电梯安全附件、安全保护装置缺失或者失灵，继续使用的；（四）电梯发生过事故或者有明显故障，未对其进行全面检查、消除事故隐患，继续使用的；（五）电梯超过规定参数、使用范围使用的。
连续编号分项核对·列举事项的分项归属
-/
def check_0b990ed5de5e_46 : Rule :=
  ⟨"本条例所称严重事故隐患，包括以下情形：", .candidate, ["电梯未取得许可生产、国家明令淘汰、已经报废或者达到报废条件，继续使用的", "电梯未经监督检验或者经检验、检测不合格，继续使用的", "电梯安全附件、安全保护装置缺失或者失灵，继续使用的", "电梯发生过事故或者有明显故障，未对其进行全面检查、消除事故隐患，继续使用的", "电梯超过规定参数、使用范围使用的"]⟩
theorem rule_0b990ed5de5e_46 (e : Evidence) :
    confirmed check_0b990ed5de5e_46 e = true ↔ e.sameCase = true ∧ e.common check_0b990ed5de5e_46.head = .yes ∧
      (∃ s ∈ check_0b990ed5de5e_46.items, matched check_0b990ed5de5e_46 e s = true) ∧
      (requiresAll check_0b990ed5de5e_46.mode = true → ∀ s ∈ check_0b990ed5de5e_46.items, accounted check_0b990ed5de5e_46 e s = true) :=
  confirmed_iff check_0b990ed5de5e_46 e
set_option maxRecDepth 4096 in
example : tests check_0b990ed5de5e_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第二十六条（节选）　轨道交通经营单位应当按照以下要求向乘客提供信息服务：（一）通过广播、电子显示屏、网络等向乘客提供列车到达、间隔以及安全提示等信息；（二）在车站醒目处公布首末班车行车时刻、列车运行状况提示和换乘指示；（三）在车站提供问讯服务，车站工作人员在接受乘客问讯时，应当及时准确提供解答；（四）需要调整首末班车行车时刻，或者发生非正常情况、设施故障影响正常运营时，及时通过多种信息发布手段告知乘客。
连续编号分项核对·列举事项的分项归属
-/
def check_28c96519ed73_26 : Rule :=
  ⟨"轨道交通经营单位应当按照以下要求向乘客提供信息服务：", .candidate, ["通过广播、电子显示屏、网络等向乘客提供列车到达、间隔以及安全提示等信息", "在车站醒目处公布首末班车行车时刻、列车运行状况提示和换乘指示", "在车站提供问讯服务，车站工作人员在接受乘客问讯时，应当及时准确提供解答", "需要调整首末班车行车时刻，或者发生非正常情况、设施故障影响正常运营时，及时通过多种信息发布手段告知乘客"]⟩
theorem rule_28c96519ed73_26 (e : Evidence) :
    confirmed check_28c96519ed73_26 e = true ↔ e.sameCase = true ∧ e.common check_28c96519ed73_26.head = .yes ∧
      (∃ s ∈ check_28c96519ed73_26.items, matched check_28c96519ed73_26 e s = true) ∧
      (requiresAll check_28c96519ed73_26.mode = true → ∀ s ∈ check_28c96519ed73_26.items, accounted check_28c96519ed73_26 e s = true) :=
  confirmed_iff check_28c96519ed73_26 e
set_option maxRecDepth 4096 in
example : tests check_28c96519ed73_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
