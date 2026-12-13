import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文节选
第十九条（节选）　市、区县（市）人民政府及其有关部门应当采取下列措施，促进冰雪运动产业发展：（一）引导各类市场主体积极参与冰雪运动产业的投资、建设和运营，支持发展特色化、差异化冰雪运动产业，完善冰雪运动产业链，提升产业集聚效应；（二）支持冰雪装备制造企业加大研发投入和科技创新，推动冰雪机器人、造雪机、滑雪场索道、穿戴护具等与冰雪运动有关的装备器材科技成果转化应用，并加强知识产权的保护；（三）争取国家重大专项资金支持，组织高等院校、科研机构、企业重点攻关冰雪运动装备制造、冰雪装备材料等关键技术；（四）搭建高水平国际冰雪运动和冰雪运动产业交流合作平台，依托冰雪节、重大冰雪赛事举办冰雪经济博览会等会议和展览活动，促进产业协同发展；（五）推进冰雪运动与旅游产业融合，拓展冰雪运动旅游的产品体系，打造冰雪运动旅游精品路线和特色品牌；（六）支持各类市场主体依法引进或者举办冰雪运动赛事，培育具有本市特色、观赏性强、群众参与度高的标志性冰雪运动赛事，推动冰雪赛事进景区、进街区、进商圈；（七）推动冰雪运动与历史文化、民俗文化融合发展，丰富冰雪运动文化产品种类，形成具有本市特色的冰雪运动文化产业；（八）提升冰雪运动健身、培训和康复医疗的规范化和专业化水平，满足不同群体需求，推动冰雪运动普及发展；（九）推动完善与冰雪运动产业相关的交通、物流、餐饮、住宿、通讯、医疗等配套设施建设；（十）促进冰雪运动产业发展的其他措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_f34730251f66_19 : Rule :=
  ⟨"市、区县（市）人民政府及其有关部门应当采取下列措施，促进冰雪运动产业发展：", .duty, ["引导各类市场主体积极参与冰雪运动产业的投资、建设和运营，支持发展特色化、差异化冰雪运动产业，完善冰雪运动产业链，提升产业集聚效应", "支持冰雪装备制造企业加大研发投入和科技创新，推动冰雪机器人、造雪机、滑雪场索道、穿戴护具等与冰雪运动有关的装备器材科技成果转化应用，并加强知识产权的保护", "争取国家重大专项资金支持，组织高等院校、科研机构、企业重点攻关冰雪运动装备制造、冰雪装备材料等关键技术", "搭建高水平国际冰雪运动和冰雪运动产业交流合作平台，依托冰雪节、重大冰雪赛事举办冰雪经济博览会等会议和展览活动，促进产业协同发展", "推进冰雪运动与旅游产业融合，拓展冰雪运动旅游的产品体系，打造冰雪运动旅游精品路线和特色品牌", "支持各类市场主体依法引进或者举办冰雪运动赛事，培育具有本市特色、观赏性强、群众参与度高的标志性冰雪运动赛事，推动冰雪赛事进景区、进街区、进商圈", "推动冰雪运动与历史文化、民俗文化融合发展，丰富冰雪运动文化产品种类，形成具有本市特色的冰雪运动文化产业", "提升冰雪运动健身、培训和康复医疗的规范化和专业化水平，满足不同群体需求，推动冰雪运动普及发展", "推动完善与冰雪运动产业相关的交通、物流、餐饮、住宿、通讯、医疗等配套设施建设", "促进冰雪运动产业发展的其他措施"]⟩
theorem rule_f34730251f66_19 (e : Evidence) :
    confirmed check_f34730251f66_19 e = true ↔ e.sameCase = true ∧ e.common check_f34730251f66_19.head = .yes ∧
      (∃ s ∈ check_f34730251f66_19.items, matched check_f34730251f66_19 e s = true) ∧
      (requiresAll check_f34730251f66_19.mode = true → ∀ s ∈ check_f34730251f66_19.items, accounted check_f34730251f66_19 e s = true) :=
  confirmed_iff check_f34730251f66_19 e
set_option maxRecDepth 4096 in
example : tests check_f34730251f66_19 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第八条（节选）　人社部门对下列事项实施劳动保障监察：（一）用人单位制定内部劳动保障规章制度的情况；（二）劳动合同、集体合同的签订和履行情况；（三）用人单位执行工作时间和休息休假规定的情况；（四）用人单位为招用人员办理招用备案手续和就业登记的情况；（五）用人单位执行职业培训和招用技术工种规定的情况；（六）用人单位执行女职工、未成年工特殊劳动保护规定和禁止使用童工规定的情况；（七）用人单位办理社会保险事项的情况；（八）用人单位建立职工名册和工资支付明细表情况、支付劳动者工资、经济补偿、赔偿金和执行最低工资标准的情况；（九）用人单位执行工资保障金管理制度的情况；（十）劳务派遣单位和用工单位执行劳务派遣管理规定的情况；（十一）职业介绍机构、职业技能培训机构和职业技能考核鉴定机构执行有关职业介绍、职业技能培训和职业技能考核鉴定规定的情况；（十二）医疗保险定点医疗机构、医疗保险定点药品零售药店、工伤保险协议医疗机构执行有关医疗保险定点医疗服务、工伤保险协议医疗服务规定的情况；（十三）用人单位执行独生子女父母奖励费、退休养老补助、补充养老保险有关规定的情况；（十四）法律、法规和规章规定的其他劳动保障监察事项。
连续编号分项核对·列举事项的分项归属
-/
def check_0827004afcca_8 : Rule :=
  ⟨"人社部门对下列事项实施劳动保障监察：", .candidate, ["用人单位制定内部劳动保障规章制度的情况", "劳动合同、集体合同的签订和履行情况", "用人单位执行工作时间和休息休假规定的情况", "用人单位为招用人员办理招用备案手续和就业登记的情况", "用人单位执行职业培训和招用技术工种规定的情况", "用人单位执行女职工、未成年工特殊劳动保护规定和禁止使用童工规定的情况", "用人单位办理社会保险事项的情况", "用人单位建立职工名册和工资支付明细表情况、支付劳动者工资、经济补偿、赔偿金和执行最低工资标准的情况", "用人单位执行工资保障金管理制度的情况", "劳务派遣单位和用工单位执行劳务派遣管理规定的情况", "职业介绍机构、职业技能培训机构和职业技能考核鉴定机构执行有关职业介绍、职业技能培训和职业技能考核鉴定规定的情况", "医疗保险定点医疗机构、医疗保险定点药品零售药店、工伤保险协议医疗机构执行有关医疗保险定点医疗服务、工伤保险协议医疗服务规定的情况", "用人单位执行独生子女父母奖励费、退休养老补助、补充养老保险有关规定的情况", "法律、法规和规章规定的其他劳动保障监察事项"]⟩
theorem rule_0827004afcca_8 (e : Evidence) :
    confirmed check_0827004afcca_8 e = true ↔ e.sameCase = true ∧ e.common check_0827004afcca_8.head = .yes ∧
      (∃ s ∈ check_0827004afcca_8.items, matched check_0827004afcca_8 e s = true) ∧
      (requiresAll check_0827004afcca_8.mode = true → ∀ s ∈ check_0827004afcca_8.items, accounted check_0827004afcca_8 e s = true) :=
  confirmed_iff check_0827004afcca_8 e
set_option maxRecDepth 4096 in
example : tests check_0827004afcca_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第六条（节选）　市、县（市）人民政府城乡规划和土地资产管理委员会（以下简称规划委员会）履行下列历史文化名城保护职责：（一）审议历史文化名城的保护规划以及历史城区等专项规划、历史文化名城的重大政策措施和历史文化名城保护工作中重大问题的解决方案；（二）审议历史文化名城保护名录的内容和调整方案；（三）指导、协调历史文化名城保护的有关工作；（四）指导、协调历史文化名城保护方面重大突发事件的处理；（五）审议本级人民政府认为与历史文化名城保护有关的其他重大事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_826390397154_6 : Rule :=
  ⟨"市、县（市）人民政府城乡规划和土地资产管理委员会（以下简称规划委员会）履行下列历史文化名城保护职责：", .role, ["审议历史文化名城的保护规划以及历史城区等专项规划、历史文化名城的重大政策措施和历史文化名城保护工作中重大问题的解决方案", "审议历史文化名城保护名录的内容和调整方案", "指导、协调历史文化名城保护的有关工作", "指导、协调历史文化名城保护方面重大突发事件的处理", "审议本级人民政府认为与历史文化名城保护有关的其他重大事项"]⟩
theorem rule_826390397154_6 (e : Evidence) :
    confirmed check_826390397154_6 e = true ↔ e.sameCase = true ∧ e.common check_826390397154_6.head = .yes ∧
      (∃ s ∈ check_826390397154_6.items, matched check_826390397154_6 e s = true) ∧
      (requiresAll check_826390397154_6.mode = true → ∀ s ∈ check_826390397154_6.items, accounted check_826390397154_6 e s = true) :=
  confirmed_iff check_826390397154_6 e
set_option maxRecDepth 4096 in
example : tests check_826390397154_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第十条（节选）　城市、镇的总体规划按照下列规定组织编制、上报审批：（一）哈尔滨市城市总体规划由市人民政府组织编制，经省人民政府审查同意后，报国务院审批；（二）县级市的城市总体规划由县级市人民政府组织编制，经市人民政府审查同意后，报省人民政府审批；（三）县人民政府所在地镇的总体规划，由县人民政府组织编制，报市人民政府审批；（四）其他镇的总体规划，由镇人民政府组织编制，隶属于区的，由区人民政府报市人民政府审批；隶属于县（市）的，报县（市）人民政府审批。
连续编号分项核对·列举事项的分项归属
-/
def check_74a9f6ad62ef_10 : Rule :=
  ⟨"城市、镇的总体规划按照下列规定组织编制、上报审批：", .candidate, ["哈尔滨市城市总体规划由市人民政府组织编制，经省人民政府审查同意后，报国务院审批", "县级市的城市总体规划由县级市人民政府组织编制，经市人民政府审查同意后，报省人民政府审批", "县人民政府所在地镇的总体规划，由县人民政府组织编制，报市人民政府审批", "其他镇的总体规划，由镇人民政府组织编制，隶属于区的，由区人民政府报市人民政府审批；隶属于县（市）的，报县（市）人民政府审批"]⟩
theorem rule_74a9f6ad62ef_10 (e : Evidence) :
    confirmed check_74a9f6ad62ef_10 e = true ↔ e.sameCase = true ∧ e.common check_74a9f6ad62ef_10.head = .yes ∧
      (∃ s ∈ check_74a9f6ad62ef_10.items, matched check_74a9f6ad62ef_10 e s = true) ∧
      (requiresAll check_74a9f6ad62ef_10.mode = true → ∀ s ∈ check_74a9f6ad62ef_10.items, accounted check_74a9f6ad62ef_10 e s = true) :=
  confirmed_iff check_74a9f6ad62ef_10 e
set_option maxRecDepth 4096 in
example : tests check_74a9f6ad62ef_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第三十六条（节选）　在乡、村庄规划区内进行下列建设活动，建设单位或者个人依法取得乡村建设规划许可证后，方可办理用地审批手续：（一）乡镇企业、乡村公共设施和公益事业建设；（二）农村村民集中住宅建设；（三）需要申请用地进行村民个人住宅建设的。
连续编号分项核对·列举事项的分项归属
-/
def check_74a9f6ad62ef_36 : Rule :=
  ⟨"在乡、村庄规划区内进行下列建设活动，建设单位或者个人依法取得乡村建设规划许可证后，方可办理用地审批手续：", .candidate, ["乡镇企业、乡村公共设施和公益事业建设", "农村村民集中住宅建设", "需要申请用地进行村民个人住宅建设的"]⟩
theorem rule_74a9f6ad62ef_36 (e : Evidence) :
    confirmed check_74a9f6ad62ef_36 e = true ↔ e.sameCase = true ∧ e.common check_74a9f6ad62ef_36.head = .yes ∧
      (∃ s ∈ check_74a9f6ad62ef_36.items, matched check_74a9f6ad62ef_36 e s = true) ∧
      (requiresAll check_74a9f6ad62ef_36.mode = true → ∀ s ∈ check_74a9f6ad62ef_36.items, accounted check_74a9f6ad62ef_36 e s = true) :=
  confirmed_iff check_74a9f6ad62ef_36 e
set_option maxRecDepth 4096 in
example : tests check_74a9f6ad62ef_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第三十四条（节选）　公共汽车、电车驾驶员、乘务员在营运中应当遵守下列规定：（一）按照规定的线路、站点、班次、时间营运,依次进站、停靠，不得拒载、捡客、越站、超时等客或者敞门运行;（二）起车、停车平稳，路况不平整时减速慢行，不得争道抢行；（三）携带《机动车驾驶证》、《营运证》，佩戴《驾驶员服务监督卡》；（四）开启电子报站设备和车载显示屏，电子报站设备发生故障时，进行口语报站；（五）不得吸烟、聊天、使用手机；（六）不得载客加油、加气；（七）执行免费、优惠乘车规定；（八）备有付费凭据；（九）为老、幼、病、残、孕乘客提供必要的帮助；（十）冬季室外温度低于零下10℃时开启暖风设施，夏季室外温度高于零上26℃时，空调车辆开启空调设施；（十一）车辆发生故障不能继续行驶的，安排乘客换乘同线路后续车辆，属于末车的，即时通知所在公交企业安排其他车辆继续营运；（十二）维护车辆、船只内秩序，发现有违法犯罪行为，及时报警并协助公安机关进行处理。
连续编号分项核对·逐项要求的履行记录
-/
def check_b5fb1aad4ce3_34 : Rule :=
  ⟨"公共汽车、电车驾驶员、乘务员在营运中应当遵守下列规定：", .duty, ["按照规定的线路、站点、班次、时间营运,依次进站、停靠，不得拒载、捡客、越站、超时等客或者敞门运行", "起车、停车平稳，路况不平整时减速慢行，不得争道抢行", "携带《机动车驾驶证》、《营运证》，佩戴《驾驶员服务监督卡》", "开启电子报站设备和车载显示屏，电子报站设备发生故障时，进行口语报站", "不得吸烟、聊天、使用手机", "不得载客加油、加气", "执行免费、优惠乘车规定", "备有付费凭据", "为老、幼、病、残、孕乘客提供必要的帮助", "冬季室外温度低于零下10℃时开启暖风设施，夏季室外温度高于零上26℃时，空调车辆开启空调设施", "车辆发生故障不能继续行驶的，安排乘客换乘同线路后续车辆，属于末车的，即时通知所在公交企业安排其他车辆继续营运", "维护车辆、船只内秩序，发现有违法犯罪行为，及时报警并协助公安机关进行处理"]⟩
theorem rule_b5fb1aad4ce3_34 (e : Evidence) :
    confirmed check_b5fb1aad4ce3_34 e = true ↔ e.sameCase = true ∧ e.common check_b5fb1aad4ce3_34.head = .yes ∧
      (∃ s ∈ check_b5fb1aad4ce3_34.items, matched check_b5fb1aad4ce3_34 e s = true) ∧
      (requiresAll check_b5fb1aad4ce3_34.mode = true → ∀ s ∈ check_b5fb1aad4ce3_34.items, accounted check_b5fb1aad4ce3_34 e s = true) :=
  confirmed_iff check_b5fb1aad4ce3_34 e
set_option maxRecDepth 4096 in
example : tests check_b5fb1aad4ce3_34 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第十五条（节选）　建设单位应当在办理城市道路建设工程竣工备案后十五日之内，向市住房和城乡建设主管部门书面提出建管交接申请，并提交下列材料：（一）书面申请；（二）工程竣工备案书；（三）工程竣工图纸和完整的建设内业资料；（四）工程竣工验收报告；（五）城市道路工程质量评估报告；（六）住房和城乡建设、自然资源和规划、城管、公安交通、生态环境等有关主管部门对专项工程的认可和准许使用文件；（七）工程质量保修书。
连续编号分项核对·逐项要求的履行记录
-/
def check_764f5b15458f_15 : Rule :=
  ⟨"建设单位应当在办理城市道路建设工程竣工备案后十五日之内，向市住房和城乡建设主管部门书面提出建管交接申请，并提交下列材料：", .duty, ["书面申请", "工程竣工备案书", "工程竣工图纸和完整的建设内业资料", "工程竣工验收报告", "城市道路工程质量评估报告", "住房和城乡建设、自然资源和规划、城管、公安交通、生态环境等有关主管部门对专项工程的认可和准许使用文件", "工程质量保修书"]⟩
theorem rule_764f5b15458f_15 (e : Evidence) :
    confirmed check_764f5b15458f_15 e = true ↔ e.sameCase = true ∧ e.common check_764f5b15458f_15.head = .yes ∧
      (∃ s ∈ check_764f5b15458f_15.items, matched check_764f5b15458f_15 e s = true) ∧
      (requiresAll check_764f5b15458f_15.mode = true → ∀ s ∈ check_764f5b15458f_15.items, accounted check_764f5b15458f_15 e s = true) :=
  confirmed_iff check_764f5b15458f_15 e
set_option maxRecDepth 4096 in
example : tests check_764f5b15458f_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第四十五条（节选）　下列情形不得挖掘城市道路：（一）建设的城市道路交付使用后五年内；（二）大修的城市道路竣工三年内；（三）在当年十月二十日至次年四月二十日城市道路禁挖期内；（四）同一道路地下相同管线建设竣工后未满三年的；（五）挖道单位违反挖掘城市道路规定，经查处未整改的；（六）法律、法规规定其他不得挖掘城市道路的情形。
连续编号分项核对·列举禁令的行为命中
-/
def check_764f5b15458f_45 : Rule :=
  ⟨"下列情形不得挖掘城市道路：", .prohibited, ["建设的城市道路交付使用后五年内", "大修的城市道路竣工三年内", "在当年十月二十日至次年四月二十日城市道路禁挖期内", "同一道路地下相同管线建设竣工后未满三年的", "挖道单位违反挖掘城市道路规定，经查处未整改的", "法律、法规规定其他不得挖掘城市道路的情形"]⟩
theorem rule_764f5b15458f_45 (e : Evidence) :
    confirmed check_764f5b15458f_45 e = true ↔ e.sameCase = true ∧ e.common check_764f5b15458f_45.head = .yes ∧
      (∃ s ∈ check_764f5b15458f_45.items, matched check_764f5b15458f_45 e s = true) ∧
      (requiresAll check_764f5b15458f_45.mode = true → ∀ s ∈ check_764f5b15458f_45.items, accounted check_764f5b15458f_45 e s = true) :=
  confirmed_iff check_764f5b15458f_45 e
set_option maxRecDepth 4096 in
example : tests check_764f5b15458f_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第四十九条（节选）　违反本条例规定，客运出租汽车驾驶员有下列情形之一的，由交通运输部门责令改正，吊销从业资格证：（一）违反客运服务标准，年度考核不合格；（二）累计两次破坏计价器准确度；（三）出现服务质量问题，造成较大负面影响；（四）利用营运车辆进行违法活动；（五）组织、参与非法聚集、停运罢运、堵塞交通；（六）在营运中严重扰乱车站、港口、码头、机场等公共场所秩序，累计三次被公安机关给予行政处罚；（七）侮辱或者殴打乘客、管理人员受到行政拘留处罚；（八）被判处刑罚。
连续编号分项核对·择一事由的触发
-/
def check_cde91cab2cd8_49 : Rule :=
  ⟨"违反本条例规定，客运出租汽车驾驶员有下列情形之一的，由交通运输部门责令改正，吊销从业资格证：", .reason, ["违反客运服务标准，年度考核不合格", "累计两次破坏计价器准确度", "出现服务质量问题，造成较大负面影响", "利用营运车辆进行违法活动", "组织、参与非法聚集、停运罢运、堵塞交通", "在营运中严重扰乱车站、港口、码头、机场等公共场所秩序，累计三次被公安机关给予行政处罚", "侮辱或者殴打乘客、管理人员受到行政拘留处罚", "被判处刑罚"]⟩
theorem rule_cde91cab2cd8_49 (e : Evidence) :
    confirmed check_cde91cab2cd8_49 e = true ↔ e.sameCase = true ∧ e.common check_cde91cab2cd8_49.head = .yes ∧
      (∃ s ∈ check_cde91cab2cd8_49.items, matched check_cde91cab2cd8_49 e s = true) ∧
      (requiresAll check_cde91cab2cd8_49.mode = true → ∀ s ∈ check_cde91cab2cd8_49.items, accounted check_cde91cab2cd8_49 e s = true) :=
  confirmed_iff check_cde91cab2cd8_49 e
set_option maxRecDepth 4096 in
example : tests check_cde91cab2cd8_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第十五条（节选）　居家养老服务设施主要用于以下服务：（一）日间照料、短期托养、助餐、助洁、助浴、助行、代办等生活照料服务；（二）家庭护理、健康体检、康复保健、紧急援助等健康护理服务；（三）关怀访视、生活陪伴、心理咨询、情绪疏导、临终关怀等精神慰藉服务；（四）文化娱乐、体育健身、知识讲座、法律咨询等有益于老年人身心健康的服务；（五）符合居家养老服务要求的其他服务。
连续编号分项核对·列举事项的分项归属
-/
def check_4e8c88a4fc02_15 : Rule :=
  ⟨"居家养老服务设施主要用于以下服务：", .candidate, ["日间照料、短期托养、助餐、助洁、助浴、助行、代办等生活照料服务", "家庭护理、健康体检、康复保健、紧急援助等健康护理服务", "关怀访视、生活陪伴、心理咨询、情绪疏导、临终关怀等精神慰藉服务", "文化娱乐、体育健身、知识讲座、法律咨询等有益于老年人身心健康的服务", "符合居家养老服务要求的其他服务"]⟩
theorem rule_4e8c88a4fc02_15 (e : Evidence) :
    confirmed check_4e8c88a4fc02_15 e = true ↔ e.sameCase = true ∧ e.common check_4e8c88a4fc02_15.head = .yes ∧
      (∃ s ∈ check_4e8c88a4fc02_15.items, matched check_4e8c88a4fc02_15 e s = true) ∧
      (requiresAll check_4e8c88a4fc02_15.mode = true → ∀ s ∈ check_4e8c88a4fc02_15.items, accounted check_4e8c88a4fc02_15 e s = true) :=
  confirmed_iff check_4e8c88a4fc02_15 e
set_option maxRecDepth 4096 in
example : tests check_4e8c88a4fc02_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第三十一条（节选）　建设行政主管部门对单位和个人的下列不良行为，应当及时向社会公布：（一）未依法取得建设审批手续擅自开工建设的；（二）通过欺骗手段取得建设审批手续的；（三）不具备法定从业资格或者超越法定从业资格从事建筑活动的；（四）违反承发包管理规定承发包工程的；（五）违法进行建设工程项目招标投标的；（六）不依法签订建设工程合同的；（七）拖欠工程款等不依法履行建设工程合同的；（八）不按照审查合格的施工图设计文件施工的；（九）违反工程质量管理规定的；（十）施工质量低劣的；（十一）造成安全、质量事故的；（十二）违法分包工程的；（十三）拖欠务工人员工资的；（十四）中介服务机构违法从事建筑活动的；（十五）其他违反法律法规规章规定的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_8b7cb6ae18ec_31 : Rule :=
  ⟨"建设行政主管部门对单位和个人的下列不良行为，应当及时向社会公布：", .candidate, ["未依法取得建设审批手续擅自开工建设的", "通过欺骗手段取得建设审批手续的", "不具备法定从业资格或者超越法定从业资格从事建筑活动的", "违反承发包管理规定承发包工程的", "违法进行建设工程项目招标投标的", "不依法签订建设工程合同的", "拖欠工程款等不依法履行建设工程合同的", "不按照审查合格的施工图设计文件施工的", "违反工程质量管理规定的", "施工质量低劣的", "造成安全、质量事故的", "违法分包工程的", "拖欠务工人员工资的", "中介服务机构违法从事建筑活动的", "其他违反法律法规规章规定的行为"]⟩
theorem rule_8b7cb6ae18ec_31 (e : Evidence) :
    confirmed check_8b7cb6ae18ec_31 e = true ↔ e.sameCase = true ∧ e.common check_8b7cb6ae18ec_31.head = .yes ∧
      (∃ s ∈ check_8b7cb6ae18ec_31.items, matched check_8b7cb6ae18ec_31 e s = true) ∧
      (requiresAll check_8b7cb6ae18ec_31.mode = true → ∀ s ∈ check_8b7cb6ae18ec_31.items, accounted check_8b7cb6ae18ec_31 e s = true) :=
  confirmed_iff check_8b7cb6ae18ec_31 e
set_option maxRecDepth 4096 in
example : tests check_8b7cb6ae18ec_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《哈尔滨市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9bb86af0bda
原文节选
第六条（节选）　下列区域及路段除市区号牌中的黑A牌照以及警用、抢险等公务用途摩托车外，其他号牌摩托车禁止通行：（一）市区四环路围合区域（不含四环），哈尔滨新区的平房片区和利民经济技术开发区所在区域；（二）市公安交管部门划定并向社会公布的其他区域或者路段。
连续编号分项核对·列举事项的分项归属
-/
def check_f3464ab0702f_6 : Rule :=
  ⟨"下列区域及路段除市区号牌中的黑A牌照以及警用、抢险等公务用途摩托车外，其他号牌摩托车禁止通行：", .candidate, ["市区四环路围合区域（不含四环），哈尔滨新区的平房片区和利民经济技术开发区所在区域", "市公安交管部门划定并向社会公布的其他区域或者路段"]⟩
theorem rule_f3464ab0702f_6 (e : Evidence) :
    confirmed check_f3464ab0702f_6 e = true ↔ e.sameCase = true ∧ e.common check_f3464ab0702f_6.head = .yes ∧
      (∃ s ∈ check_f3464ab0702f_6.items, matched check_f3464ab0702f_6 e s = true) ∧
      (requiresAll check_f3464ab0702f_6.mode = true → ∀ s ∈ check_f3464ab0702f_6.items, accounted check_f3464ab0702f_6 e s = true) :=
  confirmed_iff check_f3464ab0702f_6 e
set_option maxRecDepth 4096 in
example : tests check_f3464ab0702f_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第二十四条（节选）　市、区县（市）人民政府有关部门应当按照职责做好下列文明行为促进工作：（一）文化广电和旅游部门应当加强公共文化服务，弘扬中华优秀传统文化和地域民俗文化，规范旅游经营者、旅游从业人员的经营服务行为，加强文明旅游宣传；（二）教育部门应当将文明行为教育及城市历史、城市文化知识纳入教育、教学内容，加强师德师风建设，提升师生文明素养；（三）公安机关交通管理部门应当加强道路交通管理和文明出行宣传，有效制止交通不文明行为；（四）交通运输部门应当加强对公共汽车、出租车等客运经营单位的监督管理，提高从业人员职业道德和文明素质，提升文明服务水平；（五）民政部门应当加强志愿服务指导，推进婚俗和殡葬改革，倡导文明新风；（六）农业农村部门应当组织推进农村移风易俗，推动文明乡风、淳朴民风、良好家风建设，提升农民精神风貌，提高乡村社会文明程度；（七）住房与城乡建设、城市管理、生态环境、自然资源和规划等部门，应当对损害市政基础设施、市容环境、生态环境、城乡绿化等不文明行为加强监管，及时有效制止；（八）卫生健康部门应当加强文明行医、文明就医宣传，加强医务人员职业道德建设，改善医疗服务，维护公平有序就医环境；（九）社会信用管理部门应当加强诚信宣传，引导公民诚实守信，推进全社会诚信建设；（十）市场监督管理部门应当规范和维护市场秩序，营造重诺守约、公平竞争、文明经营的市场环境；（十一）互联网信息管理部门应当完善互联网信息管理和监督机制，加强对网络不文明行为的监测，推动网络文明建设。
连续编号分项核对·列举事项的分项归属
-/
def check_0f638236db51_24 : Rule :=
  ⟨"市、区县（市）人民政府有关部门应当按照职责做好下列文明行为促进工作：", .candidate, ["文化广电和旅游部门应当加强公共文化服务，弘扬中华优秀传统文化和地域民俗文化，规范旅游经营者、旅游从业人员的经营服务行为，加强文明旅游宣传", "教育部门应当将文明行为教育及城市历史、城市文化知识纳入教育、教学内容，加强师德师风建设，提升师生文明素养", "公安机关交通管理部门应当加强道路交通管理和文明出行宣传，有效制止交通不文明行为", "交通运输部门应当加强对公共汽车、出租车等客运经营单位的监督管理，提高从业人员职业道德和文明素质，提升文明服务水平", "民政部门应当加强志愿服务指导，推进婚俗和殡葬改革，倡导文明新风", "农业农村部门应当组织推进农村移风易俗，推动文明乡风、淳朴民风、良好家风建设，提升农民精神风貌，提高乡村社会文明程度", "住房与城乡建设、城市管理、生态环境、自然资源和规划等部门，应当对损害市政基础设施、市容环境、生态环境、城乡绿化等不文明行为加强监管，及时有效制止", "卫生健康部门应当加强文明行医、文明就医宣传，加强医务人员职业道德建设，改善医疗服务，维护公平有序就医环境", "社会信用管理部门应当加强诚信宣传，引导公民诚实守信，推进全社会诚信建设", "市场监督管理部门应当规范和维护市场秩序，营造重诺守约、公平竞争、文明经营的市场环境", "互联网信息管理部门应当完善互联网信息管理和监督机制，加强对网络不文明行为的监测，推动网络文明建设"]⟩
theorem rule_0f638236db51_24 (e : Evidence) :
    confirmed check_0f638236db51_24 e = true ↔ e.sameCase = true ∧ e.common check_0f638236db51_24.head = .yes ∧
      (∃ s ∈ check_0f638236db51_24.items, matched check_0f638236db51_24 e s = true) ∧
      (requiresAll check_0f638236db51_24.mode = true → ∀ s ∈ check_0f638236db51_24.items, accounted check_0f638236db51_24 e s = true) :=
  confirmed_iff check_0f638236db51_24 e
set_option maxRecDepth 4096 in
example : tests check_0f638236db51_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第十七条（节选）　不具备保管条件，可能影响档案安全的，档案行政管理部门可以采取下列措施：（一）属于国家所有并已列入档案馆收集范围的档案，由有关档案馆提前接收入馆；未列入档案馆收集范围的档案，由有关档案馆代为保管；（二）属于集体和个人所有并对国家和社会具有保存价值或者应当保密的档案，由有关档案馆代为保管；必要时，可以收购或者征购。
连续编号分项核对·列举事项的分项归属
-/
def check_0dff670eab84_17 : Rule :=
  ⟨"不具备保管条件，可能影响档案安全的，档案行政管理部门可以采取下列措施：", .candidate, ["属于国家所有并已列入档案馆收集范围的档案，由有关档案馆提前接收入馆；未列入档案馆收集范围的档案，由有关档案馆代为保管", "属于集体和个人所有并对国家和社会具有保存价值或者应当保密的档案，由有关档案馆代为保管；必要时，可以收购或者征购"]⟩
theorem rule_0dff670eab84_17 (e : Evidence) :
    confirmed check_0dff670eab84_17 e = true ↔ e.sameCase = true ∧ e.common check_0dff670eab84_17.head = .yes ∧
      (∃ s ∈ check_0dff670eab84_17.items, matched check_0dff670eab84_17 e s = true) ∧
      (requiresAll check_0dff670eab84_17.mode = true → ∀ s ∈ check_0dff670eab84_17.items, accounted check_0dff670eab84_17 e s = true) :=
  confirmed_iff check_0dff670eab84_17 e
set_option maxRecDepth 4096 in
example : tests check_0dff670eab84_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第十二条（节选）　水生态监测包括以下内容：（一）水位、流速、泥沙含量等水文监测；（二）鱼类、底栖动物、浮游生物、水生植物等水生生物监测；（三）水体理化指标的水质监测。
连续编号分项核对·列举事项的分项归属
-/
def check_06f057ae29d9_12 : Rule :=
  ⟨"水生态监测包括以下内容：", .candidate, ["水位、流速、泥沙含量等水文监测", "鱼类、底栖动物、浮游生物、水生植物等水生生物监测", "水体理化指标的水质监测"]⟩
theorem rule_06f057ae29d9_12 (e : Evidence) :
    confirmed check_06f057ae29d9_12 e = true ↔ e.sameCase = true ∧ e.common check_06f057ae29d9_12.head = .yes ∧
      (∃ s ∈ check_06f057ae29d9_12.items, matched check_06f057ae29d9_12 e s = true) ∧
      (requiresAll check_06f057ae29d9_12.mode = true → ∀ s ∈ check_06f057ae29d9_12.items, accounted check_06f057ae29d9_12 e s = true) :=
  confirmed_iff check_06f057ae29d9_12 e
set_option maxRecDepth 4096 in
example : tests check_06f057ae29d9_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第三十一条（节选）　在下列河道管理范围内不得采砂：（一）堤防迎水面五十米以内；（二）河床凹岸、堤防险工地段及河道整治工程周边一百米以内；（三）铁路桥及国家级公路桥、引道及防护工程上下游各五百米以内；一般公路桥、引道及防护工程上下游各二百米以内；（四）航道整治工程上游三百米，下游二百米以内；（五）拦河闸坝、泵站引水口上下游各三百米以内；（六）水文测验断面和设施上下游各一千米以内；（七）跨河道电缆、高压线的塔（杆）及穿河道管线上下游各二百米以内。
连续编号分项核对·列举禁令的行为命中
-/
def check_1011717703fe_31 : Rule :=
  ⟨"在下列河道管理范围内不得采砂：", .prohibited, ["堤防迎水面五十米以内", "河床凹岸、堤防险工地段及河道整治工程周边一百米以内", "铁路桥及国家级公路桥、引道及防护工程上下游各五百米以内；一般公路桥、引道及防护工程上下游各二百米以内", "航道整治工程上游三百米，下游二百米以内", "拦河闸坝、泵站引水口上下游各三百米以内", "水文测验断面和设施上下游各一千米以内", "跨河道电缆、高压线的塔（杆）及穿河道管线上下游各二百米以内"]⟩
theorem rule_1011717703fe_31 (e : Evidence) :
    confirmed check_1011717703fe_31 e = true ↔ e.sameCase = true ∧ e.common check_1011717703fe_31.head = .yes ∧
      (∃ s ∈ check_1011717703fe_31.items, matched check_1011717703fe_31 e s = true) ∧
      (requiresAll check_1011717703fe_31.mode = true → ∀ s ∈ check_1011717703fe_31.items, accounted check_1011717703fe_31 e s = true) :=
  confirmed_iff check_1011717703fe_31 e
set_option maxRecDepth 4096 in
example : tests check_1011717703fe_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第二十八条（节选）　国家机关根据履行职责需要，在下列工作中查询使用社会信用信息：（一）实施行政许可、监督检查；（二）政府采购、招标投标、财政性资金项目安排、资质审核等；（三）国家工作人员招录、岗位聘用；（四）表彰奖励；（五）其他依法依规应当查询使用社会信用信息的工作。
连续编号分项核对·列举事项的分项归属
-/
def check_94544702489d_28 : Rule :=
  ⟨"国家机关根据履行职责需要，在下列工作中查询使用社会信用信息：", .candidate, ["实施行政许可、监督检查", "政府采购、招标投标、财政性资金项目安排、资质审核等", "国家工作人员招录、岗位聘用", "表彰奖励", "其他依法依规应当查询使用社会信用信息的工作"]⟩
theorem rule_94544702489d_28 (e : Evidence) :
    confirmed check_94544702489d_28 e = true ↔ e.sameCase = true ∧ e.common check_94544702489d_28.head = .yes ∧
      (∃ s ∈ check_94544702489d_28.items, matched check_94544702489d_28 e s = true) ∧
      (requiresAll check_94544702489d_28.mode = true → ∀ s ∈ check_94544702489d_28.items, accounted check_94544702489d_28 e s = true) :=
  confirmed_iff check_94544702489d_28 e
set_option maxRecDepth 4096 in
example : tests check_94544702489d_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
