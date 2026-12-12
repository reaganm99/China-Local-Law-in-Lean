import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第十一条（节选）　登记建档时，养犬人应当提供以下资料：（一）养犬人的姓名或者养犬单位名称、联系方式、证件种类和号码、固定住所或者场所地址、房产证明或者房屋租赁证明；（二）犬只的品种、出生日期、主要体貌特征和犬只站立侧面全身彩色照片；（三）动物诊疗机构出具的免疫证明。
清单义务适用
-/
def check_f7977615917f_11 : Rule := ⟨.duty, "登记建档时，养犬人应当提供以下资料：", ["养犬人的姓名或者养犬单位名称、联系方式、证件种类和号码、固定住所或者场所地址、房产证明或者房屋租赁证明", "犬只的品种、出生日期、主要体貌特征和犬只站立侧面全身彩色照片", "动物诊疗机构出具的免疫证明"]⟩
theorem rule_f7977615917f_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_f7977615917f_11.items[k]? = some s) (a : eligible e s) :
    review check_f7977615917f_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f7977615917f_11 e k s h a
example : tests check_f7977615917f_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文节选
第十二条（节选）　市城市管理综合执法部门应当履行下列装修垃圾管理职责：（一）制定装修垃圾投放、清运规范；（二）合理布局装修垃圾投放点或者移动式收集箱；（三）统筹推进装修垃圾清运信息平台的建设和运营，指导建筑垃圾运输单位、综合利用场所运营单位等通过清运信息平台开展经营，提供预约清运等服务。
清单义务适用
-/
def check_cc5fd54fd3b5_12 : Rule := ⟨.duty, "市城市管理综合执法部门应当履行下列装修垃圾管理职责：", ["制定装修垃圾投放、清运规范", "合理布局装修垃圾投放点或者移动式收集箱", "统筹推进装修垃圾清运信息平台的建设和运营，指导建筑垃圾运输单位、综合利用场所运营单位等通过清运信息平台开展经营，提供预约清运等服务"]⟩
theorem rule_cc5fd54fd3b5_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_cc5fd54fd3b5_12.items[k]? = some s) (a : eligible e s) :
    review check_cc5fd54fd3b5_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cc5fd54fd3b5_12 e k s h a
example : tests check_cc5fd54fd3b5_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文节选
第三十一条（节选）　市城市管理综合执法部门应当向社会公开以下信息并及时更新：（一）装修垃圾投放点、移动式收集箱布局信息；（二）建筑垃圾运输单位信息；（三）建筑垃圾消纳场、综合利用场所的经营状态和消纳、综合利用限额等信息；（四）其他建筑垃圾监督管理和服务信息。
清单义务适用
-/
def check_cc5fd54fd3b5_31 : Rule := ⟨.duty, "市城市管理综合执法部门应当向社会公开以下信息并及时更新：", ["装修垃圾投放点、移动式收集箱布局信息", "建筑垃圾运输单位信息", "建筑垃圾消纳场、综合利用场所的经营状态和消纳、综合利用限额等信息", "其他建筑垃圾监督管理和服务信息"]⟩
theorem rule_cc5fd54fd3b5_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_cc5fd54fd3b5_31.items[k]? = some s) (a : eligible e s) :
    review check_cc5fd54fd3b5_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cc5fd54fd3b5_31 e k s h a
example : tests check_cc5fd54fd3b5_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第十五条（节选）　申请大型户外广告设施设置许可，应当向城市管理综合执法部门提交下列资料：（一）申请表；（二）广告设施载体权属证明材料或者其他合法有效的主体资格证明；（三）受委托施工单位的资质证明材料；（四）户外广告设施及载体安全性证明材料。
清单义务适用
-/
def check_4e484efeb2e1_15 : Rule := ⟨.duty, "申请大型户外广告设施设置许可，应当向城市管理综合执法部门提交下列资料：", ["申请表", "广告设施载体权属证明材料或者其他合法有效的主体资格证明", "受委托施工单位的资质证明材料", "户外广告设施及载体安全性证明材料"]⟩
theorem rule_4e484efeb2e1_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_4e484efeb2e1_15.items[k]? = some s) (a : eligible e s) :
    review check_4e484efeb2e1_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4e484efeb2e1_15 e k s h a
example : tests check_4e484efeb2e1_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第三十四条（节选）　城市管理综合执法部门应当履行下列监督检查职责：（一）建立健全户外广告设施和招牌设置监督检查制度；（二）督促设置人履行维护管理、安全保障责任，限期采取有效措施排除安全隐患；（三）其他应当履行的监督检查职责。
清单义务适用
-/
def check_4e484efeb2e1_34 : Rule := ⟨.duty, "城市管理综合执法部门应当履行下列监督检查职责：", ["建立健全户外广告设施和招牌设置监督检查制度", "督促设置人履行维护管理、安全保障责任，限期采取有效措施排除安全隐患", "其他应当履行的监督检查职责"]⟩
theorem rule_4e484efeb2e1_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_4e484efeb2e1_34.items[k]? = some s) (a : eligible e s) :
    review check_4e484efeb2e1_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4e484efeb2e1_34 e k s h a
example : tests check_4e484efeb2e1_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第三十七条（节选）　建设单位在编制建设项目设计方案时，应当明确下列事项：（一）物业管理区域范围；（二）规划设计要点和规划总平面图，其中规划总平面图应当明确标示公共绿地以及物业服务用房（含业主委员会办公用房）、配电房、水泵房、公益性文体设施等公共配套建筑的位置和面积；（三）车位、车库的配置比例、数量、位置以及权属；（四）配套建设环境卫生设施布局、类型、建设规模以及占地面积等相关信息。
清单义务适用
-/
def check_0c0536d35958_37 : Rule := ⟨.duty, "建设单位在编制建设项目设计方案时，应当明确下列事项：", ["物业管理区域范围", "规划设计要点和规划总平面图，其中规划总平面图应当明确标示公共绿地以及物业服务用房（含业主委员会办公用房）、配电房、水泵房、公益性文体设施等公共配套建筑的位置和面积", "车位、车库的配置比例、数量、位置以及权属", "配套建设环境卫生设施布局、类型、建设规模以及占地面积等相关信息"]⟩
theorem rule_0c0536d35958_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_0c0536d35958_37.items[k]? = some s) (a : eligible e s) :
    review check_0c0536d35958_37 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0c0536d35958_37 e k s h a
example : tests check_0c0536d35958_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第九条（节选）　零散工业废水产生单位应当做好以下管理工作：（一）建立零散工业废水产生、收集、储存和转移的管理制度；（二）确定零散工业废水负责岗位和负责工作人员；（三）检查设备运行情况，及时排查零散工业废水污染风险；（四）建立零散工业废水管理台账，如实在零散工业废水管理系统记录生产性日用水量，以及零散工业废水的种类、日产生量、储存量、转移量和转移时间等数据。
清单义务适用
-/
def check_5075cc15ef91_9 : Rule := ⟨.duty, "零散工业废水产生单位应当做好以下管理工作：", ["建立零散工业废水产生、收集、储存和转移的管理制度", "确定零散工业废水负责岗位和负责工作人员", "检查设备运行情况，及时排查零散工业废水污染风险", "建立零散工业废水管理台账，如实在零散工业废水管理系统记录生产性日用水量，以及零散工业废水的种类、日产生量、储存量、转移量和转移时间等数据"]⟩
theorem rule_5075cc15ef91_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_5075cc15ef91_9.items[k]? = some s) (a : eligible e s) :
    review check_5075cc15ef91_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5075cc15ef91_9 e k s h a
example : tests check_5075cc15ef91_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第十四条（节选）　零散工业废水产生单位禁止实施以下行为：（一）在零散工业废水收集、储存设施内预设暗口或者安装旁通阀门；（二）在地下铺埋偷排暗管或者铺设偷排暗渠；（三）擅自更改、移动零散工业废水收集、储存设施的位置；（四）将全部或者部分零散工业废水未经转移处理直接排放；（五）法律、法规规定的其他违法行为。
清单禁止适用
-/
def check_5075cc15ef91_14 : Rule := ⟨.prohibition, "零散工业废水产生单位禁止实施以下行为：", ["在零散工业废水收集、储存设施内预设暗口或者安装旁通阀门", "在地下铺埋偷排暗管或者铺设偷排暗渠", "擅自更改、移动零散工业废水收集、储存设施的位置", "将全部或者部分零散工业废水未经转移处理直接排放", "法律、法规规定的其他违法行为"]⟩
theorem rule_5075cc15ef91_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_5075cc15ef91_14.items[k]? = some s) (a : eligible e s) :
    review check_5075cc15ef91_14 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_5075cc15ef91_14 e k s h a
example : tests check_5075cc15ef91_14 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第十六条（节选）　零散工业废水处理单位应当做好以下管理工作：（一）配备环境工程专业或者相关专业中级以上职称，并有三年以上水污染治理经验的技术人员；（二）配备符合本条例要求的零散工业废水运输专用车辆；（三）建立完善的零散工业废水管理制度和业务管理流程；（四）制定符合国家有关规定的突发环境事件应急预案。
清单义务适用
-/
def check_5075cc15ef91_16 : Rule := ⟨.duty, "零散工业废水处理单位应当做好以下管理工作：", ["配备环境工程专业或者相关专业中级以上职称，并有三年以上水污染治理经验的技术人员", "配备符合本条例要求的零散工业废水运输专用车辆", "建立完善的零散工业废水管理制度和业务管理流程", "制定符合国家有关规定的突发环境事件应急预案"]⟩
theorem rule_5075cc15ef91_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_5075cc15ef91_16.items[k]? = some s) (a : eligible e s) :
    review check_5075cc15ef91_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5075cc15ef91_16 e k s h a
example : tests check_5075cc15ef91_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第十一条（节选）　市生态环境部门对饮用水源水质保护工作实施统一监督管理，行使下列职责：（一）组织实施饮用水源水质保护的法律、法规及规章；（二）会同有关部门拟制饮用水源保护区划定方案、饮用水源水质保护规划和水污染防治计划，拟制饮用水源水质污染事故应急预案；（三）组织实施生活污水和水域水污染治理，审定水域的纳污能力；（四）对饮用水源保护区陆域污染源排放污染物进行监督管理；（五）开展饮用水源水质监测工作，定期公布饮用水源水质状况等信息；（六）依法查处污染饮用水源的行为；（七）法律、法规规定的其他职责。
清单职责适用
-/
def check_9e981f3d65a4_11 : Rule := ⟨.responsibility, "市生态环境部门对饮用水源水质保护工作实施统一监督管理，行使下列职责：", ["组织实施饮用水源水质保护的法律、法规及规章", "会同有关部门拟制饮用水源保护区划定方案、饮用水源水质保护规划和水污染防治计划，拟制饮用水源水质污染事故应急预案", "组织实施生活污水和水域水污染治理，审定水域的纳污能力", "对饮用水源保护区陆域污染源排放污染物进行监督管理", "开展饮用水源水质监测工作，定期公布饮用水源水质状况等信息", "依法查处污染饮用水源的行为", "法律、法规规定的其他职责"]⟩
theorem rule_9e981f3d65a4_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_9e981f3d65a4_11.items[k]? = some s) (a : eligible e s) :
    review check_9e981f3d65a4_11 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_9e981f3d65a4_11 e k s h a
example : tests check_9e981f3d65a4_11 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第十二条（节选）　市水务部门协同市生态环境部门开展饮用水源水质污染防治的监督管理工作，行使下列职责：（一）参与全市水功能区的划分，优化全市供水布局；（二）参与水污染防治计划的拟制；（三）组织实施饮用水源保护区内供水设施、排水（雨水）设施的规划、建设与管理工作；（四）参与饮用水源保护区的划定和水源水质监测工作；（五）会同市自然资源、生态环境、农业农村、林业等部门做好饮用水源水质保护有关的水土保持工作；（六）法律、法规规定的其他职责。
清单职责适用
-/
def check_9e981f3d65a4_12 : Rule := ⟨.responsibility, "市水务部门协同市生态环境部门开展饮用水源水质污染防治的监督管理工作，行使下列职责：", ["参与全市水功能区的划分，优化全市供水布局", "参与水污染防治计划的拟制", "组织实施饮用水源保护区内供水设施、排水（雨水）设施的规划、建设与管理工作", "参与饮用水源保护区的划定和水源水质监测工作", "会同市自然资源、生态环境、农业农村、林业等部门做好饮用水源水质保护有关的水土保持工作", "法律、法规规定的其他职责"]⟩
theorem rule_9e981f3d65a4_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_9e981f3d65a4_12.items[k]? = some s) (a : eligible e s) :
    review check_9e981f3d65a4_12 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_9e981f3d65a4_12 e k s h a
example : tests check_9e981f3d65a4_12 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
