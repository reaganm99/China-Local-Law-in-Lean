import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第四十六条（节选）　保护责任人应当履行以下保护责任：（一）按照保护图则和有关技术标准对历史建筑、传统风貌建筑进行日常维护和修缮，防渗防潮防蛀，保持建筑的外部造型、风貌特征，保持整洁美观；（二）保障建筑物结构安全，确保消防、防灾等设施、设备的正常使用，发现险情及时采取排险措施，并向县（市、区）住房城乡建设主管部门或者应急管理主管部门、消防救援机构报告；（三）转让、出租、出借建筑物时，告知受让人、承租人、借用人对建筑物的保护责任；（四）按照保护图则的要求合法合理地使用、利用；（五）法律、法规规定的其他保护责任。
清单义务适用
-/
def check_3fcc33cad437_46 : Rule := ⟨.duty, "保护责任人应当履行以下保护责任：", ["按照保护图则和有关技术标准对历史建筑、传统风貌建筑进行日常维护和修缮，防渗防潮防蛀，保持建筑的外部造型、风貌特征，保持整洁美观", "保障建筑物结构安全，确保消防、防灾等设施、设备的正常使用，发现险情及时采取排险措施，并向县（市、区）住房城乡建设主管部门或者应急管理主管部门、消防救援机构报告", "转让、出租、出借建筑物时，告知受让人、承租人、借用人对建筑物的保护责任", "按照保护图则的要求合法合理地使用、利用", "法律、法规规定的其他保护责任"]⟩
theorem rule_3fcc33cad437_46 (e : Evidence) (k : Nat) (s : String)
    (h : check_3fcc33cad437_46.items[k]? = some s) (a : eligible e s) :
    review check_3fcc33cad437_46 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3fcc33cad437_46 e k s h a
example : tests check_3fcc33cad437_46 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第五十六条（节选）　排放油烟的餐饮服务业经营者和单位食堂应当遵守以下规定：（一）按照规定安装油烟净化等污染防治设施，并保持正常使用；（二）不得在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目；（三）采取有效措施，使油烟污染物达标排放，并防止对附近居民的正常生活环境造成污染。
清单义务适用
-/
def check_f51297b3b9c9_56 : Rule := ⟨.duty, "排放油烟的餐饮服务业经营者和单位食堂应当遵守以下规定：", ["按照规定安装油烟净化等污染防治设施，并保持正常使用", "不得在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目", "采取有效措施，使油烟污染物达标排放，并防止对附近居民的正常生活环境造成污染"]⟩
theorem rule_f51297b3b9c9_56 (e : Evidence) (k : Nat) (s : String)
    (h : check_f51297b3b9c9_56.items[k]? = some s) (a : eligible e s) :
    review check_f51297b3b9c9_56 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f51297b3b9c9_56 e k s h a
example : tests check_f51297b3b9c9_56 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第三十五条（节选）　户外广告设施、招牌的设置人应当承担下列日常维护责任：（一）保持户外广告设施、招牌整洁、完好、美观，出现破损、倾斜、残缺或者污损、严重褪色等情形的，及时进行维修、更新；（二）以霓虹灯、电子显示装置、灯箱等形式设置的设施，保持功能正常、显示完整，画面、图案、文字等残缺或者显示异常的应当及时进行维修、更换；（三）配置夜间照明设施的，保持照明功能完好；（四）达到设计使用年限的，及时进行更换；（五）法律、法规规定的其他日常维护责任。
清单义务适用
-/
def check_6686af0e959d_35 : Rule := ⟨.duty, "户外广告设施、招牌的设置人应当承担下列日常维护责任：", ["保持户外广告设施、招牌整洁、完好、美观，出现破损、倾斜、残缺或者污损、严重褪色等情形的，及时进行维修、更新", "以霓虹灯、电子显示装置、灯箱等形式设置的设施，保持功能正常、显示完整，画面、图案、文字等残缺或者显示异常的应当及时进行维修、更换", "配置夜间照明设施的，保持照明功能完好", "达到设计使用年限的，及时进行更换", "法律、法规规定的其他日常维护责任"]⟩
theorem rule_6686af0e959d_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_6686af0e959d_35.items[k]? = some s) (a : eligible e s) :
    review check_6686af0e959d_35 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6686af0e959d_35 e k s h a
example : tests check_6686af0e959d_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第三十三条（节选）　市、县（市、区）精神文明建设工作机构具体负责文明行为促进工作的规划、指导和监督，履行以下职责：（一）拟定文明行为促进工作相关规划和计划；（二）指导、协调相关单位开展文明行为促进工作；（三）督促、检查文明行为促进工作落实情况；（四）督导相关单位受理并按照规定办理有关建议、投诉；（五）指导、协调新闻媒体开展文明行为促进工作新闻宣传和舆论监督；（六）按照有关规定评选表彰在文明行为促进工作中表现突出的单位和个人；（七）其他有关文明行为促进工作。
清单职责适用
-/
def check_fe26c23acc48_33 : Rule := ⟨.responsibility, "市、县（市、区）精神文明建设工作机构具体负责文明行为促进工作的规划、指导和监督，履行以下职责：", ["拟定文明行为促进工作相关规划和计划", "指导、协调相关单位开展文明行为促进工作", "督促、检查文明行为促进工作落实情况", "督导相关单位受理并按照规定办理有关建议、投诉", "指导、协调新闻媒体开展文明行为促进工作新闻宣传和舆论监督", "按照有关规定评选表彰在文明行为促进工作中表现突出的单位和个人", "其他有关文明行为促进工作"]⟩
theorem rule_fe26c23acc48_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_fe26c23acc48_33.items[k]? = some s) (a : eligible e s) :
    review check_fe26c23acc48_33 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_fe26c23acc48_33 e k s h a
example : tests check_fe26c23acc48_33 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第十八条（节选）　不可移动文物保护管理责任人有权依法合理利用不可移动文物，享有相关权益，并履行下列责任：（一）负责不可移动文物的日常巡查、保养、维护；（二）采取防火、防盗、防损毁等安全措施；（三）未依法履行审批程序，不得擅自改变不可移动文物的建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰，改建、添建或者拆除与不可移动文物相关的建筑物以及其他设施，改变不可移动文物的用途；（四）发现危害不可移动文物安全的险情，立即采取救护措施并向所在地文物主管部门报告；（五）配合有关部门进行监督检查、维修保养和宣传教育；（六）履行法律、法规规定的其他保护管理责任。
清单职责适用
-/
def check_306def16cd77_18 : Rule := ⟨.responsibility, "不可移动文物保护管理责任人有权依法合理利用不可移动文物，享有相关权益，并履行下列责任：", ["负责不可移动文物的日常巡查、保养、维护", "采取防火、防盗、防损毁等安全措施", "未依法履行审批程序，不得擅自改变不可移动文物的建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰，改建、添建或者拆除与不可移动文物相关的建筑物以及其他设施，改变不可移动文物的用途", "发现危害不可移动文物安全的险情，立即采取救护措施并向所在地文物主管部门报告", "配合有关部门进行监督检查、维修保养和宣传教育", "履行法律、法规规定的其他保护管理责任"]⟩
theorem rule_306def16cd77_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_306def16cd77_18.items[k]? = some s) (a : eligible e s) :
    review check_306def16cd77_18 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_306def16cd77_18 e k s h a
example : tests check_306def16cd77_18 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第五十七条（节选）　市人民政府住房城乡建设主管部门履行下列职责：（一）贯彻执行物业管理相关法律、法规和政策；（二）制定本市物业管理相关政策并组织实施；（三）制定物业服务相关标准、临时管理规约或者管理规约、业主大会议事规则、物业服务合同以及承接查验协议等的示范文本；（四）指导和监督县（市、区）人民政府住房城乡建设主管部门开展物业服务监督管理工作；（五）指导和监督本市专项维修资金的筹集、管理和使用；（六）建立业主委员会委员、物业管理委员会委员培训制度；（七）建立全市统一的物业服务信用信息、业主电子共同决策等信息系统，供物业管理各方免费使用；（八）指导行业协会制定和实施自律性规范；（九）依法履行物业服务其他监督管理职责。
清单职责适用
-/
def check_1d5ed61d42c6_57 : Rule := ⟨.responsibility, "市人民政府住房城乡建设主管部门履行下列职责：", ["贯彻执行物业管理相关法律、法规和政策", "制定本市物业管理相关政策并组织实施", "制定物业服务相关标准、临时管理规约或者管理规约、业主大会议事规则、物业服务合同以及承接查验协议等的示范文本", "指导和监督县（市、区）人民政府住房城乡建设主管部门开展物业服务监督管理工作", "指导和监督本市专项维修资金的筹集、管理和使用", "建立业主委员会委员、物业管理委员会委员培训制度", "建立全市统一的物业服务信用信息、业主电子共同决策等信息系统，供物业管理各方免费使用", "指导行业协会制定和实施自律性规范", "依法履行物业服务其他监督管理职责"]⟩
theorem rule_1d5ed61d42c6_57 (e : Evidence) (k : Nat) (s : String)
    (h : check_1d5ed61d42c6_57.items[k]? = some s) (a : eligible e s) :
    review check_1d5ed61d42c6_57 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_1d5ed61d42c6_57 e k s h a
example : tests check_1d5ed61d42c6_57 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第五十八条（节选）　市、县（市、区）人民政府住房城乡建设主管部门应当加强以下工作：（一）对物业服务人执行物业服务技术标准、服务规范和相关规定的情况进行监督检查，记入物业服务人信用档案，进行信用评价；（二）建立与不动产登记部门的信息共享机制。
清单义务适用
-/
def check_1d5ed61d42c6_58 : Rule := ⟨.duty, "市、县（市、区）人民政府住房城乡建设主管部门应当加强以下工作：", ["对物业服务人执行物业服务技术标准、服务规范和相关规定的情况进行监督检查，记入物业服务人信用档案，进行信用评价", "建立与不动产登记部门的信息共享机制"]⟩
theorem rule_1d5ed61d42c6_58 (e : Evidence) (k : Nat) (s : String)
    (h : check_1d5ed61d42c6_58.items[k]? = some s) (a : eligible e s) :
    review check_1d5ed61d42c6_58 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1d5ed61d42c6_58 e k s h a
example : tests check_1d5ed61d42c6_58 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第十四条（节选）　运输建筑垃圾的车辆应当遵守以下规定：（一）在驾驶室顶部、车厢后部、侧面喷涂放大车牌号，并保持完整清晰；（二）安装并正确使用密闭装置；（三）安装并按照规定使用行驶记录仪；（四）随车携带建筑垃圾处置核准文件、市区通行证。
清单义务适用
-/
def check_c558358b5288_14 : Rule := ⟨.duty, "运输建筑垃圾的车辆应当遵守以下规定：", ["在驾驶室顶部、车厢后部、侧面喷涂放大车牌号，并保持完整清晰", "安装并正确使用密闭装置", "安装并按照规定使用行驶记录仪", "随车携带建筑垃圾处置核准文件、市区通行证"]⟩
theorem rule_c558358b5288_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_c558358b5288_14.items[k]? = some s) (a : eligible e s) :
    review check_c558358b5288_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c558358b5288_14 e k s h a
example : tests check_c558358b5288_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
