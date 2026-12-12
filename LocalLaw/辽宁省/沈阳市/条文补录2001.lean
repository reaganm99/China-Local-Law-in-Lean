import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第二十条（节选）　公共体育设施管理单位，应当履行以下义务：（一）建立健全安全管理制度和服务规范；（二）公示服务内容和开放时间；（三）收取成本费用的，在公共体育设施的醒目位置，公示收费标准和依据；（四）配备符合国家安全标准的设施，并在公共体育设施的醒目位置标明设施的使用方法、注意事项及安全提示；（五）定期对设施进行保养、检查并及时维修、更换，保证设施使用安全；（六）按照国家标准配备安全防护设备以及人员；（七）符合国家、省的其他相关规定。
清单义务适用
-/
def check_e2642e249346_20 : Rule := ⟨.duty, "公共体育设施管理单位，应当履行以下义务：", ["建立健全安全管理制度和服务规范", "公示服务内容和开放时间", "收取成本费用的，在公共体育设施的醒目位置，公示收费标准和依据", "配备符合国家安全标准的设施，并在公共体育设施的醒目位置标明设施的使用方法、注意事项及安全提示", "定期对设施进行保养、检查并及时维修、更换，保证设施使用安全", "按照国家标准配备安全防护设备以及人员", "符合国家、省的其他相关规定"]⟩
theorem rule_e2642e249346_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_e2642e249346_20.items[k]? = some s) (a : eligible e s) :
    review check_e2642e249346_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e2642e249346_20 e k s h a
example : tests check_e2642e249346_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第二十九条（节选）　地铁运营单位应当向乘客提供下列信息服务和问询服务：（一）通过广播、电子显示屏等向乘客提供列车到达、间隔以及安全提示等信息；（二）在车站醒目处公布首末班车行车时刻、列车运行状况提示和换乘指示；（三）在车厢内醒目处张贴乘客守则；（四）调整首末班车行车时间或者因故延误，及时通过多种信息发布方式告知乘客。
清单义务适用
-/
def check_7cf88e5d32b3_29 : Rule := ⟨.duty, "地铁运营单位应当向乘客提供下列信息服务和问询服务：", ["通过广播、电子显示屏等向乘客提供列车到达、间隔以及安全提示等信息", "在车站醒目处公布首末班车行车时刻、列车运行状况提示和换乘指示", "在车厢内醒目处张贴乘客守则", "调整首末班车行车时间或者因故延误，及时通过多种信息发布方式告知乘客"]⟩
theorem rule_7cf88e5d32b3_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_7cf88e5d32b3_29.items[k]? = some s) (a : eligible e s) :
    review check_7cf88e5d32b3_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7cf88e5d32b3_29 e k s h a
example : tests check_7cf88e5d32b3_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第三十四条（节选）　道路与管线施工，除遵守本条例第三十三条的规定外，还应当遵守下列防尘规定：（一）施工机械在挖土、装土、堆土、路面切割、破碎等作业时，应当采取洒水等措施；（二）对已回填后的沟槽，应当采取洒水、覆盖等措施；（三）使用风钻挖掘地面或者清扫施工现场时，应当向地面洒水。
清单义务适用
-/
def check_98dd6e7f29af_34 : Rule := ⟨.duty, "道路与管线施工，除遵守本条例第三十三条的规定外，还应当遵守下列防尘规定：", ["施工机械在挖土、装土、堆土、路面切割、破碎等作业时，应当采取洒水等措施", "对已回填后的沟槽，应当采取洒水、覆盖等措施", "使用风钻挖掘地面或者清扫施工现场时，应当向地面洒水"]⟩
theorem rule_98dd6e7f29af_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_98dd6e7f29af_34.items[k]? = some s) (a : eligible e s) :
    review check_98dd6e7f29af_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_98dd6e7f29af_34 e k s h a
example : tests check_98dd6e7f29af_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第二十六条（节选）　市和区、县（市）人民政府应当履行下列安全生产监督管理职责：（一）建立安全生产控制指标，实行目标管理；（二）定期研究部署、统筹协调安全生产工作中的重大事项；（三）建立健全安全生产考核体系，考核所属部门、派出机关、派出机构和下级人民政府安全生产工作，并根据考核情况实施奖惩；（四）组织调查处理生产安全事故；（五）法律、法规规定的其他职责。
清单义务适用
-/
def check_0d54bd2d8dd6_26 : Rule := ⟨.duty, "市和区、县（市）人民政府应当履行下列安全生产监督管理职责：", ["建立安全生产控制指标，实行目标管理", "定期研究部署、统筹协调安全生产工作中的重大事项", "建立健全安全生产考核体系，考核所属部门、派出机关、派出机构和下级人民政府安全生产工作，并根据考核情况实施奖惩", "组织调查处理生产安全事故", "法律、法规规定的其他职责"]⟩
theorem rule_0d54bd2d8dd6_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_0d54bd2d8dd6_26.items[k]? = some s) (a : eligible e s) :
    review check_0d54bd2d8dd6_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0d54bd2d8dd6_26 e k s h a
example : tests check_0d54bd2d8dd6_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第八条（节选）　社区居民委员会、村民委员会应当做好下列工作：（一）登记老年人基本信息，调查老年人服务需求，建立老年人基本信息档案；（二）配合社会力量运营、维护居家养老服务设施，保障其正常运行；（三）协助政府对居家养老服务设施的运营方进行监督和评议，收集社区居民、村民对居家养老服务的意见、建议；（四）组织开展互助养老等活动；（五）定期走访探视高龄、独居、空巢、残疾等老年人；（六）支持基层老年人协会等社区社会组织，开展适合老年人的文化教育、体育健身等活动；（七）开展其他居家养老服务工作。
清单义务适用
-/
def check_cc39fc899056_8 : Rule := ⟨.duty, "社区居民委员会、村民委员会应当做好下列工作：", ["登记老年人基本信息，调查老年人服务需求，建立老年人基本信息档案", "配合社会力量运营、维护居家养老服务设施，保障其正常运行", "协助政府对居家养老服务设施的运营方进行监督和评议，收集社区居民、村民对居家养老服务的意见、建议", "组织开展互助养老等活动", "定期走访探视高龄、独居、空巢、残疾等老年人", "支持基层老年人协会等社区社会组织，开展适合老年人的文化教育、体育健身等活动", "开展其他居家养老服务工作"]⟩
theorem rule_cc39fc899056_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_cc39fc899056_8.items[k]? = some s) (a : eligible e s) :
    review check_cc39fc899056_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cc39fc899056_8 e k s h a
example : tests check_cc39fc899056_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第十七条（节选）　市和区、县（市）人民政府应当向具有本市户籍并居住在本市的居家老年人提供下列居家养老服务：（一）为特困人员中的老年人和城乡低保、低保边缘户家庭中的老年人参加居民基本医疗保险提供个人缴费补贴；（二）为特困人员中的老年人，城乡低保、低保边缘户和计划生育特殊家庭中的老年人购买意外伤害保险；（三）为城乡低保、低保边缘户和计划生育特殊家庭中的失能失智老年人，每人每月提供三十至四十五小时的免费居家养老服务；（四）为六十五周岁以上老年人提供每年一次的免费常规体检；（五）为八十周岁以上老年人和计划生育特殊家庭中七十周岁以上老年人，每人每月提供三小时的免费居家养老服务；（六）国家和省规定的其他居家养老服务。
清单义务适用
-/
def check_cc39fc899056_17 : Rule := ⟨.duty, "市和区、县（市）人民政府应当向具有本市户籍并居住在本市的居家老年人提供下列居家养老服务：", ["为特困人员中的老年人和城乡低保、低保边缘户家庭中的老年人参加居民基本医疗保险提供个人缴费补贴", "为特困人员中的老年人，城乡低保、低保边缘户和计划生育特殊家庭中的老年人购买意外伤害保险", "为城乡低保、低保边缘户和计划生育特殊家庭中的失能失智老年人，每人每月提供三十至四十五小时的免费居家养老服务", "为六十五周岁以上老年人提供每年一次的免费常规体检", "为八十周岁以上老年人和计划生育特殊家庭中七十周岁以上老年人，每人每月提供三小时的免费居家养老服务", "国家和省规定的其他居家养老服务"]⟩
theorem rule_cc39fc899056_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_cc39fc899056_17.items[k]? = some s) (a : eligible e s) :
    review check_cc39fc899056_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cc39fc899056_17 e k s h a
example : tests check_cc39fc899056_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第十四条（节选）　任何单位和个人不得从事下列危害工业热力设施安全的活动：（一）擅自开启、关闭阀门和排放工业热力；（二）擅自并网；（三）依托工业热力设施或者其附属设施搭建建（构）筑物或者进行牵拉、吊装等作业；（四）向工业热力管道地沟或者检查井内排放液体、倾倒垃圾和杂物；（五）其他损害工业热力设施或者影响其使用功能的行为。
清单禁止适用
-/
def check_e37fe7aefd50_14 : Rule := ⟨.prohibition, "任何单位和个人不得从事下列危害工业热力设施安全的活动：", ["擅自开启、关闭阀门和排放工业热力", "擅自并网", "依托工业热力设施或者其附属设施搭建建（构）筑物或者进行牵拉、吊装等作业", "向工业热力管道地沟或者检查井内排放液体、倾倒垃圾和杂物", "其他损害工业热力设施或者影响其使用功能的行为"]⟩
theorem rule_e37fe7aefd50_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_e37fe7aefd50_14.items[k]? = some s) (a : eligible e s) :
    review check_e37fe7aefd50_14 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_e37fe7aefd50_14 e k s h a
example : tests check_e37fe7aefd50_14 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第五条（节选）　工会劳动法律监督员应当具备以下条件：（一）熟悉劳动法律、法规，具备一定的政策水平和工作能力；（二）热心维护职工群众的合法权益；（三）奉公守法，清正廉洁。
清单义务适用
-/
def check_fe5935cf430c_5 : Rule := ⟨.duty, "工会劳动法律监督员应当具备以下条件：", ["熟悉劳动法律、法规，具备一定的政策水平和工作能力", "热心维护职工群众的合法权益", "奉公守法，清正廉洁"]⟩
theorem rule_fe5935cf430c_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_fe5935cf430c_5.items[k]? = some s) (a : eligible e s) :
    review check_fe5935cf430c_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fe5935cf430c_5 e k s h a
example : tests check_fe5935cf430c_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第九条（节选）　专职督学应当具备下列基本条件：（一）拥护党的路线、方针和政策，热爱教育事业；（二）熟悉有关教育的法律、法规，具有较高的政策水平和教育管理水平；（三）具有大学本科以上学历或者同等学力，有10年以上从事教育工作的经历；（四）坚持原则、秉公办事、勤政廉洁；（五）法律、法规规定的其他条件。
清单义务适用
-/
def check_93e1e9685eff_9 : Rule := ⟨.duty, "专职督学应当具备下列基本条件：", ["拥护党的路线、方针和政策，热爱教育事业", "熟悉有关教育的法律、法规，具有较高的政策水平和教育管理水平", "具有大学本科以上学历或者同等学力，有10年以上从事教育工作的经历", "坚持原则、秉公办事、勤政廉洁", "法律、法规规定的其他条件"]⟩
theorem rule_93e1e9685eff_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_93e1e9685eff_9.items[k]? = some s) (a : eligible e s) :
    review check_93e1e9685eff_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_93e1e9685eff_9 e k s h a
example : tests check_93e1e9685eff_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第二十五条（节选）　业主委员会应当向业主公布下列情况和资料：（一）管理规约、业主大会议事规则；（二）业主大会和业主委员会的决定；（三）物业服务合同；（四）住宅专项维修资金的筹集、使用情况；（五）物业共有部分的使用和收益情况；（六）占用业主共有的道路或者其他场地用于停车车位的处分情况；（七）业主大会和业主委员会工作经费的收支情况；（八）其他应当向业主公开的情况和资料。
清单义务适用
-/
def check_81d0ef21968e_25 : Rule := ⟨.duty, "业主委员会应当向业主公布下列情况和资料：", ["管理规约、业主大会议事规则", "业主大会和业主委员会的决定", "物业服务合同", "住宅专项维修资金的筹集、使用情况", "物业共有部分的使用和收益情况", "占用业主共有的道路或者其他场地用于停车车位的处分情况", "业主大会和业主委员会工作经费的收支情况", "其他应当向业主公开的情况和资料"]⟩
theorem rule_81d0ef21968e_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_81d0ef21968e_25.items[k]? = some s) (a : eligible e s) :
    review check_81d0ef21968e_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_81d0ef21968e_25 e k s h a
example : tests check_81d0ef21968e_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第二十二条（节选）　展览会、展销会、博览会、交易会、展示会等展会活动的主办方应当依法做好知识产权保护工作，并履行下列义务：（一）对参展项目进行知识产权状况审查；（二）公开知识产权投诉受理、处置的程序和规则；（三）公开涉嫌侵犯知识产权参展产品的处理措施和申诉规则；（四）配合行政机关、司法机关开展知识产权保护调查、处理；（五）法律、法规规定的其他义务。
清单义务适用
-/
def check_e39de1ad2ede_22 : Rule := ⟨.duty, "展览会、展销会、博览会、交易会、展示会等展会活动的主办方应当依法做好知识产权保护工作，并履行下列义务：", ["对参展项目进行知识产权状况审查", "公开知识产权投诉受理、处置的程序和规则", "公开涉嫌侵犯知识产权参展产品的处理措施和申诉规则", "配合行政机关、司法机关开展知识产权保护调查、处理", "法律、法规规定的其他义务"]⟩
theorem rule_e39de1ad2ede_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_e39de1ad2ede_22.items[k]? = some s) (a : eligible e s) :
    review check_e39de1ad2ede_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e39de1ad2ede_22 e k s h a
example : tests check_e39de1ad2ede_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第十四条（节选）　产生职业病危害的用人单位的工作场所应当符合下列职业卫生基本要求：（一）职业病危害因素的强度或者浓度符合国家职业卫生标准和行业标准；（二）生产过程和生产设备的布局符合防尘、防毒、防暑、防寒、防噪声与振动、防电离辐射、防非电离辐射等与职业病危害防护相适应的条件和要求，符合有害与无害作业分开的原则；（三）工作场所与生活场所分开，工作场所不得住人；（四）有与职业病危害防护相适应的有效设施；（五）有配套的更衣间、洗浴间、孕妇休息间等卫生设施；（六）设备、工具、用具等设施符合保护劳动者生理、心理健康的要求；（七）法律、法规、规章和国家职业卫生标准的其他规定。
清单义务适用
-/
def check_2510e7210ace_14 : Rule := ⟨.duty, "产生职业病危害的用人单位的工作场所应当符合下列职业卫生基本要求：", ["职业病危害因素的强度或者浓度符合国家职业卫生标准和行业标准", "生产过程和生产设备的布局符合防尘、防毒、防暑、防寒、防噪声与振动、防电离辐射、防非电离辐射等与职业病危害防护相适应的条件和要求，符合有害与无害作业分开的原则", "工作场所与生活场所分开，工作场所不得住人", "有与职业病危害防护相适应的有效设施", "有配套的更衣间、洗浴间、孕妇休息间等卫生设施", "设备、工具、用具等设施符合保护劳动者生理、心理健康的要求", "法律、法规、规章和国家职业卫生标准的其他规定"]⟩
theorem rule_2510e7210ace_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_2510e7210ace_14.items[k]? = some s) (a : eligible e s) :
    review check_2510e7210ace_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2510e7210ace_14 e k s h a
example : tests check_2510e7210ace_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第十七条（节选）　向市或者区、县（市）气象主管机构申请防雷装置竣工验收，应当提交下列资料：（一）《防雷装置竣工验收申请书》；（二）《防雷装置设计核准意见书》；（三）防雷工程竣工图。
清单义务适用
-/
def check_1a042d6476bf_17 : Rule := ⟨.duty, "向市或者区、县（市）气象主管机构申请防雷装置竣工验收，应当提交下列资料：", ["《防雷装置竣工验收申请书》", "《防雷装置设计核准意见书》", "防雷工程竣工图"]⟩
theorem rule_1a042d6476bf_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_1a042d6476bf_17.items[k]? = some s) (a : eligible e s) :
    review check_1a042d6476bf_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1a042d6476bf_17 e k s h a
example : tests check_1a042d6476bf_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第十六条（节选）　集体协商双方在正式协商前应当进行下列准备工作：（一）确定协商的时间、地点、记录人员；（二）拟定本次协商事项的具体内容；（三）收集与本次协商事项有关的情况和资料；（四）听取各有关方面对本次协商的意见和建议；（五）了解与协商事项有关的法律、法规和其他规定；（六）其他需要准备的工作。
清单义务适用
-/
def check_eb56fef7b0da_16 : Rule := ⟨.duty, "集体协商双方在正式协商前应当进行下列准备工作：", ["确定协商的时间、地点、记录人员", "拟定本次协商事项的具体内容", "收集与本次协商事项有关的情况和资料", "听取各有关方面对本次协商的意见和建议", "了解与协商事项有关的法律、法规和其他规定", "其他需要准备的工作"]⟩
theorem rule_eb56fef7b0da_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_eb56fef7b0da_16.items[k]? = some s) (a : eligible e s) :
    review check_eb56fef7b0da_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_eb56fef7b0da_16 e k s h a
example : tests check_eb56fef7b0da_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
