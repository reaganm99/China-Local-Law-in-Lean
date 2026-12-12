import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第十六条（节选）　主席团常务主席行使下列职权：（一）召集并主持主席团会议；（二）可以对会议的有关事项向主席团提出建议；（三）可以就议案和有关报告的重大问题听取各代表团的审议意见并进行讨论，也可以就重大的专门性问题，召集代表团推选的有关代表进行讨论；（四）其他需要由主席团常务主席讨论、决定的事项。
清单职权适用
-/
def check_f5f90def05f0_16 : Rule := ⟨.power, "主席团常务主席行使下列职权：", ["召集并主持主席团会议", "可以对会议的有关事项向主席团提出建议", "可以就议案和有关报告的重大问题听取各代表团的审议意见并进行讨论，也可以就重大的专门性问题，召集代表团推选的有关代表进行讨论", "其他需要由主席团常务主席讨论、决定的事项"]⟩
theorem rule_f5f90def05f0_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_f5f90def05f0_16.items[k]? = some s) (a : eligible e s) :
    review check_f5f90def05f0_16 e (k+1) = resolve .power (e.acted s) :=
  applicable check_f5f90def05f0_16 e k s h a
example : tests check_f5f90def05f0_16 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第十七条（节选）　人防工程设施的维护必须达到下列标准：（一）工程结构保持完好；（二）工程内部整洁，无积水、无淤泥、无垃圾、无污染，铁木部件无锈蚀、腐烂、损坏；（三）通风、给排水、供电、通信等系统性能良好；（四）防护门、密闭门性能良好；（五）工程口部畅通，孔口伪装设施完好。
清单义务适用
-/
def check_905357760079_17 : Rule := ⟨.duty, "人防工程设施的维护必须达到下列标准：", ["工程结构保持完好", "工程内部整洁，无积水、无淤泥、无垃圾、无污染，铁木部件无锈蚀、腐烂、损坏", "通风、给排水、供电、通信等系统性能良好", "防护门、密闭门性能良好", "工程口部畅通，孔口伪装设施完好"]⟩
theorem rule_905357760079_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_905357760079_17.items[k]? = some s) (a : eligible e s) :
    review check_905357760079_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_905357760079_17 e k s h a
example : tests check_905357760079_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第三十一条（节选）　申请变更登记，应当提交下列证件、资料：（一）房屋权属证书；（二）证明与变更相关的合同、政府或者政府有关部门的批准文件、行政决定等资料；（三）法律、法规规定的其他资料。
清单义务适用
-/
def check_eb81c31c59b4_31 : Rule := ⟨.duty, "申请变更登记，应当提交下列证件、资料：", ["房屋权属证书", "证明与变更相关的合同、政府或者政府有关部门的批准文件、行政决定等资料", "法律、法规规定的其他资料"]⟩
theorem rule_eb81c31c59b4_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_eb81c31c59b4_31.items[k]? = some s) (a : eligible e s) :
    review check_eb81c31c59b4_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_eb81c31c59b4_31 e k s h a
example : tests check_eb81c31c59b4_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第三十三条（节选）　申请房屋他项权利登记，应当提交下列证件、资料：（一）房屋权属证书；（二）土地使用权证书；（三）抵押合同或者典当合同；（四）法律、法规规定的其他资料。
清单义务适用
-/
def check_eb81c31c59b4_33 : Rule := ⟨.duty, "申请房屋他项权利登记，应当提交下列证件、资料：", ["房屋权属证书", "土地使用权证书", "抵押合同或者典当合同", "法律、法规规定的其他资料"]⟩
theorem rule_eb81c31c59b4_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_eb81c31c59b4_33.items[k]? = some s) (a : eligible e s) :
    review check_eb81c31c59b4_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_eb81c31c59b4_33 e k s h a
example : tests check_eb81c31c59b4_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第三十三条（节选）　在封山禁牧区域内禁止下列活动：（一）放养牛、马、羊等牲畜；（二）擅自移动、损毁封山禁牧标志、设施。
清单禁止适用
-/
def check_ccb04b3dc651_33 : Rule := ⟨.prohibition, "在封山禁牧区域内禁止下列活动：", ["放养牛、马、羊等牲畜", "擅自移动、损毁封山禁牧标志、设施"]⟩
theorem rule_ccb04b3dc651_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_ccb04b3dc651_33.items[k]? = some s) (a : eligible e s) :
    review check_ccb04b3dc651_33 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_ccb04b3dc651_33 e k s h a
example : tests check_ccb04b3dc651_33 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第二十条（节选）　经业主、业主大会同意，业主委员会代表业主行使权利，并履行下列职责：（一）执行业主大会的决定；（二）召集业主大会定期会议和临时会议；（三）按照业主大会的决定定期以书面形式，向业主、业主大会通报物业服务情况和业主大会、业主委员会活动经费使用情况；（四）受业主、业主大会委托，通过招投标或者其他方式选聘物业服务企业，并与选聘的物业服务企业签订物业服务合同；（五）了解业主、物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同；（六）组织实施业主自行管理物业工作；（七）监督管理规约的实施；（八）业主大会赋予的其他职责。
清单职责适用
-/
def check_eb7a7c354e0f_20 : Rule := ⟨.responsibility, "经业主、业主大会同意，业主委员会代表业主行使权利，并履行下列职责：", ["执行业主大会的决定", "召集业主大会定期会议和临时会议", "按照业主大会的决定定期以书面形式，向业主、业主大会通报物业服务情况和业主大会、业主委员会活动经费使用情况", "受业主、业主大会委托，通过招投标或者其他方式选聘物业服务企业，并与选聘的物业服务企业签订物业服务合同", "了解业主、物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同", "组织实施业主自行管理物业工作", "监督管理规约的实施", "业主大会赋予的其他职责"]⟩
theorem rule_eb7a7c354e0f_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_eb7a7c354e0f_20.items[k]? = some s) (a : eligible e s) :
    review check_eb7a7c354e0f_20 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_eb7a7c354e0f_20 e k s h a
example : tests check_eb7a7c354e0f_20 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第五十条（节选）　业主或者业主大会共同决定自行管理物业项目的，业主、业主委员会应当做好下列工作：（一）组织物业管理区域内（含楼道）环境卫生清扫保洁工作；（二）维护物业管理区域环境秩序和绿化养护；（三）负责房屋及自行管理区域内道路、方砖等共用设施设备的养护和维修；（四）负责接待业主、物业使用人报修，受理业主投诉和服务费用的收缴、管理、使用。
清单义务适用
-/
def check_eb7a7c354e0f_50 : Rule := ⟨.duty, "业主或者业主大会共同决定自行管理物业项目的，业主、业主委员会应当做好下列工作：", ["组织物业管理区域内（含楼道）环境卫生清扫保洁工作", "维护物业管理区域环境秩序和绿化养护", "负责房屋及自行管理区域内道路、方砖等共用设施设备的养护和维修", "负责接待业主、物业使用人报修，受理业主投诉和服务费用的收缴、管理、使用"]⟩
theorem rule_eb7a7c354e0f_50 (e : Evidence) (k : Nat) (s : String)
    (h : check_eb7a7c354e0f_50.items[k]? = some s) (a : eligible e s) :
    review check_eb7a7c354e0f_50 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_eb7a7c354e0f_50 e k s h a
example : tests check_eb7a7c354e0f_50 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
