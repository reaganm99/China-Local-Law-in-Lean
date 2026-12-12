import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第二十条（节选）　农贸市场开办者应当履行下列服务管理责任：（一）与场内经营者签订书面入场经营合同，对经营内容、食品安全、计量管理、公共卫生、公共安全、场内秩序等经营管理事项作出约定，明确双方权利义务；（二）建立场内经营者档案，核验和复印保存场内经营者营业执照、许可证件等基本资料；（三）在显著位置设置公示栏，公布农贸市场开办者、场内经营者基本信息、服务项目、收费标准、市场管理制度、农产品安全信息、固定商位设置情况、管理人员名单、投诉举报电话等信息；（四）按照商位划定的要求设置交易区，对场内经营者占道经营、扩摊经营或者流动经营的行为予以劝阻；（五）配备合格的复检计量器具；（六）引导场内经营者和消费者按照规定停放车辆；（七）加强对市场设施设备的维护维修，保障农贸市场运转正常、标识清晰、秩序井然。
清单义务适用
-/
def check_738bdd90df0a_20 : Rule := ⟨.duty, "农贸市场开办者应当履行下列服务管理责任：", ["与场内经营者签订书面入场经营合同，对经营内容、食品安全、计量管理、公共卫生、公共安全、场内秩序等经营管理事项作出约定，明确双方权利义务", "建立场内经营者档案，核验和复印保存场内经营者营业执照、许可证件等基本资料", "在显著位置设置公示栏，公布农贸市场开办者、场内经营者基本信息、服务项目、收费标准、市场管理制度、农产品安全信息、固定商位设置情况、管理人员名单、投诉举报电话等信息", "按照商位划定的要求设置交易区，对场内经营者占道经营、扩摊经营或者流动经营的行为予以劝阻", "配备合格的复检计量器具", "引导场内经营者和消费者按照规定停放车辆", "加强对市场设施设备的维护维修，保障农贸市场运转正常、标识清晰、秩序井然"]⟩
theorem rule_738bdd90df0a_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_738bdd90df0a_20.items[k]? = some s) (a : eligible e s) :
    review check_738bdd90df0a_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_738bdd90df0a_20 e k s h a
example : tests check_738bdd90df0a_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第二十一条（节选）　历史建筑保护规划应当包括以下内容：（一）历史建筑的风貌特色及其相关环境要素；（二）历史建筑的保护范围，包括建筑本身和必要的风貌协调区；（三）历史建筑的保护措施和利用要求。
清单义务适用
-/
def check_1b54e1fab548_21 : Rule := ⟨.duty, "历史建筑保护规划应当包括以下内容：", ["历史建筑的风貌特色及其相关环境要素", "历史建筑的保护范围，包括建筑本身和必要的风貌协调区", "历史建筑的保护措施和利用要求"]⟩
theorem rule_1b54e1fab548_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_1b54e1fab548_21.items[k]? = some s) (a : eligible e s) :
    review check_1b54e1fab548_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1b54e1fab548_21 e k s h a
example : tests check_1b54e1fab548_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第二十六条（节选）　地下管线工程施工单位应当做好以下工作：（一）核实既有地下管线现状资料，按照施工方案和地下管线保护协议施工；（二）发现未查明的地下管线，立即停止施工，采取相应保护措施，并报告建设单位；（三）损坏既有地下管线的，立即停止施工，采取应急保护措施，并报告建设、管线单位；（四）配合做好地下管线测量工作；（五）法律、法规规定的其他工作。
清单义务适用
-/
def check_34d68d0bc6cb_26 : Rule := ⟨.duty, "地下管线工程施工单位应当做好以下工作：", ["核实既有地下管线现状资料，按照施工方案和地下管线保护协议施工", "发现未查明的地下管线，立即停止施工，采取相应保护措施，并报告建设单位", "损坏既有地下管线的，立即停止施工，采取应急保护措施，并报告建设、管线单位", "配合做好地下管线测量工作", "法律、法规规定的其他工作"]⟩
theorem rule_34d68d0bc6cb_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_34d68d0bc6cb_26.items[k]? = some s) (a : eligible e s) :
    review check_34d68d0bc6cb_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_34d68d0bc6cb_26 e k s h a
example : tests check_34d68d0bc6cb_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第九条（节选）　区人民政府应当履行下列城市管理职责：（一）统筹协调区人民政府各部门、街道办事处和镇人民政府落实城市管理责任，组织实施长效化、规范化、精细化管理；（二）组织开展辖区城市管理综合整治活动；（三）负责辖区城市管理监督考核工作。
清单义务适用
-/
def check_9618c25b6bd6_9 : Rule := ⟨.duty, "区人民政府应当履行下列城市管理职责：", ["统筹协调区人民政府各部门、街道办事处和镇人民政府落实城市管理责任，组织实施长效化、规范化、精细化管理", "组织开展辖区城市管理综合整治活动", "负责辖区城市管理监督考核工作"]⟩
theorem rule_9618c25b6bd6_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_9618c25b6bd6_9.items[k]? = some s) (a : eligible e s) :
    review check_9618c25b6bd6_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9618c25b6bd6_9 e k s h a
example : tests check_9618c25b6bd6_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第十条（节选）　街道办事处、镇人民政府应当履行下列城市管理职责：（一）负责落实辖区内城市管理具体工作，协调处理城市管理中的有关问题；（二）组织开展辖区城市管理日常整治活动；（三）指导居（村）民委员会开展城市管理相关工作；（四）组织辖区单位参与城市管理活动。
清单义务适用
-/
def check_9618c25b6bd6_10 : Rule := ⟨.duty, "街道办事处、镇人民政府应当履行下列城市管理职责：", ["负责落实辖区内城市管理具体工作，协调处理城市管理中的有关问题", "组织开展辖区城市管理日常整治活动", "指导居（村）民委员会开展城市管理相关工作", "组织辖区单位参与城市管理活动"]⟩
theorem rule_9618c25b6bd6_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_9618c25b6bd6_10.items[k]? = some s) (a : eligible e s) :
    review check_9618c25b6bd6_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9618c25b6bd6_10 e k s h a
example : tests check_9618c25b6bd6_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第四条（节选）　工业园区管理机构应当做好工业园区环境保护管理工作，具体承担以下职责：（一）编制工业园区环境保护长远规划和年度计划；（二）组织对工业园区规划进行环境影响评价和跟踪评价；（三）规划、建设和管理工业园区环境保护基础设施；（四）明确机构和人员负责环境保护管理工作；（五）督促企业执行环境保护法律、法规及其他有关规定；（六）配合生态环境主管部门对企业环境保护实行监督管理。
清单义务适用
-/
def check_6c695ef1562d_4 : Rule := ⟨.duty, "工业园区管理机构应当做好工业园区环境保护管理工作，具体承担以下职责：", ["编制工业园区环境保护长远规划和年度计划", "组织对工业园区规划进行环境影响评价和跟踪评价", "规划、建设和管理工业园区环境保护基础设施", "明确机构和人员负责环境保护管理工作", "督促企业执行环境保护法律、法规及其他有关规定", "配合生态环境主管部门对企业环境保护实行监督管理"]⟩
theorem rule_6c695ef1562d_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_6c695ef1562d_4.items[k]? = some s) (a : eligible e s) :
    review check_6c695ef1562d_4 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6c695ef1562d_4 e k s h a
example : tests check_6c695ef1562d_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第十条（节选）　房屋使用安全责任人应当承担下列房屋使用安全责任：（一）按照规划设计用途使用房屋；（二）检查、维修、养护房屋及其附属设施，及时排除房屋安全隐患并保留相关资料；（三）按照规定进行房屋装修；（四）按照规定灭治白蚁；（五）按照规定进行房屋安全鉴定；（六）对危险房屋及时治理、解除危险；（七）法律、法规规定的其他安全责任。
清单义务适用
-/
def check_b95c3b1f5bf4_10 : Rule := ⟨.duty, "房屋使用安全责任人应当承担下列房屋使用安全责任：", ["按照规划设计用途使用房屋", "检查、维修、养护房屋及其附属设施，及时排除房屋安全隐患并保留相关资料", "按照规定进行房屋装修", "按照规定灭治白蚁", "按照规定进行房屋安全鉴定", "对危险房屋及时治理、解除危险", "法律、法规规定的其他安全责任"]⟩
theorem rule_b95c3b1f5bf4_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_b95c3b1f5bf4_10.items[k]? = some s) (a : eligible e s) :
    review check_b95c3b1f5bf4_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b95c3b1f5bf4_10 e k s h a
example : tests check_b95c3b1f5bf4_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第十四条（节选）　本条例规定应当使用散装水泥、预拌混凝土和预拌砂浆的工程建设项目，应当遵守以下规定：（一）建设单位在编制概算、预算和上报计划时，应当按照使用散装水泥、预拌混凝土和预拌砂浆的要求编制；（二）设计单位应当按照使用散装水泥、预拌混凝土和预拌砂浆的要求设计；（三）招标人或者招标代理机构应当将使用散装水泥、预拌混凝土和预拌砂浆的要求列入招标文件；（四）施工单位应当按照施工图设计文件中使用散装水泥、预拌混凝土和预拌砂浆的要求施工；（五）监理单位应当对工程使用散装水泥、预拌混凝土和预拌砂浆的情况进行监理。
清单义务适用
-/
def check_1f655f44a267_14 : Rule := ⟨.duty, "本条例规定应当使用散装水泥、预拌混凝土和预拌砂浆的工程建设项目，应当遵守以下规定：", ["建设单位在编制概算、预算和上报计划时，应当按照使用散装水泥、预拌混凝土和预拌砂浆的要求编制", "设计单位应当按照使用散装水泥、预拌混凝土和预拌砂浆的要求设计", "招标人或者招标代理机构应当将使用散装水泥、预拌混凝土和预拌砂浆的要求列入招标文件", "施工单位应当按照施工图设计文件中使用散装水泥、预拌混凝土和预拌砂浆的要求施工", "监理单位应当对工程使用散装水泥、预拌混凝土和预拌砂浆的情况进行监理"]⟩
theorem rule_1f655f44a267_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_1f655f44a267_14.items[k]? = some s) (a : eligible e s) :
    review check_1f655f44a267_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1f655f44a267_14 e k s h a
example : tests check_1f655f44a267_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第二十条（节选）　并不得有以下行为：（一）向无压力容器使用证或者与使用证登记信息不一致的汽车储气瓶加气；（二）向汽车储气瓶以外的其他气瓶或者装置加气；（三）在有燃气泄漏、燃气压力异常或者附近发生火灾、雷击天气等不安全情况下进行加气或者卸气作业；（四）储气瓶拖车或者槽车在划定的区域内外停放，站内拖车或者槽车储气瓶（罐）总容量超过核定的容量。
清单禁止适用
-/
def check_dfc427545f59_20 : Rule := ⟨.prohibition, "并不得有以下行为：", ["向无压力容器使用证或者与使用证登记信息不一致的汽车储气瓶加气", "向汽车储气瓶以外的其他气瓶或者装置加气", "在有燃气泄漏、燃气压力异常或者附近发生火灾、雷击天气等不安全情况下进行加气或者卸气作业", "储气瓶拖车或者槽车在划定的区域内外停放，站内拖车或者槽车储气瓶（罐）总容量超过核定的容量"]⟩
theorem rule_dfc427545f59_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_dfc427545f59_20.items[k]? = some s) (a : eligible e s) :
    review check_dfc427545f59_20 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_dfc427545f59_20 e k s h a
example : tests check_dfc427545f59_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第十六条（节选）　电梯使用管理人应当履行下列安全管理职责：（一）依法配备电梯安全管理人员，制定电梯安全运行管理制度和岗位安全责任制度，建立一梯一档安全技术档案并长期保存，安全技术档案可以采用电子化方式；（二）保障电梯紧急报警装置能够与安全管理值班人员实现有效联系，并持续保障救援通道畅通；（三）在电梯的显著位置张贴特种设备使用标志以及安全使用须知、电梯使用管理人联系人和联系方式、96369应急救援标识牌等安全注意事项和警示标志；（四）负责电梯运行监测装置的运行和维护，确保传输数据的真实、完整，不得破坏、拆卸、中断使用电梯运行监测装置或者擅自修改运行数据；（五）监督电梯维护保养过程，确认维护保养结果，并及时整改发现的问题隐患；（六）电梯发生故障的，及时组织修理；（七）法律、法规和国家安全技术规范规定的其他职责。
清单义务适用
-/
def check_0b990ed5de5e_16 : Rule := ⟨.duty, "电梯使用管理人应当履行下列安全管理职责：", ["依法配备电梯安全管理人员，制定电梯安全运行管理制度和岗位安全责任制度，建立一梯一档安全技术档案并长期保存，安全技术档案可以采用电子化方式", "保障电梯紧急报警装置能够与安全管理值班人员实现有效联系，并持续保障救援通道畅通", "在电梯的显著位置张贴特种设备使用标志以及安全使用须知、电梯使用管理人联系人和联系方式、96369应急救援标识牌等安全注意事项和警示标志", "负责电梯运行监测装置的运行和维护，确保传输数据的真实、完整，不得破坏、拆卸、中断使用电梯运行监测装置或者擅自修改运行数据", "监督电梯维护保养过程，确认维护保养结果，并及时整改发现的问题隐患", "电梯发生故障的，及时组织修理", "法律、法规和国家安全技术规范规定的其他职责"]⟩
theorem rule_0b990ed5de5e_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_0b990ed5de5e_16.items[k]? = some s) (a : eligible e s) :
    review check_0b990ed5de5e_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0b990ed5de5e_16 e k s h a
example : tests check_0b990ed5de5e_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
