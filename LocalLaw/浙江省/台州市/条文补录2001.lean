import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第十七条（节选）　单位饲养犬只应当符合以下条件：（一）能够独立承担民事责任；（二）配备犬笼、犬舍、围墙等封闭防护设施；（三）树立明显的养犬标识；（四）安排专人饲养和管理犬只；（五）单位所在地不在办公楼或者居民小区内。
清单义务适用
-/
def check_de02767fde9a_17 : Rule := ⟨.duty, "单位饲养犬只应当符合以下条件：", ["能够独立承担民事责任", "配备犬笼、犬舍、围墙等封闭防护设施", "树立明显的养犬标识", "安排专人饲养和管理犬只", "单位所在地不在办公楼或者居民小区内"]⟩
theorem rule_de02767fde9a_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_de02767fde9a_17.items[k]? = some s) (a : eligible e s) :
    review check_de02767fde9a_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_de02767fde9a_17 e k s h a
example : tests check_de02767fde9a_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第四十九条（节选）　地方性法规草案的说明应当包括以下内容：（一）制定或者修改法规的必要性、可行性和有关依据；（二）法规草案的适用范围和主要内容；（三）起草过程中对重大分歧意见的协调处理情况；（四）其他应当说明的事项。
清单义务适用
-/
def check_53d701852949_49 : Rule := ⟨.duty, "地方性法规草案的说明应当包括以下内容：", ["制定或者修改法规的必要性、可行性和有关依据", "法规草案的适用范围和主要内容", "起草过程中对重大分歧意见的协调处理情况", "其他应当说明的事项"]⟩
theorem rule_53d701852949_49 (e : Evidence) (k : Nat) (s : String)
    (h : check_53d701852949_49.items[k]? = some s) (a : eligible e s) :
    review check_53d701852949_49 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_53d701852949_49 e k s h a
example : tests check_53d701852949_49 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第三十三条（节选）　禁止下列危及或者可能危及城市轨道交通设施设备安全的行为：（一）损坏隧道、轨道、路基、高架（桥梁）、车站、通风亭（井）、冷却塔、变电站、管线、护栏护网、护坡、排水沟等设施；（二）损坏车辆、机电、电缆、自动售（检）票等设备，干扰通信信号、视频监控设备等系统；（三）擅自在高架桥梁及附属结构上钻孔打眼、搭设电线或者其他承力绳索、设置附着物，在高架桥下擅自泊车、堆土、堆放其他物品、擦碰桥墩等；（四）损坏、移动、遮盖安全标志、监测设备以及安全防护设施；（五）其他危及或者可能危及城市轨道交通设施设备安全的行为。
清单禁止适用
-/
def check_b709531ec42e_33 : Rule := ⟨.prohibition, "禁止下列危及或者可能危及城市轨道交通设施设备安全的行为：", ["损坏隧道、轨道、路基、高架（桥梁）、车站、通风亭（井）、冷却塔、变电站、管线、护栏护网、护坡、排水沟等设施", "损坏车辆、机电、电缆、自动售（检）票等设备，干扰通信信号、视频监控设备等系统", "擅自在高架桥梁及附属结构上钻孔打眼、搭设电线或者其他承力绳索、设置附着物，在高架桥下擅自泊车、堆土、堆放其他物品、擦碰桥墩等", "损坏、移动、遮盖安全标志、监测设备以及安全防护设施", "其他危及或者可能危及城市轨道交通设施设备安全的行为"]⟩
theorem rule_b709531ec42e_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_b709531ec42e_33.items[k]? = some s) (a : eligible e s) :
    review check_b709531ec42e_33 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_b709531ec42e_33 e k s h a
example : tests check_b709531ec42e_33 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第八条（节选）　村（居）民委员会应当做好下列工作：（一）登记老年人基本信息、服务需求，收集处理居家养老服务的意见建议；（二）向村（居）民提供居家养老服务信息；（三）定期探访高龄、独居、特殊困难等居家老年人，帮助解决问题并做好探访记录；（四）组织开展适合居家老年人的互助养老、文体娱乐、志愿服务等活动；（五）引导、教育村（居）民依法履行赡养、扶养义务，协助调处养老纠纷；（六）其他居家养老服务相关工作。
清单义务适用
-/
def check_173307afd12c_8 : Rule := ⟨.duty, "村（居）民委员会应当做好下列工作：", ["登记老年人基本信息、服务需求，收集处理居家养老服务的意见建议", "向村（居）民提供居家养老服务信息", "定期探访高龄、独居、特殊困难等居家老年人，帮助解决问题并做好探访记录", "组织开展适合居家老年人的互助养老、文体娱乐、志愿服务等活动", "引导、教育村（居）民依法履行赡养、扶养义务，协助调处养老纠纷", "其他居家养老服务相关工作"]⟩
theorem rule_173307afd12c_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_173307afd12c_8.items[k]? = some s) (a : eligible e s) :
    review check_173307afd12c_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_173307afd12c_8 e k s h a
example : tests check_173307afd12c_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第十一条（节选）　公民应当遵守下列社区文明行为规范：（一）邻里之间团结友爱，和睦相处，互帮互助，构建和谐人际关系；（二）合理使用社区公共空间部位、设施设备，不得在楼梯、公共走道等共用部位堆放杂物；（三）有序停放机动车辆，不得妨碍其他车辆、人员通行，不得占用、堵塞安全出口、消防车通道、消防登高场地；（四）爱护花草树木，不得占用、损坏公共绿地，不得在公共绿地上种植蔬菜；（五）装修房屋应当控制噪声、粉尘，合理安排施工时间，不妨碍社区环境和他人生活；（六）其他社区文明行为规范。
清单义务适用
-/
def check_25db63ff0069_11 : Rule := ⟨.duty, "公民应当遵守下列社区文明行为规范：", ["邻里之间团结友爱，和睦相处，互帮互助，构建和谐人际关系", "合理使用社区公共空间部位、设施设备，不得在楼梯、公共走道等共用部位堆放杂物", "有序停放机动车辆，不得妨碍其他车辆、人员通行，不得占用、堵塞安全出口、消防车通道、消防登高场地", "爱护花草树木，不得占用、损坏公共绿地，不得在公共绿地上种植蔬菜", "装修房屋应当控制噪声、粉尘，合理安排施工时间，不妨碍社区环境和他人生活", "其他社区文明行为规范"]⟩
theorem rule_25db63ff0069_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_25db63ff0069_11.items[k]? = some s) (a : eligible e s) :
    review check_25db63ff0069_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_25db63ff0069_11 e k s h a
example : tests check_25db63ff0069_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第二十一条（节选）　电梯维护保养单位应当对其维护保养的电梯的安全性能负责，并履行下列义务：（一）不得分包、转包电梯维护保养业务；（二）不得使用非本单位聘用的人员从事电梯维护保养作业；（三）不得设置技术障碍，影响电梯的正常使用；（四）至少每十五天进行一次维护保养，对使用年限超过十五年的电梯，增加维护保养频次和维护保养项目，并在每年的自行检查中进行功能性试验和制停距离检查；（五）对电梯维护保养质量和行为实施监控，并在电梯显著位置公布最近一次维护保养信息以及下次维护保养时间；（六）如实填写自行检查、故障处置、维护保养的相关记录、报告；（七）法律、法规和安全技术规范规定的其他义务。
清单义务适用
-/
def check_8fe19cdc3d45_21 : Rule := ⟨.duty, "电梯维护保养单位应当对其维护保养的电梯的安全性能负责，并履行下列义务：", ["不得分包、转包电梯维护保养业务", "不得使用非本单位聘用的人员从事电梯维护保养作业", "不得设置技术障碍，影响电梯的正常使用", "至少每十五天进行一次维护保养，对使用年限超过十五年的电梯，增加维护保养频次和维护保养项目，并在每年的自行检查中进行功能性试验和制停距离检查", "对电梯维护保养质量和行为实施监控，并在电梯显著位置公布最近一次维护保养信息以及下次维护保养时间", "如实填写自行检查、故障处置、维护保养的相关记录、报告", "法律、法规和安全技术规范规定的其他义务"]⟩
theorem rule_8fe19cdc3d45_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_8fe19cdc3d45_21.items[k]? = some s) (a : eligible e s) :
    review check_8fe19cdc3d45_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8fe19cdc3d45_21 e k s h a
example : tests check_8fe19cdc3d45_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
