import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第二十八条（节选）　符合本条例规定的条件要求安排再生育子女的，应当提供下列基本材料：（一）身份证明；（二）户籍证明；（三）婚姻状况证明；（四）已有子女状况的声明。
清单义务适用
-/
def check_638d23623fa4_28 : Rule := ⟨.duty, "符合本条例规定的条件要求安排再生育子女的，应当提供下列基本材料：", ["身份证明", "户籍证明", "婚姻状况证明", "已有子女状况的声明"]⟩
theorem rule_638d23623fa4_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_638d23623fa4_28.items[k]? = some s) (a : eligible e s) :
    review check_638d23623fa4_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_638d23623fa4_28 e k s h a
example : tests check_638d23623fa4_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文节选
第五条（节选）　区和乡镇人民代表大会主席团在本级人民代表大会会议期间行使下列职权：（一）主持人民代表大会会议；（二）领导人民代表大会各委员会的工作；（三）决定会议日程；（四）向会议提出议案和各项决议草案；（五）组织审议列入会议议程的议案和有关报告；（六）提出选举办法草案，主持选举；（七）依法提出和确定本级国家机关领导人员等候选人；（八）决定议案、罢免案、质询案的审议程序和处理意见；（九）决定代表提出议案的截止时间；（十）组织宪法宣誓仪式；（十一）发布公告；（十二）其他依法需由主席团讨论决定的事项。
清单职权适用
-/
def check_e21a86e8a194_5 : Rule := ⟨.power, "区和乡镇人民代表大会主席团在本级人民代表大会会议期间行使下列职权：", ["主持人民代表大会会议", "领导人民代表大会各委员会的工作", "决定会议日程", "向会议提出议案和各项决议草案", "组织审议列入会议议程的议案和有关报告", "提出选举办法草案，主持选举", "依法提出和确定本级国家机关领导人员等候选人", "决定议案、罢免案、质询案的审议程序和处理意见", "决定代表提出议案的截止时间", "组织宪法宣誓仪式", "发布公告", "其他依法需由主席团讨论决定的事项"]⟩
theorem rule_e21a86e8a194_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_e21a86e8a194_5.items[k]? = some s) (a : eligible e s) :
    review check_e21a86e8a194_5 e (k+1) = resolve .power (e.acted s) :=
  applicable check_e21a86e8a194_5 e k s h a
example : tests check_e21a86e8a194_5 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文节选
第六条（节选）　闭会期间的主席团会议行使下列职权：（一）安排代表听取和讨论本级人民政府的专项工作报告，评议本级人民政府的工作；（二）安排代表检查本级人民政府执行宪法、法律、法规以及上级人民代表大会及其常务委员会和本级人民代表大会决议、决定的情况；（三）安排代表对政府和有关部门的工作开展视察，并根据参加视察的代表的要求，安排约见有关国家机关负责人；（四）根据代表要求，联系安排本级或者上级人民代表大会代表持代表证就地视察；（五）安排代表围绕经济社会发展和人民群众普遍关注的重大问题开展专题调研活动；（六）向本级有关机关送交执法检查、视察和专题调研报告，并向代表反馈有关机关对报告中所提意见建议研究处理的情况；（七）听取和反映代表和人民群众对本级人民政府工作的建议、批评和意见；（八）向本级有关机关和组织交办代表提出的建议、批评和意见，对办理工作进行检查督促，受理和公开办理情况报告，并印发下一次人民代表大会会议；（九）安排代表向原选区选民报告履职情况；（十）听取代表资格审查委员会的代表资格审查报告，确认代表的资格或者确定代表的当选无效，并在每届人民代表大会第一次会议前公布代表名单；（十一）对本级预算、决算草案、预算执行情况和调整方案等进行初步审查；（十二）讨论决定召集人民代表大会会议的有关事项；（十三）其他依法需由主席团讨论决定的事项。
清单职权适用
-/
def check_e21a86e8a194_6 : Rule := ⟨.power, "闭会期间的主席团会议行使下列职权：", ["安排代表听取和讨论本级人民政府的专项工作报告，评议本级人民政府的工作", "安排代表检查本级人民政府执行宪法、法律、法规以及上级人民代表大会及其常务委员会和本级人民代表大会决议、决定的情况", "安排代表对政府和有关部门的工作开展视察，并根据参加视察的代表的要求，安排约见有关国家机关负责人", "根据代表要求，联系安排本级或者上级人民代表大会代表持代表证就地视察", "安排代表围绕经济社会发展和人民群众普遍关注的重大问题开展专题调研活动", "向本级有关机关送交执法检查、视察和专题调研报告，并向代表反馈有关机关对报告中所提意见建议研究处理的情况", "听取和反映代表和人民群众对本级人民政府工作的建议、批评和意见", "向本级有关机关和组织交办代表提出的建议、批评和意见，对办理工作进行检查督促，受理和公开办理情况报告，并印发下一次人民代表大会会议", "安排代表向原选区选民报告履职情况", "听取代表资格审查委员会的代表资格审查报告，确认代表的资格或者确定代表的当选无效，并在每届人民代表大会第一次会议前公布代表名单", "对本级预算、决算草案、预算执行情况和调整方案等进行初步审查", "讨论决定召集人民代表大会会议的有关事项", "其他依法需由主席团讨论决定的事项"]⟩
theorem rule_e21a86e8a194_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_e21a86e8a194_6.items[k]? = some s) (a : eligible e s) :
    review check_e21a86e8a194_6 e (k+1) = resolve .power (e.acted s) :=
  applicable check_e21a86e8a194_6 e k s h a
example : tests check_e21a86e8a194_6 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第十一条（节选）　建设单位在办理房屋交付使用许可手续时，应当向房管机构提交下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；（二）设施设备的安装、使用和维护保养等技术资料；（三）物业质量保修文件和物业使用说明文件；（四）物业管理所必需的其他资料。
清单义务适用
-/
def check_8951bc663b8b_11 : Rule := ⟨.duty, "建设单位在办理房屋交付使用许可手续时，应当向房管机构提交下列资料：", ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料", "设施设备的安装、使用和维护保养等技术资料", "物业质量保修文件和物业使用说明文件", "物业管理所必需的其他资料"]⟩
theorem rule_8951bc663b8b_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_8951bc663b8b_11.items[k]? = some s) (a : eligible e s) :
    review check_8951bc663b8b_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8951bc663b8b_11 e k s h a
example : tests check_8951bc663b8b_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第十七条（节选）　在安全保护范围内，禁止从事下列活动：（一）建造建筑物或者构筑物；（二）开挖沟渠或者挖坑取土；（三）打桩或者顶进作业；（四）其他损坏供水设施或者危害供水设施安全的活动。
清单禁止适用
-/
def check_40a5d7374c2c_17 : Rule := ⟨.prohibition, "在安全保护范围内，禁止从事下列活动：", ["建造建筑物或者构筑物", "开挖沟渠或者挖坑取土", "打桩或者顶进作业", "其他损坏供水设施或者危害供水设施安全的活动"]⟩
theorem rule_40a5d7374c2c_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_40a5d7374c2c_17.items[k]? = some s) (a : eligible e s) :
    review check_40a5d7374c2c_17 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_40a5d7374c2c_17 e k s h a
example : tests check_40a5d7374c2c_17 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第十条（节选）　市人民政府设立的上海图书馆为本市公共图书馆的中心馆，发挥全市地方文献收藏中心、联合编目中心、古籍保护中心和图书馆协调与协作中心等方面的作用，并承担以下工作：（一）拟定和组织实施本市公共图书馆相关业务标准和规范，提供业务指导和培训；（二）组织开展公共图书馆文献编目工作；（三）建设、维护和管理公共图书馆通借通还服务网络；（四）指导公共图书馆总分馆体系建设和运行；（五）统筹古籍和其他珍贵历史文献的保护、开发与利用工作；（六）统筹全市公共图书馆信息化管理系统建设和运行，推动公共图书馆数字化建设；（七）促进图书馆相关学术研究和国际交流。
清单职责适用
-/
def check_c502f98652d6_10 : Rule := ⟨.responsibility, "市人民政府设立的上海图书馆为本市公共图书馆的中心馆，发挥全市地方文献收藏中心、联合编目中心、古籍保护中心和图书馆协调与协作中心等方面的作用，并承担以下工作：", ["拟定和组织实施本市公共图书馆相关业务标准和规范，提供业务指导和培训", "组织开展公共图书馆文献编目工作", "建设、维护和管理公共图书馆通借通还服务网络", "指导公共图书馆总分馆体系建设和运行", "统筹古籍和其他珍贵历史文献的保护、开发与利用工作", "统筹全市公共图书馆信息化管理系统建设和运行，推动公共图书馆数字化建设", "促进图书馆相关学术研究和国际交流"]⟩
theorem rule_c502f98652d6_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_c502f98652d6_10.items[k]? = some s) (a : eligible e s) :
    review check_c502f98652d6_10 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_c502f98652d6_10 e k s h a
example : tests check_c502f98652d6_10 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第三十一条（节选）　驾驶员、乘务员从事营运服务时，应当遵守下列规定：（一）遵守交通法规，安全文明行车；（二）按照核准的线路、站点、班次、时刻、车辆载客限额营运；（三）按照核准的营运收费标准收费；（四）在规定的站点或者核准的共用招呼站安排上下客；（五）按照规定报清线路名称、车辆行驶方向和停靠站点名称，设置电子报站设备的，应当正确使用电子报站设备；（六）保持车辆整洁，维护车厢内的乘车秩序；（七）不得将车辆交给不具备本条例规定条件的人员营运；（八）车辆不得在站点滞留，妨碍营运秩序；（九）为老、幼、病、残、孕妇及怀抱婴儿的乘客提供必要的乘车帮助；（十）不得在车厢内吸烟。
清单义务适用
-/
def check_af824487afce_31 : Rule := ⟨.duty, "驾驶员、乘务员从事营运服务时，应当遵守下列规定：", ["遵守交通法规，安全文明行车", "按照核准的线路、站点、班次、时刻、车辆载客限额营运", "按照核准的营运收费标准收费", "在规定的站点或者核准的共用招呼站安排上下客", "按照规定报清线路名称、车辆行驶方向和停靠站点名称，设置电子报站设备的，应当正确使用电子报站设备", "保持车辆整洁，维护车厢内的乘车秩序", "不得将车辆交给不具备本条例规定条件的人员营运", "车辆不得在站点滞留，妨碍营运秩序", "为老、幼、病、残、孕妇及怀抱婴儿的乘客提供必要的乘车帮助", "不得在车厢内吸烟"]⟩
theorem rule_af824487afce_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_af824487afce_31.items[k]? = some s) (a : eligible e s) :
    review check_af824487afce_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_af824487afce_31 e k s h a
example : tests check_af824487afce_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第十七条（节选）　新建、改建农村公路，应当符合以下技术标准：（一）县道不得低于二级公路的技术标准；（二）乡道不得低于三级公路的技术标准；（三）村道不得低于四级公路的技术标准。
清单义务适用
-/
def check_a738fb39af4d_17 : Rule := ⟨.duty, "新建、改建农村公路，应当符合以下技术标准：", ["县道不得低于二级公路的技术标准", "乡道不得低于三级公路的技术标准", "村道不得低于四级公路的技术标准"]⟩
theorem rule_a738fb39af4d_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_a738fb39af4d_17.items[k]? = some s) (a : eligible e s) :
    review check_a738fb39af4d_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a738fb39af4d_17 e k s h a
example : tests check_a738fb39af4d_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第十七条（节选）　客运服务车辆必须达到下列要求：（一）车身、车厢和行李厢整洁；（二）路码表和空调等设施完好；（三）营运资格证件和专用车辆牌照清晰、有效；（四）车厢内规定位置设置收费标准、企业名称、监督电话、车牌号等服务标志；（五）中、小客车按照规定装置计价器；（六）小客车按照规定装置防劫车设施和顶灯；（七）符合客运服务规范对车辆的其他要求。
清单义务适用
-/
def check_b73823c17155_17 : Rule := ⟨.duty, "客运服务车辆必须达到下列要求：", ["车身、车厢和行李厢整洁", "路码表和空调等设施完好", "营运资格证件和专用车辆牌照清晰、有效", "车厢内规定位置设置收费标准、企业名称、监督电话、车牌号等服务标志", "中、小客车按照规定装置计价器", "小客车按照规定装置防劫车设施和顶灯", "符合客运服务规范对车辆的其他要求"]⟩
theorem rule_b73823c17155_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_b73823c17155_17.items[k]? = some s) (a : eligible e s) :
    review check_b73823c17155_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b73823c17155_17 e k s h a
example : tests check_b73823c17155_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第三十三条（节选）　租赁服务车辆必须达到下列要求：（一）机件性能完好；（二）车身、车厢和行李厢整洁；（三）空调、音响等设施完好；（四）营运资格证件和专用车辆牌照清晰、有效。
清单义务适用
-/
def check_b73823c17155_33 : Rule := ⟨.duty, "租赁服务车辆必须达到下列要求：", ["机件性能完好", "车身、车厢和行李厢整洁", "空调、音响等设施完好", "营运资格证件和专用车辆牌照清晰、有效"]⟩
theorem rule_b73823c17155_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_b73823c17155_33.items[k]? = some s) (a : eligible e s) :
    review check_b73823c17155_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b73823c17155_33 e k s h a
example : tests check_b73823c17155_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第五十二条（节选）　医疗保障部门实施监督检查，可以采取下列措施：（一）进入现场检查；（二）询问有关人员；（三）要求被检查对象提供与检查事项相关的文件资料及其载体，并作出解释和说明；（四）要求被检查对象对从医疗保障相关信息系统中调取的数据作出解释和说明；（五）采取记录、录音、录像、照相或者复制等方式收集有关情况和资料；（六）对可能被转移、隐匿或者灭失的资料等予以封存；（七）聘请符合条件的会计师事务所等第三方机构和专业人员协助开展检查；（八）法律、法规规定的其他措施。
清单许可适用
-/
def check_ce5b2d44e722_52 : Rule := ⟨.option, "医疗保障部门实施监督检查，可以采取下列措施：", ["进入现场检查", "询问有关人员", "要求被检查对象提供与检查事项相关的文件资料及其载体，并作出解释和说明", "要求被检查对象对从医疗保障相关信息系统中调取的数据作出解释和说明", "采取记录、录音、录像、照相或者复制等方式收集有关情况和资料", "对可能被转移、隐匿或者灭失的资料等予以封存", "聘请符合条件的会计师事务所等第三方机构和专业人员协助开展检查", "法律、法规规定的其他措施"]⟩
theorem rule_ce5b2d44e722_52 (e : Evidence) (k : Nat) (s : String)
    (h : check_ce5b2d44e722_52.items[k]? = some s) (a : eligible e s) :
    review check_ce5b2d44e722_52 e (k+1) = resolve .option (e.acted s) :=
  applicable check_ce5b2d44e722_52 e k s h a
example : tests check_ce5b2d44e722_52 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第十五条（节选）　历史建筑保护责任人应当履行下列保护责任：（一）按照历史建筑具体保护要求，进行日常维护和修缮；（二）保障建筑安全，确保消防等设施设备的正常使用，发现安全隐患或者险情，及时采取隐患或者风险排除措施，并向相关管理部门报告；（三）配合相关管理部门对历史建筑的管理工作。
清单义务适用
-/
def check_7bb476508a3b_15 : Rule := ⟨.duty, "历史建筑保护责任人应当履行下列保护责任：", ["按照历史建筑具体保护要求，进行日常维护和修缮", "保障建筑安全，确保消防等设施设备的正常使用，发现安全隐患或者险情，及时采取隐患或者风险排除措施，并向相关管理部门报告", "配合相关管理部门对历史建筑的管理工作"]⟩
theorem rule_7bb476508a3b_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_7bb476508a3b_15.items[k]? = some s) (a : eligible e s) :
    review check_7bb476508a3b_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7bb476508a3b_15 e k s h a
example : tests check_7bb476508a3b_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第三十条（节选）　优秀历史建筑保护责任人应当履行下列保护责任：（一）按照优秀历史建筑具体保护要求和普查提出的要求，进行日常维护和修缮；（二）保障建筑安全，确保消防等设施设备的正常使用，发现安全隐患或者险情，及时采取隐患或者风险排除措施，并向相关管理部门报告；（三）配合相关管理部门对优秀历史建筑的普查以及网格化管理等工作。
清单义务适用
-/
def check_2fb566997ab1_30 : Rule := ⟨.duty, "优秀历史建筑保护责任人应当履行下列保护责任：", ["按照优秀历史建筑具体保护要求和普查提出的要求，进行日常维护和修缮", "保障建筑安全，确保消防等设施设备的正常使用，发现安全隐患或者险情，及时采取隐患或者风险排除措施，并向相关管理部门报告", "配合相关管理部门对优秀历史建筑的普查以及网格化管理等工作"]⟩
theorem rule_2fb566997ab1_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_2fb566997ab1_30.items[k]? = some s) (a : eligible e s) :
    review check_2fb566997ab1_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2fb566997ab1_30 e k s h a
example : tests check_2fb566997ab1_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第七条（节选）　经营者不得从事下列假冒注册商标行为：（一）未经注册商标所有人的许可，在同一种商品或者类似商品上使用与其注册商标相同的商标；（二）销售明知是假冒注册商标的商品；（三）伪造、擅自制造他人的注册商标标识或者销售伪造、擅自制造的注册商标标识。
清单禁止适用
-/
def check_e8af45c92c0a_7 : Rule := ⟨.prohibition, "经营者不得从事下列假冒注册商标行为：", ["未经注册商标所有人的许可，在同一种商品或者类似商品上使用与其注册商标相同的商标", "销售明知是假冒注册商标的商品", "伪造、擅自制造他人的注册商标标识或者销售伪造、擅自制造的注册商标标识"]⟩
theorem rule_e8af45c92c0a_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_e8af45c92c0a_7.items[k]? = some s) (a : eligible e s) :
    review check_e8af45c92c0a_7 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_e8af45c92c0a_7 e k s h a
example : tests check_e8af45c92c0a_7 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第二十二条（节选）　监督检查部门在监督检查不正当竞争行为时，有权行使下列职权：（一）询问被检查的经营者、利害关系人和证明人，并要求提供证明材料或者与不正当竞争行为有关的协议、帐册、单据、文件、记录、业务函电等资料；（二）查询、复制前项所述与不正当竞争行为有关的资料；（三）检查与不正当竞争行为有关的财物，必要时可以责令被检查的经营者说明该财物的来源和数量，暂停销售，听候检查，不得转移、隐匿、销毁该财物。
清单职权适用
-/
def check_e8af45c92c0a_22 : Rule := ⟨.power, "监督检查部门在监督检查不正当竞争行为时，有权行使下列职权：", ["询问被检查的经营者、利害关系人和证明人，并要求提供证明材料或者与不正当竞争行为有关的协议、帐册、单据、文件、记录、业务函电等资料", "查询、复制前项所述与不正当竞争行为有关的资料", "检查与不正当竞争行为有关的财物，必要时可以责令被检查的经营者说明该财物的来源和数量，暂停销售，听候检查，不得转移、隐匿、销毁该财物"]⟩
theorem rule_e8af45c92c0a_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_e8af45c92c0a_22.items[k]? = some s) (a : eligible e s) :
    review check_e8af45c92c0a_22 e (k+1) = resolve .power (e.acted s) :=
  applicable check_e8af45c92c0a_22 e k s h a
example : tests check_e8af45c92c0a_22 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第十四条（节选）　发展规划应当包括以下主要内容：（一）发展基础、发展环境；（二）指导方针；（三）发展目标和指标体系；（四）重大战略和重大举措时空安排，空间战略格局、空间结构优化方向以及重大生产力布局；（五）重大任务、重大项目、重大政策；（六）规划实施的保障措施。
清单义务适用
-/
def check_0cdb7b1f3301_14 : Rule := ⟨.duty, "发展规划应当包括以下主要内容：", ["发展基础、发展环境", "指导方针", "发展目标和指标体系", "重大战略和重大举措时空安排，空间战略格局、空间结构优化方向以及重大生产力布局", "重大任务、重大项目、重大政策", "规划实施的保障措施"]⟩
theorem rule_0cdb7b1f3301_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_0cdb7b1f3301_14.items[k]? = some s) (a : eligible e s) :
    review check_0cdb7b1f3301_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0cdb7b1f3301_14 e k s h a
example : tests check_0cdb7b1f3301_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第十八条（节选）　地方金融组织应当依法规范经营，严守风险底线，禁止从事下列活动：（一）吸收存款或者变相吸收存款；（二）出借、出租许可证件或者试点文件；（三）非法受托投资、自营或者受托发放贷款；（四）国家和本市禁止从事的其他活动。
清单禁止适用
-/
def check_973b23b2ff80_18 : Rule := ⟨.prohibition, "地方金融组织应当依法规范经营，严守风险底线，禁止从事下列活动：", ["吸收存款或者变相吸收存款", "出借、出租许可证件或者试点文件", "非法受托投资、自营或者受托发放贷款", "国家和本市禁止从事的其他活动"]⟩
theorem rule_973b23b2ff80_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_973b23b2ff80_18.items[k]? = some s) (a : eligible e s) :
    review check_973b23b2ff80_18 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_973b23b2ff80_18 e k s h a
example : tests check_973b23b2ff80_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第二十八条（节选）　开展城市更新活动，应当遵守以下一般要求：（一）优先对市政基础设施、公共服务设施等进行提升和改造，推进综合管廊、综合杆箱、公共充电桩、物流快递设施等新型集约化基础设施建设；（二）按照规定进行绿色建筑建设和既有建筑绿色改造，发挥绿色建筑集约发展效应，打造绿色生态城区；（三）按照海绵城市建设要求，综合采取措施，提高城市排水、防涝、防洪和防灾减灾能力；（四）对地上地下空间进行综合统筹和一体化提升改造，提高城市空间资源利用效率；（五）完善城市信息基础设施，推动经济、生活、治理全面数字化转型；（六）通过对既有建筑、公共空间进行微更新，持续改善建筑功能和提升生活环境品质；（七）按照公园城市建设要求，完善城市公园体系，全面提升城市生态环境品质；（八）加强公共停车场（库）建设，推进轨道交通场站与周边地区一体化更新建设；（九）国家和本市规定的其他要求。
清单义务适用
-/
def check_6b4826a0ef79_28 : Rule := ⟨.duty, "开展城市更新活动，应当遵守以下一般要求：", ["优先对市政基础设施、公共服务设施等进行提升和改造，推进综合管廊、综合杆箱、公共充电桩、物流快递设施等新型集约化基础设施建设", "按照规定进行绿色建筑建设和既有建筑绿色改造，发挥绿色建筑集约发展效应，打造绿色生态城区", "按照海绵城市建设要求，综合采取措施，提高城市排水、防涝、防洪和防灾减灾能力", "对地上地下空间进行综合统筹和一体化提升改造，提高城市空间资源利用效率", "完善城市信息基础设施，推动经济、生活、治理全面数字化转型", "通过对既有建筑、公共空间进行微更新，持续改善建筑功能和提升生活环境品质", "按照公园城市建设要求，完善城市公园体系，全面提升城市生态环境品质", "加强公共停车场（库）建设，推进轨道交通场站与周边地区一体化更新建设", "国家和本市规定的其他要求"]⟩
theorem rule_6b4826a0ef79_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_6b4826a0ef79_28.items[k]? = some s) (a : eligible e s) :
    review check_6b4826a0ef79_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6b4826a0ef79_28 e k s h a
example : tests check_6b4826a0ef79_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第二十条（节选）　设立幼儿园、托育机构，应当具备下列基本条件：（一）有组织机构、章程和规范的名称；（二）有符合要求的从业人员；（三）有符合标准和规范的园舍场地、功能室和设施设备；（四）有必备的举办资金和稳定的经费来源；（五）法律、法规规定的其他条件。
清单义务适用
-/
def check_c1af9d7fab8a_20 : Rule := ⟨.duty, "设立幼儿园、托育机构，应当具备下列基本条件：", ["有组织机构、章程和规范的名称", "有符合要求的从业人员", "有符合标准和规范的园舍场地、功能室和设施设备", "有必备的举办资金和稳定的经费来源", "法律、法规规定的其他条件"]⟩
theorem rule_c1af9d7fab8a_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_c1af9d7fab8a_20.items[k]? = some s) (a : eligible e s) :
    review check_c1af9d7fab8a_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c1af9d7fab8a_20 e k s h a
example : tests check_c1af9d7fab8a_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第十二条（节选）　宗教院校应当履行以下职责：（一）对在校学生进行教育培养；（二）对宗教教职人员、宗教团体和宗教活动场所的工作人员以及信教公民进行教育培训；（三）开展宗教学术研究。
清单义务适用
-/
def check_d24e8c610dab_12 : Rule := ⟨.duty, "宗教院校应当履行以下职责：", ["对在校学生进行教育培养", "对宗教教职人员、宗教团体和宗教活动场所的工作人员以及信教公民进行教育培训", "开展宗教学术研究"]⟩
theorem rule_d24e8c610dab_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_d24e8c610dab_12.items[k]? = some s) (a : eligible e s) :
    review check_d24e8c610dab_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d24e8c610dab_12 e k s h a
example : tests check_d24e8c610dab_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第二十九条（节选）　代表小组可以开展以下活动：（一）学习宪法和法律、法规以及上级和本级人民代表大会及其常务委员会的决议、决定；（二）调研本行政区域内经济社会发展以及法律和法规在本行政区域内贯彻执行的情况；（三）收集、研究、反映人民群众的意见和要求；（四）讨论、完善代表拟提出的议案或者建议、批评和意见，跟踪议案或者建议、批评和意见的办理和落实情况；（五）交流执行代表职务的情况和经验等；（六）符合法律、法规规定的其他代表活动。
清单许可适用
-/
def check_862463fa6200_29 : Rule := ⟨.option, "代表小组可以开展以下活动：", ["学习宪法和法律、法规以及上级和本级人民代表大会及其常务委员会的决议、决定", "调研本行政区域内经济社会发展以及法律和法规在本行政区域内贯彻执行的情况", "收集、研究、反映人民群众的意见和要求", "讨论、完善代表拟提出的议案或者建议、批评和意见，跟踪议案或者建议、批评和意见的办理和落实情况", "交流执行代表职务的情况和经验等", "符合法律、法规规定的其他代表活动"]⟩
theorem rule_862463fa6200_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_862463fa6200_29.items[k]? = some s) (a : eligible e s) :
    review check_862463fa6200_29 e (k+1) = resolve .option (e.acted s) :=
  applicable check_862463fa6200_29 e k s h a
example : tests check_862463fa6200_29 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第十四条（节选）　农业技术推广人员享有以下权利：（一）依法从事农业技术推广工作，参加学术讨论；（二）技术成果依法受到保护；（三）参加业务培训、进修；（四）按照有关规定进行有偿服务，获得合法收入；（五）检举和制止违法推广行为。
清单权利适用
-/
def check_ddc7d9b8d56c_14 : Rule := ⟨.right, "农业技术推广人员享有以下权利：", ["依法从事农业技术推广工作，参加学术讨论", "技术成果依法受到保护", "参加业务培训、进修", "按照有关规定进行有偿服务，获得合法收入", "检举和制止违法推广行为"]⟩
theorem rule_ddc7d9b8d56c_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_ddc7d9b8d56c_14.items[k]? = some s) (a : eligible e s) :
    review check_ddc7d9b8d56c_14 e (k+1) = resolve .right (e.acted s) :=
  applicable check_ddc7d9b8d56c_14 e k s h a
example : tests check_ddc7d9b8d56c_14 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第十八条（节选）　成员账户除了记载法律规定的内容外，还应当记载下列内容：（一）国家财政直接补助形成的财产量化份额；（二）他人捐赠形成的财产量化份额；（三）从农民专业合作社得到的盈余返还份额。
清单义务适用
-/
def check_e04cbaf9dbe2_18 : Rule := ⟨.duty, "成员账户除了记载法律规定的内容外，还应当记载下列内容：", ["国家财政直接补助形成的财产量化份额", "他人捐赠形成的财产量化份额", "从农民专业合作社得到的盈余返还份额"]⟩
theorem rule_e04cbaf9dbe2_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_e04cbaf9dbe2_18.items[k]? = some s) (a : eligible e s) :
    review check_e04cbaf9dbe2_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e04cbaf9dbe2_18 e k s h a
example : tests check_e04cbaf9dbe2_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第十条（节选）　下列人员的普通话水平应当分别达到以下等级标准：（一）国家机关工作人员为三级甲等以上；（二）教师为二级乙等以上，学校及其他教育机构中除教师以外的其他管理人员为三级甲等以上；（三）普通高等学校、中等职业学校的学生为二级乙等以上；（四）广播电台、电视台的播音员、节目主持人以及影视话剧演员为一级乙等以上。
清单义务适用
-/
def check_073535fbf1cb_10 : Rule := ⟨.duty, "下列人员的普通话水平应当分别达到以下等级标准：", ["国家机关工作人员为三级甲等以上", "教师为二级乙等以上，学校及其他教育机构中除教师以外的其他管理人员为三级甲等以上", "普通高等学校、中等职业学校的学生为二级乙等以上", "广播电台、电视台的播音员、节目主持人以及影视话剧演员为一级乙等以上"]⟩
theorem rule_073535fbf1cb_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_073535fbf1cb_10.items[k]? = some s) (a : eligible e s) :
    review check_073535fbf1cb_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_073535fbf1cb_10 e k s h a
example : tests check_073535fbf1cb_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第二十四条（节选）　向市民免费开放的体育健身设施应当符合下列基本要求：（一）体育健身设施符合国家、行业或者地方标准；（二）在醒目位置标明安全使用方法和注意事项；（三）建立、健全维修保养更新制度，保持体育健身设施完好。
清单义务适用
-/
def check_35b03af98b37_24 : Rule := ⟨.duty, "向市民免费开放的体育健身设施应当符合下列基本要求：", ["体育健身设施符合国家、行业或者地方标准", "在醒目位置标明安全使用方法和注意事项", "建立、健全维修保养更新制度，保持体育健身设施完好"]⟩
theorem rule_35b03af98b37_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_35b03af98b37_24.items[k]? = some s) (a : eligible e s) :
    review check_35b03af98b37_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_35b03af98b37_24 e k s h a
example : tests check_35b03af98b37_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第二十五条（节选）　实行施工总承包的，总承包单位应当自行完成主体结构工程的施工，在主体结构工程施工中应当承担下列责任：（一）在施工现场设立项目管理机构；（二）按照规定在施工现场配备本单位的管理人员；（三）加强施工现场质量和安全管理；（四）自行采购、供应主体结构工程的主要材料；（五）法律、行政法规规定的其他责任。
清单义务适用
-/
def check_0520e5e1d2ae_25 : Rule := ⟨.duty, "实行施工总承包的，总承包单位应当自行完成主体结构工程的施工，在主体结构工程施工中应当承担下列责任：", ["在施工现场设立项目管理机构", "按照规定在施工现场配备本单位的管理人员", "加强施工现场质量和安全管理", "自行采购、供应主体结构工程的主要材料", "法律、行政法规规定的其他责任"]⟩
theorem rule_0520e5e1d2ae_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_0520e5e1d2ae_25.items[k]? = some s) (a : eligible e s) :
    review check_0520e5e1d2ae_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0520e5e1d2ae_25 e k s h a
example : tests check_0520e5e1d2ae_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第三十三条（节选）　应征公民入伍后享受以下优待：（一）原租赁的公房，租赁和使用权应当予以保留；（二）其家庭住房分配或者拆迁配房时，应当享受与其他公民同等的待遇；（三）原农村户籍所在地土地被征用的，应当享受与其他公民同等的待遇；（四）享受国家和本市规定的其他有关优待。
清单权利适用
-/
def check_881baf7c18cf_33 : Rule := ⟨.right, "应征公民入伍后享受以下优待：", ["原租赁的公房，租赁和使用权应当予以保留", "其家庭住房分配或者拆迁配房时，应当享受与其他公民同等的待遇", "原农村户籍所在地土地被征用的，应当享受与其他公民同等的待遇", "享受国家和本市规定的其他有关优待"]⟩
theorem rule_881baf7c18cf_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_881baf7c18cf_33.items[k]? = some s) (a : eligible e s) :
    review check_881baf7c18cf_33 e (k+1) = resolve .right (e.acted s) :=
  applicable check_881baf7c18cf_33 e k s h a
example : tests check_881baf7c18cf_33 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第十四条（节选）　志愿者享有以下权利：（一）根据自己的意愿和时间、能力等条件，选择参加志愿服务活动；（二）获得与所从事的志愿服务活动相关的信息和培训；（三）获得与所从事的志愿服务活动相关的必要条件或者保障；（四）向志愿服务组织提出意见和建议；（五）法律、法规规定的其他权利。
清单权利适用
-/
def check_bfa4b7a34e12_14 : Rule := ⟨.right, "志愿者享有以下权利：", ["根据自己的意愿和时间、能力等条件，选择参加志愿服务活动", "获得与所从事的志愿服务活动相关的信息和培训", "获得与所从事的志愿服务活动相关的必要条件或者保障", "向志愿服务组织提出意见和建议", "法律、法规规定的其他权利"]⟩
theorem rule_bfa4b7a34e12_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_bfa4b7a34e12_14.items[k]? = some s) (a : eligible e s) :
    review check_bfa4b7a34e12_14 e (k+1) = resolve .right (e.acted s) :=
  applicable check_bfa4b7a34e12_14 e k s h a
example : tests check_bfa4b7a34e12_14 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第二十四条（节选）　开展公开募捐，可以采取下列方式：（一）在公共场所设置募捐箱；（二）举办面向社会公众的义演、义赛、义卖、义展、义拍、慈善晚会等；（三）通过广播、电视、报刊、互联网等媒体发布募捐信息；（四）其他公开募捐方式。
清单许可适用
-/
def check_c72788648042_24 : Rule := ⟨.option, "开展公开募捐，可以采取下列方式：", ["在公共场所设置募捐箱", "举办面向社会公众的义演、义赛、义卖、义展、义拍、慈善晚会等", "通过广播、电视、报刊、互联网等媒体发布募捐信息", "其他公开募捐方式"]⟩
theorem rule_c72788648042_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_c72788648042_24.items[k]? = some s) (a : eligible e s) :
    review check_c72788648042_24 e (k+1) = resolve .option (e.acted s) :=
  applicable check_c72788648042_24 e k s h a
example : tests check_c72788648042_24 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第十六条（节选）　实施教育督导可以采取以下方式：（一）听取被督导单位的情况汇报；（二）查阅有关文件、账目、档案等资料；（三）参加教育教学活动或者进行其他现场考察；（四）参加有关工作会议或者组织召开座谈会；（五）开展问卷调查、测评、个别访谈；（六）实施教育督导时可以采取的其他方式。
清单许可适用
-/
def check_e1c0a8b502c2_16 : Rule := ⟨.option, "实施教育督导可以采取以下方式：", ["听取被督导单位的情况汇报", "查阅有关文件、账目、档案等资料", "参加教育教学活动或者进行其他现场考察", "参加有关工作会议或者组织召开座谈会", "开展问卷调查、测评、个别访谈", "实施教育督导时可以采取的其他方式"]⟩
theorem rule_e1c0a8b502c2_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_e1c0a8b502c2_16.items[k]? = some s) (a : eligible e s) :
    review check_e1c0a8b502c2_16 e (k+1) = resolve .option (e.acted s) :=
  applicable check_e1c0a8b502c2_16 e k s h a
example : tests check_e1c0a8b502c2_16 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第二十条（节选）　处理个人信息前，应当向个人告知下列事项：（一）处理者的名称或者姓名和联系方式；（二）处理个人信息的目的、方式；（三）处理的个人信息种类、保存期限；（四）个人依法享有的权利以及行使权利的方式和程序；（五）法律、行政法规规定应当告知的其他事项。
清单义务适用
-/
def check_73ae098bb7c2_20 : Rule := ⟨.duty, "处理个人信息前，应当向个人告知下列事项：", ["处理者的名称或者姓名和联系方式", "处理个人信息的目的、方式", "处理的个人信息种类、保存期限", "个人依法享有的权利以及行使权利的方式和程序", "法律、行政法规规定应当告知的其他事项"]⟩
theorem rule_73ae098bb7c2_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_73ae098bb7c2_20.items[k]? = some s) (a : eligible e s) :
    review check_73ae098bb7c2_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_73ae098bb7c2_20 e k s h a
example : tests check_73ae098bb7c2_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第三十九条（节选）　旅游者享有以下权利：（一）知悉旅游经营者所提供的产品及服务的真实情况；（二）自主选择旅游经营者及其所提供的产品或者服务的方式和内容；（三）要求旅游经营者按照约定或者惯例提供质价相符的服务；（四）人格尊严、民族风俗习惯及宗教信仰得到尊重；（五）因接受旅游经营者的服务受到人身、财产损害的，享有依法获得赔偿的权利；（六）法律、法规、规章规定或者旅游合同约定的其他权利。
清单权利适用
-/
def check_e522a675232f_39 : Rule := ⟨.right, "旅游者享有以下权利：", ["知悉旅游经营者所提供的产品及服务的真实情况", "自主选择旅游经营者及其所提供的产品或者服务的方式和内容", "要求旅游经营者按照约定或者惯例提供质价相符的服务", "人格尊严、民族风俗习惯及宗教信仰得到尊重", "因接受旅游经营者的服务受到人身、财产损害的，享有依法获得赔偿的权利", "法律、法规、规章规定或者旅游合同约定的其他权利"]⟩
theorem rule_e522a675232f_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_e522a675232f_39.items[k]? = some s) (a : eligible e s) :
    review check_e522a675232f_39 e (k+1) = resolve .right (e.acted s) :=
  applicable check_e522a675232f_39 e k s h a
example : tests check_e522a675232f_39 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第五十条（节选）　旅行社与旅游者签订旅游合同时，应当向旅游者说明下列事项：（一）旅游合同的具体内容；（二）旅游目的地需要旅游者注意的法律规范和风俗习惯；（三）发生紧急情况，需要医疗救助的注意事项；（四）法律、法规规定应当向旅游者说明的其他情况。
清单义务适用
-/
def check_e522a675232f_50 : Rule := ⟨.duty, "旅行社与旅游者签订旅游合同时，应当向旅游者说明下列事项：", ["旅游合同的具体内容", "旅游目的地需要旅游者注意的法律规范和风俗习惯", "发生紧急情况，需要医疗救助的注意事项", "法律、法规规定应当向旅游者说明的其他情况"]⟩
theorem rule_e522a675232f_50 (e : Evidence) (k : Nat) (s : String)
    (h : check_e522a675232f_50.items[k]? = some s) (a : eligible e s) :
    review check_e522a675232f_50 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e522a675232f_50 e k s h a
example : tests check_e522a675232f_50 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第十四条（节选）　村民选举委员会在选举日以前，应当做好以下准备工作：（一）拟定监票人和发票、唱票、计票、代书工作人员；（二）公布投票时间，印制选票；（三）设立选举会场、投票站；（四）核实登记参加选举的村民委托的投票人；（五）其他选举事务工作。
清单义务适用
-/
def check_c9dfe2428413_14 : Rule := ⟨.duty, "村民选举委员会在选举日以前，应当做好以下准备工作：", ["拟定监票人和发票、唱票、计票、代书工作人员", "公布投票时间，印制选票", "设立选举会场、投票站", "核实登记参加选举的村民委托的投票人", "其他选举事务工作"]⟩
theorem rule_c9dfe2428413_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_c9dfe2428413_14.items[k]? = some s) (a : eligible e s) :
    review check_c9dfe2428413_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c9dfe2428413_14 e k s h a
example : tests check_c9dfe2428413_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第八条（节选）　设立水路货物运输、旅客运输企业，应当具备下列条件：（一）有与经营范围相适应的船舶，并持有船舶检验部门签发的有效船舶证书；（二）有相应的组织机构和专业人员；（三）主要船员持有有效的适任证书；（四）有固定的经营场所和必要的设施，其中经营旅客运输的，还须落实客船沿线停靠站点；（五）有与经营范围相适应的注册资金。
清单义务适用
-/
def check_8e8be50d9280_8 : Rule := ⟨.duty, "设立水路货物运输、旅客运输企业，应当具备下列条件：", ["有与经营范围相适应的船舶，并持有船舶检验部门签发的有效船舶证书", "有相应的组织机构和专业人员", "主要船员持有有效的适任证书", "有固定的经营场所和必要的设施，其中经营旅客运输的，还须落实客船沿线停靠站点", "有与经营范围相适应的注册资金"]⟩
theorem rule_8e8be50d9280_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_8e8be50d9280_8.items[k]? = some s) (a : eligible e s) :
    review check_8e8be50d9280_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8e8be50d9280_8 e k s h a
example : tests check_8e8be50d9280_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第三十九条（节选）　水路运输服务经营者不得从事下列活动：（一）以本企业名义为他人托运或者承运货物，收取运费差价；（二）强行代办业务；（三）为无水路运输经营资格或者超越经营范围的经营者提供水路运输服务；（四）垄断、倒卖货源，或者采取不正当的手段哄抬、竞相压低运价。
清单禁止适用
-/
def check_8e8be50d9280_39 : Rule := ⟨.prohibition, "水路运输服务经营者不得从事下列活动：", ["以本企业名义为他人托运或者承运货物，收取运费差价", "强行代办业务", "为无水路运输经营资格或者超越经营范围的经营者提供水路运输服务", "垄断、倒卖货源，或者采取不正当的手段哄抬、竞相压低运价"]⟩
theorem rule_8e8be50d9280_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_8e8be50d9280_39.items[k]? = some s) (a : eligible e s) :
    review check_8e8be50d9280_39 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_8e8be50d9280_39 e k s h a
example : tests check_8e8be50d9280_39 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第二十条（节选）　行政机关、市公共信用信息服务中心和其他企业事业单位及其工作人员不得实施以下行为：（一）越权查询公共信用信息；（二）篡改、虚构、违规删除公共信用信息；（三）泄露未经授权公开的公共信用信息；（四）泄露涉及国家秘密、商业秘密、个人信息的公共信用信息；（五）法律、法规禁止的其他行为。
清单禁止适用
-/
def check_a75a1106ebe2_20 : Rule := ⟨.prohibition, "行政机关、市公共信用信息服务中心和其他企业事业单位及其工作人员不得实施以下行为：", ["越权查询公共信用信息", "篡改、虚构、违规删除公共信用信息", "泄露未经授权公开的公共信用信息", "泄露涉及国家秘密、商业秘密、个人信息的公共信用信息", "法律、法规禁止的其他行为"]⟩
theorem rule_a75a1106ebe2_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_a75a1106ebe2_20.items[k]? = some s) (a : eligible e s) :
    review check_a75a1106ebe2_20 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_a75a1106ebe2_20 e k s h a
example : tests check_a75a1106ebe2_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第二十九条（节选）　对遵守法定义务和约定义务的守信主体，行政机关在法定权限范围内可以采取以下激励措施：（一）在实施行政许可中，根据实际情况给予优先办理、简化程序等便利服务措施；（二）在财政性资金和项目支持中，在同等条件下列为优先选择对象；（三）在公共资源交易中，给予信用加分、提升信用等次；（四）在日常监管中，对于符合一定条件的守信主体，优化检查频次；（五）国家和本市规定可以采取的其他措施。
清单许可适用
-/
def check_a75a1106ebe2_29 : Rule := ⟨.option, "对遵守法定义务和约定义务的守信主体，行政机关在法定权限范围内可以采取以下激励措施：", ["在实施行政许可中，根据实际情况给予优先办理、简化程序等便利服务措施", "在财政性资金和项目支持中，在同等条件下列为优先选择对象", "在公共资源交易中，给予信用加分、提升信用等次", "在日常监管中，对于符合一定条件的守信主体，优化检查频次", "国家和本市规定可以采取的其他措施"]⟩
theorem rule_a75a1106ebe2_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_a75a1106ebe2_29.items[k]? = some s) (a : eligible e s) :
    review check_a75a1106ebe2_29 e (k+1) = resolve .option (e.acted s) :=
  applicable check_a75a1106ebe2_29 e k s h a
example : tests check_a75a1106ebe2_29 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第四十六条（节选）　市、区人民政府按照权限确认出现粮食应急状态的，应当及时启动粮食应急响应，加强对本行政区域内粮食应急工作的组织协调，并可以依法采取下列应急处置措施：（一）发布粮食市场信息、组织投放储备粮食等调控粮食市场措施；（二）增设应急供应网点；（三）组织进行粮食加工、运输和供应；（四）征用粮食、仓储设施、场地、交通工具和保障粮食供应的其他物资；（五）其他必要的应急处置措施。
清单许可适用
-/
def check_184b7bdb6999_46 : Rule := ⟨.option, "市、区人民政府按照权限确认出现粮食应急状态的，应当及时启动粮食应急响应，加强对本行政区域内粮食应急工作的组织协调，并可以依法采取下列应急处置措施：", ["发布粮食市场信息、组织投放储备粮食等调控粮食市场措施", "增设应急供应网点", "组织进行粮食加工、运输和供应", "征用粮食、仓储设施、场地、交通工具和保障粮食供应的其他物资", "其他必要的应急处置措施"]⟩
theorem rule_184b7bdb6999_46 (e : Evidence) (k : Nat) (s : String)
    (h : check_184b7bdb6999_46.items[k]? = some s) (a : eligible e s) :
    review check_184b7bdb6999_46 e (k+1) = resolve .option (e.acted s) :=
  applicable check_184b7bdb6999_46 e k s h a
example : tests check_184b7bdb6999_46 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第六条（节选）　上海市人民政府主管外国投资工作的部门是开发区的管理机构，对开发区行使以下职权：（一）组织制订和修改开发区发展规划，经市人民政府批准后组织实施；（二）制订和发布开发区的具体管理规定；（三）按照规定的权限，审批开发区内的投资项目；（四）检查、督促、协调开发区各项基础设施的建设和水、电、气、通信等公用设施的供应；（五）检查、监督、协调市有关部门和其他单位设在开发区的分支机构的工作；（六）协调解决开发区内各项目在建设和经营过程中的问题；（七）市人民政府授予的其他职权。
清单职权适用
-/
def check_7e9c7fa3b794_6 : Rule := ⟨.power, "上海市人民政府主管外国投资工作的部门是开发区的管理机构，对开发区行使以下职权：", ["组织制订和修改开发区发展规划，经市人民政府批准后组织实施", "制订和发布开发区的具体管理规定", "按照规定的权限，审批开发区内的投资项目", "检查、督促、协调开发区各项基础设施的建设和水、电、气、通信等公用设施的供应", "检查、监督、协调市有关部门和其他单位设在开发区的分支机构的工作", "协调解决开发区内各项目在建设和经营过程中的问题", "市人民政府授予的其他职权"]⟩
theorem rule_7e9c7fa3b794_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_7e9c7fa3b794_6.items[k]? = some s) (a : eligible e s) :
    review check_7e9c7fa3b794_6 e (k+1) = resolve .power (e.acted s) :=
  applicable check_7e9c7fa3b794_6 e k s h a
example : tests check_7e9c7fa3b794_6 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第四十条（节选）　区域性、行业性职工代表大会行使下列职权：（一）听取区域、行业内企业执行劳动法律法规和政策情况报告，区域、行业劳动关系状况报告，并提出意见和建议；（二）审议区域、行业内企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训，以及劳动定额等直接涉及职工切身利益的重大事项，提出意见和建议；（三）审议通过区域性、行业性集体合同草案和专项集体合同草案；（四）审查监督区域、行业内企业执行劳动法律法规和区域性、行业性职工代表大会决定事项的情况，履行区域性、行业性集体合同和专项集体合同及缴纳社会保险费等情况；（五）其他应当由区域性、行业性职工代表大会行使的职权。
清单职权适用
-/
def check_2e3e8cbd58a1_40 : Rule := ⟨.power, "区域性、行业性职工代表大会行使下列职权：", ["听取区域、行业内企业执行劳动法律法规和政策情况报告，区域、行业劳动关系状况报告，并提出意见和建议", "审议区域、行业内企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训，以及劳动定额等直接涉及职工切身利益的重大事项，提出意见和建议", "审议通过区域性、行业性集体合同草案和专项集体合同草案", "审查监督区域、行业内企业执行劳动法律法规和区域性、行业性职工代表大会决定事项的情况，履行区域性、行业性集体合同和专项集体合同及缴纳社会保险费等情况", "其他应当由区域性、行业性职工代表大会行使的职权"]⟩
theorem rule_2e3e8cbd58a1_40 (e : Evidence) (k : Nat) (s : String)
    (h : check_2e3e8cbd58a1_40.items[k]? = some s) (a : eligible e s) :
    review check_2e3e8cbd58a1_40 e (k+1) = resolve .power (e.acted s) :=
  applicable check_2e3e8cbd58a1_40 e k s h a
example : tests check_2e3e8cbd58a1_40 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第十八条（节选）　行业协会商会会员履行下列义务：（一）遵守行业协会商会章程和管理制度；（二）执行行业协会商会决议；（三）按期交纳会费；（四）法律、法规和章程规定的其他义务。
清单义务适用
-/
def check_3795c534d58a_18 : Rule := ⟨.duty, "行业协会商会会员履行下列义务：", ["遵守行业协会商会章程和管理制度", "执行行业协会商会决议", "按期交纳会费", "法律、法规和章程规定的其他义务"]⟩
theorem rule_3795c534d58a_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_3795c534d58a_18.items[k]? = some s) (a : eligible e s) :
    review check_3795c534d58a_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3795c534d58a_18 e k s h a
example : tests check_3795c534d58a_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第三十八条（节选）　车辆和行人在道路上通行，应当遵守下列让行规定：（一）同方向行驶的右转弯机动车和左转弯非机动车均被放行的，通过路口时左转弯非机动车优先通行；（二）相对方向行驶的左转弯机动车和非机动车均被放行的，通过路口时非机动车优先通行；（三）车辆在有交通信号控制的路口遇放行信号时，先予放行的车辆和行人优先通行；（四）车辆驶入、驶出、穿越道路时，在道路内正常行驶的车辆、行人优先通行；（五）行人因无人行道或者人行道有障碍物借用非机动车道、机动车道时，行人优先通行；（六）道路交通安全法律、法规规定的其他让行规定。
清单义务适用
-/
def check_6554fedcb342_38 : Rule := ⟨.duty, "车辆和行人在道路上通行，应当遵守下列让行规定：", ["同方向行驶的右转弯机动车和左转弯非机动车均被放行的，通过路口时左转弯非机动车优先通行", "相对方向行驶的左转弯机动车和非机动车均被放行的，通过路口时非机动车优先通行", "车辆在有交通信号控制的路口遇放行信号时，先予放行的车辆和行人优先通行", "车辆驶入、驶出、穿越道路时，在道路内正常行驶的车辆、行人优先通行", "行人因无人行道或者人行道有障碍物借用非机动车道、机动车道时，行人优先通行", "道路交通安全法律、法规规定的其他让行规定"]⟩
theorem rule_6554fedcb342_38 (e : Evidence) (k : Nat) (s : String)
    (h : check_6554fedcb342_38.items[k]? = some s) (a : eligible e s) :
    review check_6554fedcb342_38 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6554fedcb342_38 e k s h a
example : tests check_6554fedcb342_38 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第二十三条（节选）　预算草案应当符合下列要求：（一）一般公共预算草案应当列示预算收支情况表、转移支付预算表、基本建设支出表、政府债务情况表等，说明收支预算安排及转移支付绩效目标情况；（二）政府性基金预算草案应当按基金项目分别编列、分别说明。
清单义务适用
-/
def check_9b22b1f1488f_23 : Rule := ⟨.duty, "预算草案应当符合下列要求：", ["一般公共预算草案应当列示预算收支情况表、转移支付预算表、基本建设支出表、政府债务情况表等，说明收支预算安排及转移支付绩效目标情况", "政府性基金预算草案应当按基金项目分别编列、分别说明"]⟩
theorem rule_9b22b1f1488f_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_9b22b1f1488f_23.items[k]? = some s) (a : eligible e s) :
    review check_9b22b1f1488f_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9b22b1f1488f_23 e k s h a
example : tests check_9b22b1f1488f_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
