import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第四十三条（节选）　用户不得实施下列盗用公共供水行为：（一）擅自在供水管道及附属设施上取水；（二）绕过水表取水；（三）故意损坏或者擅自更换、改装水表取水；（四）通过干扰水表正常运行致使其不计量或者少计量而取水；（五）对磁卡水表的磁卡进行非法充值而取水；（六）法律法规禁止的其他盗用行为。
清单禁止适用
-/
def check_e6bc8387b3b0_43 : Rule := ⟨.prohibition, "用户不得实施下列盗用公共供水行为：", ["擅自在供水管道及附属设施上取水", "绕过水表取水", "故意损坏或者擅自更换、改装水表取水", "通过干扰水表正常运行致使其不计量或者少计量而取水", "对磁卡水表的磁卡进行非法充值而取水", "法律法规禁止的其他盗用行为"]⟩
theorem rule_e6bc8387b3b0_43 (e : Evidence) (k : Nat) (s : String)
    (h : check_e6bc8387b3b0_43.items[k]? = some s) (a : eligible e s) :
    review check_e6bc8387b3b0_43 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_e6bc8387b3b0_43 e k s h a
example : tests check_e6bc8387b3b0_43 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第十九条（节选）　申请或者年检《供热许可证》应当具备以下基本条件：（一）具备法人资格；（二）具备热源及供热设施、设备的建设审批和委托管理手续；（三）具有相应从业资格的供热技术人员和安全管理人员；（四）没有擅自停热或者弃管等不良供热记录；（五）法律、法规规定的其他条件。
清单义务适用
-/
def check_196f303b1151_19 : Rule := ⟨.duty, "申请或者年检《供热许可证》应当具备以下基本条件：", ["具备法人资格", "具备热源及供热设施、设备的建设审批和委托管理手续", "具有相应从业资格的供热技术人员和安全管理人员", "没有擅自停热或者弃管等不良供热记录", "法律、法规规定的其他条件"]⟩
theorem rule_196f303b1151_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_196f303b1151_19.items[k]? = some s) (a : eligible e s) :
    review check_196f303b1151_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_196f303b1151_19 e k s h a
example : tests check_196f303b1151_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第八条（节选）　在城市道路及其两侧人行道、公共场地和设施用地范围内，禁止下列影响市容和环境卫生的行为：（一）堆放物料、搭建建（构）筑物和其他设施；（二）清洗机动车辆；（三）屠宰加工作业；（四）违法设摊兜售物品；（五）其他影响市容和环境卫生的行为。
清单禁止适用
-/
def check_1fa8fa7fea79_8 : Rule := ⟨.prohibition, "在城市道路及其两侧人行道、公共场地和设施用地范围内，禁止下列影响市容和环境卫生的行为：", ["堆放物料、搭建建（构）筑物和其他设施", "清洗机动车辆", "屠宰加工作业", "违法设摊兜售物品", "其他影响市容和环境卫生的行为"]⟩
theorem rule_1fa8fa7fea79_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_1fa8fa7fea79_8.items[k]? = some s) (a : eligible e s) :
    review check_1fa8fa7fea79_8 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_1fa8fa7fea79_8 e k s h a
example : tests check_1fa8fa7fea79_8 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第四十九条（节选）　禁止实施下列损坏城市照明设施的行为：（一）在城市照明设施上刻划、涂污；（二）在城市照明设施安全距离内，擅自植树、挖坑取土或者设置其他物体，或者倾倒含酸、碱、盐等腐蚀物或者具有腐蚀性的废渣、废液；（三）擅自在城市照明设施上张贴、悬挂、设置宣传品、广告；（四）擅自在城市照明设施上架设线缆、安置其它设施或者接用电源；（五）擅自拆除、迁移、改动城市照明设施；（六）其他可能影响城市照明设施正常运行的行为。
清单禁止适用
-/
def check_2d08586e9de8_49 : Rule := ⟨.prohibition, "禁止实施下列损坏城市照明设施的行为：", ["在城市照明设施上刻划、涂污", "在城市照明设施安全距离内，擅自植树、挖坑取土或者设置其他物体，或者倾倒含酸、碱、盐等腐蚀物或者具有腐蚀性的废渣、废液", "擅自在城市照明设施上张贴、悬挂、设置宣传品、广告", "擅自在城市照明设施上架设线缆、安置其它设施或者接用电源", "擅自拆除、迁移、改动城市照明设施", "其他可能影响城市照明设施正常运行的行为"]⟩
theorem rule_2d08586e9de8_49 (e : Evidence) (k : Nat) (s : String)
    (h : check_2d08586e9de8_49.items[k]? = some s) (a : eligible e s) :
    review check_2d08586e9de8_49 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_2d08586e9de8_49 e k s h a
example : tests check_2d08586e9de8_49 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第二十一条（节选）　机动车排放检验机构在检验过程中不得有以下弄虚作假的行为：（一）采取替车检验的；（二）减少或者稀释被测气体的；（三）改变被检车辆正常运行状态的；（四）篡改、伪造检验限值、被检车辆参数、大气环境参数、检验结果的；（五）未如实向市生态环境主管部门传输检验数据的；（六）故意造成远程监控设备失效的；（七）法律、法规规定的其他禁止性行为。
清单禁止适用
-/
def check_cb1297de6897_21 : Rule := ⟨.prohibition, "机动车排放检验机构在检验过程中不得有以下弄虚作假的行为：", ["采取替车检验的", "减少或者稀释被测气体的", "改变被检车辆正常运行状态的", "篡改、伪造检验限值、被检车辆参数、大气环境参数、检验结果的", "未如实向市生态环境主管部门传输检验数据的", "故意造成远程监控设备失效的", "法律、法规规定的其他禁止性行为"]⟩
theorem rule_cb1297de6897_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_cb1297de6897_21.items[k]? = some s) (a : eligible e s) :
    review check_cb1297de6897_21 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_cb1297de6897_21 e k s h a
example : tests check_cb1297de6897_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第十二条（节选）　气象灾害风险评估应当包括以下内容：（一）气象灾害历史和地域影响分布特点；（二）可能遭受的气象灾害种类、风险等级分析；（三）气象灾害风险管控对策和积极干预影响措施及其技术经济分析；（四）气象灾害风险评估的结论。
清单义务适用
-/
def check_dd3e8bf2a08b_12 : Rule := ⟨.duty, "气象灾害风险评估应当包括以下内容：", ["气象灾害历史和地域影响分布特点", "可能遭受的气象灾害种类、风险等级分析", "气象灾害风险管控对策和积极干预影响措施及其技术经济分析", "气象灾害风险评估的结论"]⟩
theorem rule_dd3e8bf2a08b_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_dd3e8bf2a08b_12.items[k]? = some s) (a : eligible e s) :
    review check_dd3e8bf2a08b_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dd3e8bf2a08b_12 e k s h a
example : tests check_dd3e8bf2a08b_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第十三条（节选）　气象灾害防御规划应当包括以下内容：（一）气象灾害防御的指导思想、原则、目标和任务；（二）气象灾害发生发展规律和现状、发展趋势预测和调查评估；（三）气象灾害风险易发区和易发时段；（四）防御重点工程建设和保障措施；（五）气象灾害防御系统和相关基础设施建设；（六）气象灾害防御工作机制、部门职责和防御措施；（七）法律、法规规定的其他内容。
清单义务适用
-/
def check_dd3e8bf2a08b_13 : Rule := ⟨.duty, "气象灾害防御规划应当包括以下内容：", ["气象灾害防御的指导思想、原则、目标和任务", "气象灾害发生发展规律和现状、发展趋势预测和调查评估", "气象灾害风险易发区和易发时段", "防御重点工程建设和保障措施", "气象灾害防御系统和相关基础设施建设", "气象灾害防御工作机制、部门职责和防御措施", "法律、法规规定的其他内容"]⟩
theorem rule_dd3e8bf2a08b_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_dd3e8bf2a08b_13.items[k]? = some s) (a : eligible e s) :
    review check_dd3e8bf2a08b_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dd3e8bf2a08b_13 e k s h a
example : tests check_dd3e8bf2a08b_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第十五条（节选）　筹备组应当做好下列筹备工作：（一）确定首次业主大会会议召开的时间、地点、形式和内容；（二）参照市住房和城乡建设行政主管部门制定的示范文本，拟订管理规约草案和业主大会议事规则草案；（三）确定业主人数和业主所有的物业专有部分建筑面积；（四）拟订业主委员会成员产生办法，确定候选人名单；（五）召开首次业主大会会议的其他准备工作。
清单义务适用
-/
def check_1688784fbd3c_15 : Rule := ⟨.duty, "筹备组应当做好下列筹备工作：", ["确定首次业主大会会议召开的时间、地点、形式和内容", "参照市住房和城乡建设行政主管部门制定的示范文本，拟订管理规约草案和业主大会议事规则草案", "确定业主人数和业主所有的物业专有部分建筑面积", "拟订业主委员会成员产生办法，确定候选人名单", "召开首次业主大会会议的其他准备工作"]⟩
theorem rule_1688784fbd3c_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_1688784fbd3c_15.items[k]? = some s) (a : eligible e s) :
    review check_1688784fbd3c_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1688784fbd3c_15 e k s h a
example : tests check_1688784fbd3c_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第四十条（节选）　物业服务人应当在前期物业服务管理期间履行以下职责：（一）参与工程的查验，对发现的工程质量问题和其他不利于物业使用和管理的问题，及时向建设单位或者相关专业管理部门提出整改建议，并协助专业管理部门督促落实；（二）就共用设施设备的安装位置、管线走向等事项向建设单位提出建议，并参与共用设施设备的安装、调试等工作；（三）建立物业共用部位、共用设施设备等工程信息资料，建立日常管理档案；（四）根据临时管理规约、前期物业服务合同的约定，向业主提供物业服务并引导业主遵守约定，维护物业公共利益和管理秩序。
清单义务适用
-/
def check_1688784fbd3c_40 : Rule := ⟨.duty, "物业服务人应当在前期物业服务管理期间履行以下职责：", ["参与工程的查验，对发现的工程质量问题和其他不利于物业使用和管理的问题，及时向建设单位或者相关专业管理部门提出整改建议，并协助专业管理部门督促落实", "就共用设施设备的安装位置、管线走向等事项向建设单位提出建议，并参与共用设施设备的安装、调试等工作", "建立物业共用部位、共用设施设备等工程信息资料，建立日常管理档案", "根据临时管理规约、前期物业服务合同的约定，向业主提供物业服务并引导业主遵守约定，维护物业公共利益和管理秩序"]⟩
theorem rule_1688784fbd3c_40 (e : Evidence) (k : Nat) (s : String)
    (h : check_1688784fbd3c_40.items[k]? = some s) (a : eligible e s) :
    review check_1688784fbd3c_40 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1688784fbd3c_40 e k s h a
example : tests check_1688784fbd3c_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第三十一条（节选）　轨道交通运营单位应当为乘客提供良好的乘车环境，履行下列义务：（一）建立公共卫生管理制度，落实卫生管理和污染防治措施，保持车站和车厢整洁、卫生，保证空气质量和卫生状况符合国家卫生标准；（二）合理设置自动售票设施和人工售票窗口，设置明确的标志引导乘客购票、乘车；（三）保持售票、检票、电梯、车辆、通风、照明等设施完好；（四）保持出入口、通道畅通，无障碍设施完好，引导标志齐全、准确、易识别；（五）在车站醒目位置公示公告轨道交通禁止、限制携带物品目录；（六）车站、车辆广告设置合法、规范、文明，不得影响服务标志的识别，不得影响轨道交通运营安全和服务设施的使用，广告设施、商业网点的设置作业或者维护作业应当在轨道交通非运营期间进行；（七）维护车站和列车内秩序，安排工作人员巡查，及时制止违法、违规行为，巡查频率不应低于每三小时一次；（八）宣传安全乘车知识，提供问询服务；（九）为老、弱、病、残、孕和携带婴幼儿的乘客提供便利服务，并在列车内设置专座；（十）工作人员应当按照规定统一着装、佩戴标志，礼貌待客、文明服务；（十一）法律、法规规定的其他义务。
清单义务适用
-/
def check_2472ad7ec116_31 : Rule := ⟨.duty, "轨道交通运营单位应当为乘客提供良好的乘车环境，履行下列义务：", ["建立公共卫生管理制度，落实卫生管理和污染防治措施，保持车站和车厢整洁、卫生，保证空气质量和卫生状况符合国家卫生标准", "合理设置自动售票设施和人工售票窗口，设置明确的标志引导乘客购票、乘车", "保持售票、检票、电梯、车辆、通风、照明等设施完好", "保持出入口、通道畅通，无障碍设施完好，引导标志齐全、准确、易识别", "在车站醒目位置公示公告轨道交通禁止、限制携带物品目录", "车站、车辆广告设置合法、规范、文明，不得影响服务标志的识别，不得影响轨道交通运营安全和服务设施的使用，广告设施、商业网点的设置作业或者维护作业应当在轨道交通非运营期间进行", "维护车站和列车内秩序，安排工作人员巡查，及时制止违法、违规行为，巡查频率不应低于每三小时一次", "宣传安全乘车知识，提供问询服务", "为老、弱、病、残、孕和携带婴幼儿的乘客提供便利服务，并在列车内设置专座", "工作人员应当按照规定统一着装、佩戴标志，礼貌待客、文明服务", "法律、法规规定的其他义务"]⟩
theorem rule_2472ad7ec116_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_2472ad7ec116_31.items[k]? = some s) (a : eligible e s) :
    review check_2472ad7ec116_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2472ad7ec116_31 e k s h a
example : tests check_2472ad7ec116_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第四十一条（节选）　在大景区从事经营活动应当遵循以下规定：（一）按照大景区规划的场所、地点和服务内容，从事经营活动；（二）在经营场所的醒目位置设置规范的公示牌，公示经营主体、服务项目监督电话；（三）严格按照规定等级或者合同约定标准向游客提供服务；（四）按照有关要求公示收费标准，实行明码标价，不得强买强卖、宰客欺客；（五）使用天然气、电、太阳能等清洁能源，废气、废水、固体废弃物等应当集中收集处理，达到国家有关排放标准，不得污染大气、水体和土壤。
清单义务适用
-/
def check_02bf2fd9aeaf_41 : Rule := ⟨.duty, "在大景区从事经营活动应当遵循以下规定：", ["按照大景区规划的场所、地点和服务内容，从事经营活动", "在经营场所的醒目位置设置规范的公示牌，公示经营主体、服务项目监督电话", "严格按照规定等级或者合同约定标准向游客提供服务", "按照有关要求公示收费标准，实行明码标价，不得强买强卖、宰客欺客", "使用天然气、电、太阳能等清洁能源，废气、废水、固体废弃物等应当集中收集处理，达到国家有关排放标准，不得污染大气、水体和土壤"]⟩
theorem rule_02bf2fd9aeaf_41 (e : Evidence) (k : Nat) (s : String)
    (h : check_02bf2fd9aeaf_41.items[k]? = some s) (a : eligible e s) :
    review check_02bf2fd9aeaf_41 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_02bf2fd9aeaf_41 e k s h a
example : tests check_02bf2fd9aeaf_41 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第十条（节选）　开发区管委会行使下列职权：（一）负责国家法律、法规及相关政策在开发区的贯彻实施，依法制定开发区发展的各项管理规定和鼓励招商引资、促进企业生产经营的政策和措施；（二）依据兰州市经济社会发展规划和城市总体规划，组织编制开发区发展规划、修建性详细规划及有关专项规划，经市人民政府批准后组织实施；（三）按照规定权限负责审批开发区的投资项目，管理开发区的进出口贸易和对外经济技术合作，依法办理开发区的涉外事务；（四）负责开发区的财政事务和国有资产的管理；（五）负责开发区的招商引资和高新技术、先进技术项目及企业认定的申报和审核；（六）组织开发区的土地开发和基础设施的规划、建设和管理；（七）负责开发区科技、劳动、安监、人事、环保、统计等工作；（八）指导协调工商、税务、质监等部门设在开发区内派出机构的工作；（九）法律、法规规定的和省、市人民政府授予的其他职权。
清单职权适用
-/
def check_b0d80e4bd7f5_10 : Rule := ⟨.power, "开发区管委会行使下列职权：", ["负责国家法律、法规及相关政策在开发区的贯彻实施，依法制定开发区发展的各项管理规定和鼓励招商引资、促进企业生产经营的政策和措施", "依据兰州市经济社会发展规划和城市总体规划，组织编制开发区发展规划、修建性详细规划及有关专项规划，经市人民政府批准后组织实施", "按照规定权限负责审批开发区的投资项目，管理开发区的进出口贸易和对外经济技术合作，依法办理开发区的涉外事务", "负责开发区的财政事务和国有资产的管理", "负责开发区的招商引资和高新技术、先进技术项目及企业认定的申报和审核", "组织开发区的土地开发和基础设施的规划、建设和管理", "负责开发区科技、劳动、安监、人事、环保、统计等工作", "指导协调工商、税务、质监等部门设在开发区内派出机构的工作", "法律、法规规定的和省、市人民政府授予的其他职权"]⟩
theorem rule_b0d80e4bd7f5_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_b0d80e4bd7f5_10.items[k]? = some s) (a : eligible e s) :
    review check_b0d80e4bd7f5_10 e (k+1) = resolve .power (e.acted s) :=
  applicable check_b0d80e4bd7f5_10 e k s h a
example : tests check_b0d80e4bd7f5_10 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
