import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第三十条（节选）　市、旗区人民政府文物行政部门或者其他行政执法部门依法实施监督检查，可以采取下列措施：（一）进入现场进行检查；（二）查阅、复制有关文件资料，询问有关人员，对可能被转移、销毁或者篡改的文件资料予以封存；（三）查封与破坏文物活动有关的场所和破坏损毁文物的工具、设备，扣押财物；（四）责令行为人停止侵害不可移动文物的行为。
清单许可适用
-/
def check_d45f46b5e009_30 : Rule := ⟨.option, "市、旗区人民政府文物行政部门或者其他行政执法部门依法实施监督检查，可以采取下列措施：", ["进入现场进行检查", "查阅、复制有关文件资料，询问有关人员，对可能被转移、销毁或者篡改的文件资料予以封存", "查封与破坏文物活动有关的场所和破坏损毁文物的工具、设备，扣押财物", "责令行为人停止侵害不可移动文物的行为"]⟩
theorem rule_d45f46b5e009_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_d45f46b5e009_30.items[k]? = some s) (a : eligible e s) :
    review check_d45f46b5e009_30 e (k+1) = resolve .option (e.acted s) :=
  applicable check_d45f46b5e009_30 e k s h a
example : tests check_d45f46b5e009_30 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第五条（节选）　制定地方性法规应当遵循以下指导思想和原则：（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家；（二）坚持以铸牢中华民族共同体意识为工作主线，全面推进中华民族共有精神家园建设，推动各民族共同走向社会主义现代化，促进各民族交往交流交融，提升民族事务治理体系和治理能力现代化水平；（三）坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，推动鄂尔多斯高质量发展，保障以中国式现代化全面推进中华民族伟大复兴；（四）符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；（五）坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义。
清单义务适用
-/
def check_9a8ce6c14dde_5 : Rule := ⟨.duty, "制定地方性法规应当遵循以下指导思想和原则：", ["坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家", "坚持以铸牢中华民族共同体意识为工作主线，全面推进中华民族共有精神家园建设，推动各民族共同走向社会主义现代化，促进各民族交往交流交融，提升民族事务治理体系和治理能力现代化水平", "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，推动鄂尔多斯高质量发展，保障以中国式现代化全面推进中华民族伟大复兴", "符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威", "坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义"]⟩
theorem rule_9a8ce6c14dde_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_9a8ce6c14dde_5.items[k]? = some s) (a : eligible e s) :
    review check_9a8ce6c14dde_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9a8ce6c14dde_5 e k s h a
example : tests check_9a8ce6c14dde_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文节选
第十七条（节选）　个人申请养犬登记，应当具备下列条件：（一）具有完全民事行为能力；（二）具有本市常住户口或者居住证；（三）有固定且独户居住的住所或者场地；（四）无遗弃犬只的记录；（五）三年内无因养犬违法行为被强制收容犬只或者受到三次以上行政处罚的记录；（六）法律、法规规定的其他条件。
清单义务适用
-/
def check_aa6199ec458d_17 : Rule := ⟨.duty, "个人申请养犬登记，应当具备下列条件：", ["具有完全民事行为能力", "具有本市常住户口或者居住证", "有固定且独户居住的住所或者场地", "无遗弃犬只的记录", "三年内无因养犬违法行为被强制收容犬只或者受到三次以上行政处罚的记录", "法律、法规规定的其他条件"]⟩
theorem rule_aa6199ec458d_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_aa6199ec458d_17.items[k]? = some s) (a : eligible e s) :
    review check_aa6199ec458d_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_aa6199ec458d_17 e k s h a
example : tests check_aa6199ec458d_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第三十九条（节选）　村容镇貌应当符合以下要求：（一）苏木乡镇、嘎查村临街、迎路建筑应当与周围景观环境相协调，建筑立面应当相对统一，保持干净整洁，破损墙体及时维修；（二）加强集贸市场管理，合理设置垃圾收集容器，保持环境清洁；（三）施工现场应当封闭管理，安全围挡应当坚固美观；（四）新建镇区道路和村内道路时，应当保证雨水排放，同步建设各类管网和路灯等设施，或者预留建设空间。
清单义务适用
-/
def check_1a31f5ffe9b1_39 : Rule := ⟨.duty, "村容镇貌应当符合以下要求：", ["苏木乡镇、嘎查村临街、迎路建筑应当与周围景观环境相协调，建筑立面应当相对统一，保持干净整洁，破损墙体及时维修", "加强集贸市场管理，合理设置垃圾收集容器，保持环境清洁", "施工现场应当封闭管理，安全围挡应当坚固美观", "新建镇区道路和村内道路时，应当保证雨水排放，同步建设各类管网和路灯等设施，或者预留建设空间"]⟩
theorem rule_1a31f5ffe9b1_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_1a31f5ffe9b1_39.items[k]? = some s) (a : eligible e s) :
    review check_1a31f5ffe9b1_39 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1a31f5ffe9b1_39 e k s h a
example : tests check_1a31f5ffe9b1_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第四十四条（节选）　运输煤炭的主要交通道路保洁应当遵守以下规定：（一）组建或者委托专业的清扫队伍；（二）推行清洁动力机械化湿式清扫等低尘作业方式；（三）科学绿化、硬化道路两侧、路肩和中间分隔带；（四）及时修补破损道路；（五）及时清运道路积土、垃圾和其他遗撒物；（六）法律、法规的其他规定。
清单义务适用
-/
def check_b092dfed780c_44 : Rule := ⟨.duty, "运输煤炭的主要交通道路保洁应当遵守以下规定：", ["组建或者委托专业的清扫队伍", "推行清洁动力机械化湿式清扫等低尘作业方式", "科学绿化、硬化道路两侧、路肩和中间分隔带", "及时修补破损道路", "及时清运道路积土、垃圾和其他遗撒物", "法律、法规的其他规定"]⟩
theorem rule_b092dfed780c_44 (e : Evidence) (k : Nat) (s : String)
    (h : check_b092dfed780c_44.items[k]? = some s) (a : eligible e s) :
    review check_b092dfed780c_44 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b092dfed780c_44 e k s h a
example : tests check_b092dfed780c_44 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第十七条（节选）　业主、物业使用人应当履行下列消防安全义务：（一）遵守防火安全公约，执行业主大会和业主大会授权业主委员会作出的有关消防安全管理的决定；（二）学习掌握基本防火、报警、灭火和逃生、救生方法；（三）安全用火、用电、用油、用气，做好房屋、设施设备的消防安全工作，及时排查、消除安全隐患；（四）遵守住宅装饰装修消防安全有关规定；（五）配合、支持嘎查、村（居）民委员会和物业服务人或者业主自行管理机构的消防安全管理；（六）法律、法规规定的其他消防安全义务。
清单义务适用
-/
def check_15495d608bd7_17 : Rule := ⟨.duty, "业主、物业使用人应当履行下列消防安全义务：", ["遵守防火安全公约，执行业主大会和业主大会授权业主委员会作出的有关消防安全管理的决定", "学习掌握基本防火、报警、灭火和逃生、救生方法", "安全用火、用电、用油、用气，做好房屋、设施设备的消防安全工作，及时排查、消除安全隐患", "遵守住宅装饰装修消防安全有关规定", "配合、支持嘎查、村（居）民委员会和物业服务人或者业主自行管理机构的消防安全管理", "法律、法规规定的其他消防安全义务"]⟩
theorem rule_15495d608bd7_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_15495d608bd7_17.items[k]? = some s) (a : eligible e s) :
    review check_15495d608bd7_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_15495d608bd7_17 e k s h a
example : tests check_15495d608bd7_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第二十九条（节选）　市、旗区精神文明建设工作机构具体负责文明行为促进工作，履行以下职责：（一）拟定文明行为促进工作相关规划和计划；（二）指导、协调相关单位开展文明行为促进工作；（三）督促、检查文明行为促进工作落实情况；（四）督导相关单位受理并按照规定办理有关建议、投诉；（五）指导、协调新闻媒体开展文明行为促进工作宣传和舆论监督；（六）其他有关文明行为促进工作。
清单职责适用
-/
def check_23258f84f155_29 : Rule := ⟨.responsibility, "市、旗区精神文明建设工作机构具体负责文明行为促进工作，履行以下职责：", ["拟定文明行为促进工作相关规划和计划", "指导、协调相关单位开展文明行为促进工作", "督促、检查文明行为促进工作落实情况", "督导相关单位受理并按照规定办理有关建议、投诉", "指导、协调新闻媒体开展文明行为促进工作宣传和舆论监督", "其他有关文明行为促进工作"]⟩
theorem rule_23258f84f155_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_23258f84f155_29.items[k]? = some s) (a : eligible e s) :
    review check_23258f84f155_29 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_23258f84f155_29 e k s h a
example : tests check_23258f84f155_29 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第二十八条（节选）　智能网联汽车商业化运营的主体，除具备国家规定的道路测试、示范应用的主体的相应条件外，还应当符合以下条件：（一）具备相应的道路运输经营资质和条件，或者与具备相应道路运输经营资质的企业合作；（二）具备与经营业务相适应并经检测合格的车辆；（三）具有相对固定的运营线路和运营时段；（四）具有健全的安全管理制度；（五）法律、法规规定的其他条件。
清单义务适用
-/
def check_f34818534d4b_28 : Rule := ⟨.duty, "智能网联汽车商业化运营的主体，除具备国家规定的道路测试、示范应用的主体的相应条件外，还应当符合以下条件：", ["具备相应的道路运输经营资质和条件，或者与具备相应道路运输经营资质的企业合作", "具备与经营业务相适应并经检测合格的车辆", "具有相对固定的运营线路和运营时段", "具有健全的安全管理制度", "法律、法规规定的其他条件"]⟩
theorem rule_f34818534d4b_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_f34818534d4b_28.items[k]? = some s) (a : eligible e s) :
    review check_f34818534d4b_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f34818534d4b_28 e k s h a
example : tests check_f34818534d4b_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第三十条（节选）　对于已经在国内其他地区取得道路测试、示范应用、商业化运营安全性自我声明确认结果的智能网联汽车，申请在本市开展道路测试、示范应用、商业化运营的，应当符合以下条件：（一）车型、自动驾驶系统以及系统配置与本地申请车辆完全一致；（二）在本市进行相同或者类似功能道路测试、示范应用、商业化运营。
清单义务适用
-/
def check_f34818534d4b_30 : Rule := ⟨.duty, "对于已经在国内其他地区取得道路测试、示范应用、商业化运营安全性自我声明确认结果的智能网联汽车，申请在本市开展道路测试、示范应用、商业化运营的，应当符合以下条件：", ["车型、自动驾驶系统以及系统配置与本地申请车辆完全一致", "在本市进行相同或者类似功能道路测试、示范应用、商业化运营"]⟩
theorem rule_f34818534d4b_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_f34818534d4b_30.items[k]? = some s) (a : eligible e s) :
    review check_f34818534d4b_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f34818534d4b_30 e k s h a
example : tests check_f34818534d4b_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第十七条（节选）　物业服务人承担住宅小区电梯使用管理安全责任的，除履行第十六条规定的职责外，还应当遵守下列规定：（一）在物业服务合同中应当约定电梯安全使用管理方面的权利、义务和责任；（二）物业服务费中的电梯运行费用应当单独立账、专款专用。
清单义务适用
-/
def check_7071c553e9c2_17 : Rule := ⟨.duty, "物业服务人承担住宅小区电梯使用管理安全责任的，除履行第十六条规定的职责外，还应当遵守下列规定：", ["在物业服务合同中应当约定电梯安全使用管理方面的权利、义务和责任", "物业服务费中的电梯运行费用应当单独立账、专款专用"]⟩
theorem rule_7071c553e9c2_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_7071c553e9c2_17.items[k]? = some s) (a : eligible e s) :
    review check_7071c553e9c2_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7071c553e9c2_17 e k s h a
example : tests check_7071c553e9c2_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第二十一条（节选）　采矿权人生产建设活动应当采取下列措施防治水土流失：（一）控制和减少对原地貌、地表植被、水系的扰动和损毁，保护原地表植被、表土以及结皮层、沙壳与地衣等；（二）开挖、填筑、排弃的场地应当采取拦挡、护坡、截（排）水等防护措施；（三）土建施工过程中应当采取苫盖、拦挡等水土保持临时防护措施；（四）其他水土流失防治措施。
清单义务适用
-/
def check_4a2dd4f781f3_21 : Rule := ⟨.duty, "采矿权人生产建设活动应当采取下列措施防治水土流失：", ["控制和减少对原地貌、地表植被、水系的扰动和损毁，保护原地表植被、表土以及结皮层、沙壳与地衣等", "开挖、填筑、排弃的场地应当采取拦挡、护坡、截（排）水等防护措施", "土建施工过程中应当采取苫盖、拦挡等水土保持临时防护措施", "其他水土流失防治措施"]⟩
theorem rule_4a2dd4f781f3_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_4a2dd4f781f3_21.items[k]? = some s) (a : eligible e s) :
    review check_4a2dd4f781f3_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4a2dd4f781f3_21 e k s h a
example : tests check_4a2dd4f781f3_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
