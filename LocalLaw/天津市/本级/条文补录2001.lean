import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第七条（节选）　管委会作为在天津滨海高新技术产业开发区履行相应行政管理和公共服务职责的法定机构，负责市人民政府确定的示范区中相关区域的区域开发、产业发展、投资促进、企业服务等工作，履行以下职责：（一）贯彻实施国家和本市发展高新技术产业的法律、法规和有关规定，制定促进区域发展和支持各类主体创新创业的管理规定和政策措施；（二）编制区域经济和社会发展的相关规划并组织实施；（三）建立和完善预算、决算制度，并依法接受监督；（四）根据市人民政府及其职能部门的授权或者委托，依法管理财政、市场监督管理、人力资源和社会保障、有关地域内土地和规划建设等事务；（五）协调有关部门设在区域内派驻机构和分支机构的工作；（六）法律、法规以及市人民政府赋予的其他职责。
清单职责适用
-/
def check_3a3560ea55e1_7 : Rule := ⟨.responsibility, "管委会作为在天津滨海高新技术产业开发区履行相应行政管理和公共服务职责的法定机构，负责市人民政府确定的示范区中相关区域的区域开发、产业发展、投资促进、企业服务等工作，履行以下职责：", ["贯彻实施国家和本市发展高新技术产业的法律、法规和有关规定，制定促进区域发展和支持各类主体创新创业的管理规定和政策措施", "编制区域经济和社会发展的相关规划并组织实施", "建立和完善预算、决算制度，并依法接受监督", "根据市人民政府及其职能部门的授权或者委托，依法管理财政、市场监督管理、人力资源和社会保障、有关地域内土地和规划建设等事务", "协调有关部门设在区域内派驻机构和分支机构的工作", "法律、法规以及市人民政府赋予的其他职责"]⟩
theorem rule_3a3560ea55e1_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_3a3560ea55e1_7.items[k]? = some s) (a : eligible e s) :
    review check_3a3560ea55e1_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_3a3560ea55e1_7 e k s h a
example : tests check_3a3560ea55e1_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第十八条（节选）　执法检查组可以采取下列方式开展执法检查工作：（一）听取汇报；（二）召开座谈会；（三）实地检查；（四）个别走访、暗访；（五）询问；（六）查阅有关材料；（七）第三方评估；（八）问卷调查或者抽查；（九）向社会公开征求意见；（十）其他方式。
清单许可适用
-/
def check_9b878f7b56ad_18 : Rule := ⟨.option, "执法检查组可以采取下列方式开展执法检查工作：", ["听取汇报", "召开座谈会", "实地检查", "个别走访、暗访", "询问", "查阅有关材料", "第三方评估", "问卷调查或者抽查", "向社会公开征求意见", "其他方式"]⟩
theorem rule_9b878f7b56ad_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_9b878f7b56ad_18.items[k]? = some s) (a : eligible e s) :
    review check_9b878f7b56ad_18 e (k+1) = resolve .option (e.acted s) :=
  applicable check_9b878f7b56ad_18 e k s h a
example : tests check_9b878f7b56ad_18 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第七条（节选）　国有企业和国有控股企业职工，通过职工大会或者职工代表大会行使下列权利：（一）听取审议企业生产经营、改组、改制等重大问题以及实行企务公开情况的报告，听取审议企业集体合同履行情况和直接涉及职工切身利益规章制度执行情况的报告，提出意见和建议；（二）讨论、审议有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度或者重大事项；（三）讨论通过集体合同草案和企业改组、改制、破产的职工安置方案；（四）民主评议企业中层以上管理人员，提出评议意见；（五）法律、法规规定职工参与企业民主管理的其他权利。
清单权利适用
-/
def check_4b0d181c5d4e_7 : Rule := ⟨.right, "国有企业和国有控股企业职工，通过职工大会或者职工代表大会行使下列权利：", ["听取审议企业生产经营、改组、改制等重大问题以及实行企务公开情况的报告，听取审议企业集体合同履行情况和直接涉及职工切身利益规章制度执行情况的报告，提出意见和建议", "讨论、审议有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度或者重大事项", "讨论通过集体合同草案和企业改组、改制、破产的职工安置方案", "民主评议企业中层以上管理人员，提出评议意见", "法律、法规规定职工参与企业民主管理的其他权利"]⟩
theorem rule_4b0d181c5d4e_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_4b0d181c5d4e_7.items[k]? = some s) (a : eligible e s) :
    review check_4b0d181c5d4e_7 e (k+1) = resolve .right (e.acted s) :=
  applicable check_4b0d181c5d4e_7 e k s h a
example : tests check_4b0d181c5d4e_7 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第九条（节选）　私营企业、外商投资企业、港澳台商投资企业以及其他民营企业职工，通过职工大会、职工代表大会或者职工民主管理会议行使下列权利：（一）听取企业有关生产经营情况的介绍，提出意见和建议；（二）讨论、审议企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度或者重大事项；（三）听取企业履行集体合同和直接涉及职工切身利益规章制度执行情况的介绍，提出意见和建议；（四）法律、法规规定职工参与企业民主管理的其他权利。
清单权利适用
-/
def check_4b0d181c5d4e_9 : Rule := ⟨.right, "私营企业、外商投资企业、港澳台商投资企业以及其他民营企业职工，通过职工大会、职工代表大会或者职工民主管理会议行使下列权利：", ["听取企业有关生产经营情况的介绍，提出意见和建议", "讨论、审议企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度或者重大事项", "听取企业履行集体合同和直接涉及职工切身利益规章制度执行情况的介绍，提出意见和建议", "法律、法规规定职工参与企业民主管理的其他权利"]⟩
theorem rule_4b0d181c5d4e_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_4b0d181c5d4e_9.items[k]? = some s) (a : eligible e s) :
    review check_4b0d181c5d4e_9 e (k+1) = resolve .right (e.acted s) :=
  applicable check_4b0d181c5d4e_9 e k s h a
example : tests check_4b0d181c5d4e_9 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第四十一条（节选）　禁止下列用电行为：（一）在供电设施上，擅自接线用电；（二）绕越法定用电计量装置直接用电；（三）伪造或者开启法定计量检定机构加封的用电计量装置封印用电；（四）改变法定用电计量装置的计量准确性，使其少计量或者不计量；（五）使用非法充值的电费充值卡用电；（六）擅自增加用电容量、增大计量变比等用电；（七）采用其他方式非法用电。
清单禁止适用
-/
def check_1932c9dd51bc_41 : Rule := ⟨.prohibition, "禁止下列用电行为：", ["在供电设施上，擅自接线用电", "绕越法定用电计量装置直接用电", "伪造或者开启法定计量检定机构加封的用电计量装置封印用电", "改变法定用电计量装置的计量准确性，使其少计量或者不计量", "使用非法充值的电费充值卡用电", "擅自增加用电容量、增大计量变比等用电", "采用其他方式非法用电"]⟩
theorem rule_1932c9dd51bc_41 (e : Evidence) (k : Nat) (s : String)
    (h : check_1932c9dd51bc_41.items[k]? = some s) (a : eligible e s) :
    review check_1932c9dd51bc_41 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_1932c9dd51bc_41 e k s h a
example : tests check_1932c9dd51bc_41 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第六条（节选）　市、区精神文明建设指导机构负责指导、协调、督促、检查、考核本行政区域内精神文明建设工作，履行以下职责：（一）制定精神文明建设规划和政策、措施；（二）指导推动群众性精神文明创建活动；（三）调查研究、协调解决精神文明建设中的重大问题；（四）检查、考核精神文明建设工作落实情况；（五）表彰精神文明建设先进单位、个人，总结推广精神文明建设先进经验；（六）法律法规规定的其他职责。
清单职责适用
-/
def check_11b3d906f18f_6 : Rule := ⟨.responsibility, "市、区精神文明建设指导机构负责指导、协调、督促、检查、考核本行政区域内精神文明建设工作，履行以下职责：", ["制定精神文明建设规划和政策、措施", "指导推动群众性精神文明创建活动", "调查研究、协调解决精神文明建设中的重大问题", "检查、考核精神文明建设工作落实情况", "表彰精神文明建设先进单位、个人，总结推广精神文明建设先进经验", "法律法规规定的其他职责"]⟩
theorem rule_11b3d906f18f_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_11b3d906f18f_6.items[k]? = some s) (a : eligible e s) :
    review check_11b3d906f18f_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_11b3d906f18f_6 e k s h a
example : tests check_11b3d906f18f_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第二十条（节选）　公园的安全管理应当达到下列要求：（一）各项安全管理制度健全、完善；（二）设备设施经有关部门检验合格并定期维护检查，保证安全运行，操作人员按照要求持证上岗；（三）游乐、健身设施安全提示标志明显清晰；（四）在可能发生危险的区域设置警示标志；（五）按照公园容量标准控制游人流量；（六）制定突发事件应急预案，并定期组织演练。
清单义务适用
-/
def check_f36e820925ef_20 : Rule := ⟨.duty, "公园的安全管理应当达到下列要求：", ["各项安全管理制度健全、完善", "设备设施经有关部门检验合格并定期维护检查，保证安全运行，操作人员按照要求持证上岗", "游乐、健身设施安全提示标志明显清晰", "在可能发生危险的区域设置警示标志", "按照公园容量标准控制游人流量", "制定突发事件应急预案，并定期组织演练"]⟩
theorem rule_f36e820925ef_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_f36e820925ef_20.items[k]? = some s) (a : eligible e s) :
    review check_f36e820925ef_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f36e820925ef_20 e k s h a
example : tests check_f36e820925ef_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第二十四条（节选）　公园的园容应当达到下列标准：（一）植物栽植符合园林养护技术规程，绿化植被长势良好，保持花草植物造型美观；（二）清扫保洁作业符合环境卫生质量标准和城市容貌标准，保持园内环境干净整洁，保持水体清洁；（三）设施完好整洁，设施损毁、缺失及时更换、补设；（四）各类标志标牌设置规范，文字和图形符合标准，内容明确清晰。
清单义务适用
-/
def check_f36e820925ef_24 : Rule := ⟨.duty, "公园的园容应当达到下列标准：", ["植物栽植符合园林养护技术规程，绿化植被长势良好，保持花草植物造型美观", "清扫保洁作业符合环境卫生质量标准和城市容貌标准，保持园内环境干净整洁，保持水体清洁", "设施完好整洁，设施损毁、缺失及时更换、补设", "各类标志标牌设置规范，文字和图形符合标准，内容明确清晰"]⟩
theorem rule_f36e820925ef_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_f36e820925ef_24.items[k]? = some s) (a : eligible e s) :
    review check_f36e820925ef_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f36e820925ef_24 e k s h a
example : tests check_f36e820925ef_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第二十五条（节选）　公园的服务应当达到下列要求：（一）在公园入口处设有公园简介、游园示意图、游园须知，在明显位置设有各类引导标牌；（二）设置符合游人游览需要的配套经营服务项目，网点布局合理，经营服务活动符合有关规定；（三）工作人员经培训上岗，着装整齐，佩戴服务标志，言行举止文明规范；（四）设置科普橱窗或者展牌、标牌，宣传普及园林绿化等科学知识；（五）为残疾人、老年人、儿童提供方便服务，保持无障碍设施完好；（六）保持公共厕所正常运行和清洁卫生。
清单义务适用
-/
def check_f36e820925ef_25 : Rule := ⟨.duty, "公园的服务应当达到下列要求：", ["在公园入口处设有公园简介、游园示意图、游园须知，在明显位置设有各类引导标牌", "设置符合游人游览需要的配套经营服务项目，网点布局合理，经营服务活动符合有关规定", "工作人员经培训上岗，着装整齐，佩戴服务标志，言行举止文明规范", "设置科普橱窗或者展牌、标牌，宣传普及园林绿化等科学知识", "为残疾人、老年人、儿童提供方便服务，保持无障碍设施完好", "保持公共厕所正常运行和清洁卫生"]⟩
theorem rule_f36e820925ef_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_f36e820925ef_25.items[k]? = some s) (a : eligible e s) :
    review check_f36e820925ef_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f36e820925ef_25 e k s h a
example : tests check_f36e820925ef_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第四十四条（节选）　投票选举前应当做好下列工作：（一）制作票箱，按照统一格式印制选票；（二）布置投票站或者选举大会会场；（三）召开选民小组会，宣布有关投票的注意事项；（四）推选监票员、计票员；（五）在投票场所设立发票处、询问处、写票处和秘密写票处。
清单义务适用
-/
def check_6c08b68ed8d9_44 : Rule := ⟨.duty, "投票选举前应当做好下列工作：", ["制作票箱，按照统一格式印制选票", "布置投票站或者选举大会会场", "召开选民小组会，宣布有关投票的注意事项", "推选监票员、计票员", "在投票场所设立发票处、询问处、写票处和秘密写票处"]⟩
theorem rule_6c08b68ed8d9_44 (e : Evidence) (k : Nat) (s : String)
    (h : check_6c08b68ed8d9_44.items[k]? = some s) (a : eligible e s) :
    review check_6c08b68ed8d9_44 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6c08b68ed8d9_44 e k s h a
example : tests check_6c08b68ed8d9_44 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第二十条（节选）　历史风貌建筑区的保护，应当遵守下列规定：（一）新建建筑时，应当在高度、造型、材料、色调等方面与该地区的历史风貌相协调；（二）原有建筑与该地区的历史风貌不协调的，或者影响、破坏历史风貌建筑区景观的，应当按照保护规划逐步拆除；（三）不得新建妨碍历史风貌建筑区保护的生产型企业，现有妨碍历史风貌建筑区保护的生产型企业，应当按照历史风貌建筑和历史风貌建筑区保护规划逐步迁移。
清单义务适用
-/
def check_69180cb24895_20 : Rule := ⟨.duty, "历史风貌建筑区的保护，应当遵守下列规定：", ["新建建筑时，应当在高度、造型、材料、色调等方面与该地区的历史风貌相协调", "原有建筑与该地区的历史风貌不协调的，或者影响、破坏历史风貌建筑区景观的，应当按照保护规划逐步拆除", "不得新建妨碍历史风貌建筑区保护的生产型企业，现有妨碍历史风貌建筑区保护的生产型企业，应当按照历史风貌建筑和历史风貌建筑区保护规划逐步迁移"]⟩
theorem rule_69180cb24895_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_69180cb24895_20.items[k]? = some s) (a : eligible e s) :
    review check_69180cb24895_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_69180cb24895_20 e k s h a
example : tests check_69180cb24895_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第八条（节选）　城镇排水规划应当包括以下内容：（一）规划范围；（二）规划目标与标准；（三）排水量与排水模式；（四）污水处理与再生利用；（五）污泥处理处置要求；（六）内涝防治措施；（七）设施建设与保障措施，包括城镇排水设施、污水处理设施和通沟污泥、排水河淤泥处理处置设施的规模、布局、建设时序、建设用地以及保障措施等；（八）其他需要纳入规划的内容。
清单义务适用
-/
def check_4973dc53ebc4_8 : Rule := ⟨.duty, "城镇排水规划应当包括以下内容：", ["规划范围", "规划目标与标准", "排水量与排水模式", "污水处理与再生利用", "污泥处理处置要求", "内涝防治措施", "设施建设与保障措施，包括城镇排水设施、污水处理设施和通沟污泥、排水河淤泥处理处置设施的规模、布局、建设时序、建设用地以及保障措施等", "其他需要纳入规划的内容"]⟩
theorem rule_4973dc53ebc4_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_4973dc53ebc4_8.items[k]? = some s) (a : eligible e s) :
    review check_4973dc53ebc4_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4973dc53ebc4_8 e k s h a
example : tests check_4973dc53ebc4_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第二十五条（节选）　用人单位应当采取下列措施预防和制止对妇女的性骚扰：（一）制定禁止性骚扰的规章制度；（二）明确负责机构或者人员；（三）开展预防和制止性骚扰的教育培训活动；（四）采取必要的安全保卫措施；（五）设置投诉电话、信箱等，畅通投诉渠道；（六）建立和完善调查处置程序，及时处置纠纷并保护当事人隐私和个人信息；（七）支持、协助受害妇女依法维权，必要时为受害妇女提供心理疏导；（八）其他合理的预防和制止性骚扰措施。
清单义务适用
-/
def check_a245b9d067f2_25 : Rule := ⟨.duty, "用人单位应当采取下列措施预防和制止对妇女的性骚扰：", ["制定禁止性骚扰的规章制度", "明确负责机构或者人员", "开展预防和制止性骚扰的教育培训活动", "采取必要的安全保卫措施", "设置投诉电话、信箱等，畅通投诉渠道", "建立和完善调查处置程序，及时处置纠纷并保护当事人隐私和个人信息", "支持、协助受害妇女依法维权，必要时为受害妇女提供心理疏导", "其他合理的预防和制止性骚扰措施"]⟩
theorem rule_a245b9d067f2_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_a245b9d067f2_25.items[k]? = some s) (a : eligible e s) :
    review check_a245b9d067f2_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a245b9d067f2_25 e k s h a
example : tests check_a245b9d067f2_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第四条（节选）　家庭教育应当符合以下要求：（一）尊重未成年人身心发展规律和个体差异；（二）尊重未成年人人格尊严，保护未成年人隐私权和个人信息，保障未成年人合法权益；（三）遵循家庭教育特点，贯彻科学的家庭教育理念和方法；（四）家庭教育、学校教育、社会教育紧密结合、协调一致；（五）结合实际情况采取灵活多样的措施。
清单义务适用
-/
def check_c3fd5a83cc88_4 : Rule := ⟨.duty, "家庭教育应当符合以下要求：", ["尊重未成年人身心发展规律和个体差异", "尊重未成年人人格尊严，保护未成年人隐私权和个人信息，保障未成年人合法权益", "遵循家庭教育特点，贯彻科学的家庭教育理念和方法", "家庭教育、学校教育、社会教育紧密结合、协调一致", "结合实际情况采取灵活多样的措施"]⟩
theorem rule_c3fd5a83cc88_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_c3fd5a83cc88_4.items[k]? = some s) (a : eligible e s) :
    review check_c3fd5a83cc88_4 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c3fd5a83cc88_4 e k s h a
example : tests check_c3fd5a83cc88_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第七条（节选）　教育部门应当加强对学校、幼儿园家庭教育工作的管理，具体履行以下职责：（一）推动学校、幼儿园将家庭教育指导服务纳入工作计划，加强对教师和教育管理人员的培训，设立家长学校、家长委员会等，定期开展家庭教育指导服务工作；（二）将学校、幼儿园的家庭教育指导服务工作纳入教育督导范围，依法实施教育督导；（三）其他应当承担的家庭教育工作日常事务。
清单义务适用
-/
def check_c3fd5a83cc88_7 : Rule := ⟨.duty, "教育部门应当加强对学校、幼儿园家庭教育工作的管理，具体履行以下职责：", ["推动学校、幼儿园将家庭教育指导服务纳入工作计划，加强对教师和教育管理人员的培训，设立家长学校、家长委员会等，定期开展家庭教育指导服务工作", "将学校、幼儿园的家庭教育指导服务工作纳入教育督导范围，依法实施教育督导", "其他应当承担的家庭教育工作日常事务"]⟩
theorem rule_c3fd5a83cc88_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_c3fd5a83cc88_7.items[k]? = some s) (a : eligible e s) :
    review check_c3fd5a83cc88_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c3fd5a83cc88_7 e k s h a
example : tests check_c3fd5a83cc88_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第十五条（节选）　志愿服务组织应当履行下列主要职责：（一）依照章程和宗旨开展志愿服务活动；（二）负责志愿者的注册、服务记录等工作，为志愿者无偿、如实出具志愿服务证明；（三）对志愿者提供志愿服务所需知识、技能的培训和安全教育；（四）维护志愿者的合法权益，为志愿者开展志愿服务活动提供必要的工作条件和保障；（五）法律、法规、规章规定的其他职责。
清单义务适用
-/
def check_b53dc4842997_15 : Rule := ⟨.duty, "志愿服务组织应当履行下列主要职责：", ["依照章程和宗旨开展志愿服务活动", "负责志愿者的注册、服务记录等工作，为志愿者无偿、如实出具志愿服务证明", "对志愿者提供志愿服务所需知识、技能的培训和安全教育", "维护志愿者的合法权益，为志愿者开展志愿服务活动提供必要的工作条件和保障", "法律、法规、规章规定的其他职责"]⟩
theorem rule_b53dc4842997_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_b53dc4842997_15.items[k]? = some s) (a : eligible e s) :
    review check_b53dc4842997_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b53dc4842997_15 e k s h a
example : tests check_b53dc4842997_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第九条（节选）　房屋所有人、使用人装饰装修房屋，应当告知下列房屋管理服务单位：（一）实行物业管理的，告知物业管理服务企业；（二）未实行物业管理的，告知房屋所有人或者经营管理人。
清单义务适用
-/
def check_e762b438bbcc_9 : Rule := ⟨.duty, "房屋所有人、使用人装饰装修房屋，应当告知下列房屋管理服务单位：", ["实行物业管理的，告知物业管理服务企业", "未实行物业管理的，告知房屋所有人或者经营管理人"]⟩
theorem rule_e762b438bbcc_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_e762b438bbcc_9.items[k]? = some s) (a : eligible e s) :
    review check_e762b438bbcc_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e762b438bbcc_9 e k s h a
example : tests check_e762b438bbcc_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第二十六条（节选）　村民选举委员会在选举前应当做好下列选举准备工作：（一）公布投票选举的时间、地点；（二）核实参选人数和外出选民的委托投票人；（三）提出监票、计票、唱票及其他选举工作人员名单，经村民代表会议讨论通过；（四）准备票箱和选票，布置选举大会会场和投票站，设立发票处和秘密写票处。
清单义务适用
-/
def check_86e101a0c174_26 : Rule := ⟨.duty, "村民选举委员会在选举前应当做好下列选举准备工作：", ["公布投票选举的时间、地点", "核实参选人数和外出选民的委托投票人", "提出监票、计票、唱票及其他选举工作人员名单，经村民代表会议讨论通过", "准备票箱和选票，布置选举大会会场和投票站，设立发票处和秘密写票处"]⟩
theorem rule_86e101a0c174_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_86e101a0c174_26.items[k]? = some s) (a : eligible e s) :
    review check_86e101a0c174_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_86e101a0c174_26 e k s h a
example : tests check_86e101a0c174_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第十七条（节选）　犯罪嫌疑人、被告人认罪认罚的，值班律师还应当提供以下法律帮助：（一）向犯罪嫌疑人、被告人释明认罪认罚的性质和法律规定；（二）对人民检察院指控罪名、量刑建议、诉讼程序适用等事项提出意见；（三）犯罪嫌疑人签署认罪认罚具结书时在场。
清单义务适用
-/
def check_8a4910fa2c92_17 : Rule := ⟨.duty, "犯罪嫌疑人、被告人认罪认罚的，值班律师还应当提供以下法律帮助：", ["向犯罪嫌疑人、被告人释明认罪认罚的性质和法律规定", "对人民检察院指控罪名、量刑建议、诉讼程序适用等事项提出意见", "犯罪嫌疑人签署认罪认罚具结书时在场"]⟩
theorem rule_8a4910fa2c92_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_8a4910fa2c92_17.items[k]? = some s) (a : eligible e s) :
    review check_8a4910fa2c92_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8a4910fa2c92_17 e k s h a
example : tests check_8a4910fa2c92_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第五十六条（节选）　物业服务合同中约定的物业管理服务，应当包括下列主要内容：（一）共用部位和共用设施设备的使用、维修、养护和管理；（二）电梯、智能系统等设备的运行服务；（三）环境卫生清扫保洁和绿地、树木、绿化设施的养护、管理；（四）物业装饰装修的管理；（五）车辆行驶和停放秩序的服务、管理；（六）物业管理区域内公共秩序的服务、管理；（七）物业资料的查询服务和管理；（八）双方约定的其他物业管理服务内容。
清单义务适用
-/
def check_d020bc3e5b24_56 : Rule := ⟨.duty, "物业服务合同中约定的物业管理服务，应当包括下列主要内容：", ["共用部位和共用设施设备的使用、维修、养护和管理", "电梯、智能系统等设备的运行服务", "环境卫生清扫保洁和绿地、树木、绿化设施的养护、管理", "物业装饰装修的管理", "车辆行驶和停放秩序的服务、管理", "物业管理区域内公共秩序的服务、管理", "物业资料的查询服务和管理", "双方约定的其他物业管理服务内容"]⟩
theorem rule_d020bc3e5b24_56 (e : Evidence) (k : Nat) (s : String)
    (h : check_d020bc3e5b24_56.items[k]? = some s) (a : eligible e s) :
    review check_d020bc3e5b24_56 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d020bc3e5b24_56 e k s h a
example : tests check_d020bc3e5b24_56 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第二十二条（节选）　采矿权申请人办理采矿许可时，应当向地质矿产主管部门提交下列资料：（一）申请登记书、矿产储量登记表和采矿范围图；（二）采矿权申请人营业执照以及与矿山建设规模相适应的资金、技术和设备的证明材料；（三）可行性研究报告和矿产资源开发利用方案；（四）开采矿产资源环境影响评价报告；（五）安全生产保证措施方案；（六）其他相关资料。
清单义务适用
-/
def check_f9fb3963a707_22 : Rule := ⟨.duty, "采矿权申请人办理采矿许可时，应当向地质矿产主管部门提交下列资料：", ["申请登记书、矿产储量登记表和采矿范围图", "采矿权申请人营业执照以及与矿山建设规模相适应的资金、技术和设备的证明材料", "可行性研究报告和矿产资源开发利用方案", "开采矿产资源环境影响评价报告", "安全生产保证措施方案", "其他相关资料"]⟩
theorem rule_f9fb3963a707_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_f9fb3963a707_22.items[k]? = some s) (a : eligible e s) :
    review check_f9fb3963a707_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f9fb3963a707_22 e k s h a
example : tests check_f9fb3963a707_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第十九条（节选）　本市各级国家机关、法律法规授权的具有管理公共事务职能的组织等，按照规定确定关联的社会信用信息查询事项，可以在以下工作中查询社会信用信息、使用信用服务：（一）实施行政许可、行政检查、监督抽验和行政处罚裁量；（二）政府采购、招标投标、资金和项目支持、国有土地使用权出让、科研管理、审计等；（三）公务员录用、调任以及职务职级确定、晋升；（四）人才引进；（五）表彰奖励；（六）其他需要按照规定查询社会信用信息、使用信用服务的工作。
清单许可适用
-/
def check_3f085cebdfae_19 : Rule := ⟨.option, "本市各级国家机关、法律法规授权的具有管理公共事务职能的组织等，按照规定确定关联的社会信用信息查询事项，可以在以下工作中查询社会信用信息、使用信用服务：", ["实施行政许可、行政检查、监督抽验和行政处罚裁量", "政府采购、招标投标、资金和项目支持、国有土地使用权出让、科研管理、审计等", "公务员录用、调任以及职务职级确定、晋升", "人才引进", "表彰奖励", "其他需要按照规定查询社会信用信息、使用信用服务的工作"]⟩
theorem rule_3f085cebdfae_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_3f085cebdfae_19.items[k]? = some s) (a : eligible e s) :
    review check_3f085cebdfae_19 e (k+1) = resolve .option (e.acted s) :=
  applicable check_3f085cebdfae_19 e k s h a
example : tests check_3f085cebdfae_19 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第九条（节选）　申请肥料登记应当提供以下资料：（一）肥料登记申请书；（二）产品检验报告；（三）企业工商登记文件；（四）原料、辅料和生产工艺概述；（五）执行标准和检验方法；（六）产品标识（标签）样式；（七）无知识产权争议声明。
清单义务适用
-/
def check_f226822ee1b4_9 : Rule := ⟨.duty, "申请肥料登记应当提供以下资料：", ["肥料登记申请书", "产品检验报告", "企业工商登记文件", "原料、辅料和生产工艺概述", "执行标准和检验方法", "产品标识（标签）样式", "无知识产权争议声明"]⟩
theorem rule_f226822ee1b4_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_f226822ee1b4_9.items[k]? = some s) (a : eligible e s) :
    review check_f226822ee1b4_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f226822ee1b4_9 e k s h a
example : tests check_f226822ee1b4_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第三十三条（节选）　客运站经营者应当遵守下列规定：（一）与进站的客运经营者依法签订合同，明确双方权利义务；（二）在明显位置公布进站客运车辆的类型等级、运输线路、站点、班次、发车时间、票价等信息，有序调度车辆进站发车，维持上下车秩序；（三）不得出售未经批准的站点车票；（四）对无故停班达七日以上的进站班车，及时报告交通运输主管部门；（五）对客运车辆未能按时发车的，及时发布信息，维持候车秩序，协助承运人安排滞留旅客。
清单义务适用
-/
def check_b31ded5f9ff3_33 : Rule := ⟨.duty, "客运站经营者应当遵守下列规定：", ["与进站的客运经营者依法签订合同，明确双方权利义务", "在明显位置公布进站客运车辆的类型等级、运输线路、站点、班次、发车时间、票价等信息，有序调度车辆进站发车，维持上下车秩序", "不得出售未经批准的站点车票", "对无故停班达七日以上的进站班车，及时报告交通运输主管部门", "对客运车辆未能按时发车的，及时发布信息，维持候车秩序，协助承运人安排滞留旅客"]⟩
theorem rule_b31ded5f9ff3_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_b31ded5f9ff3_33.items[k]? = some s) (a : eligible e s) :
    review check_b31ded5f9ff3_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b31ded5f9ff3_33 e k s h a
example : tests check_b31ded5f9ff3_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第三十五条（节选）　机动车维修经营者应当遵守下列规定：（一）按照国家有关技术规范对机动车进行维修，保证维修质量，不得使用假冒伪劣配件维修机动车；（二）与托修方依法签订维修合同（托修单），并建立维修档案，实行档案电子化管理；（三）按照规定如实填报、及时上传承修机动车的维修电子数据记录至国家有关汽车维修电子健康档案系统；（四）对机动车进行二级维护、总成修理或者整车修理的，应当进行维修质量检验。
清单义务适用
-/
def check_b31ded5f9ff3_35 : Rule := ⟨.duty, "机动车维修经营者应当遵守下列规定：", ["按照国家有关技术规范对机动车进行维修，保证维修质量，不得使用假冒伪劣配件维修机动车", "与托修方依法签订维修合同（托修单），并建立维修档案，实行档案电子化管理", "按照规定如实填报、及时上传承修机动车的维修电子数据记录至国家有关汽车维修电子健康档案系统", "对机动车进行二级维护、总成修理或者整车修理的，应当进行维修质量检验"]⟩
theorem rule_b31ded5f9ff3_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_b31ded5f9ff3_35.items[k]? = some s) (a : eligible e s) :
    review check_b31ded5f9ff3_35 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b31ded5f9ff3_35 e k s h a
example : tests check_b31ded5f9ff3_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第二十条（节选）　非物质文化遗产代表性项目的保护单位应当具备下列基本条件：（一）在本地登记，具备独立法人资格；（二）有专人负责保护工作；（三）掌握相对完整的项目资料；（四）具备开展传承活动的场所和条件，能够组织传承人开展项目传承活动；（五）具有实施项目保护的能力。
清单义务适用
-/
def check_15cc1f10c5cf_20 : Rule := ⟨.duty, "非物质文化遗产代表性项目的保护单位应当具备下列基本条件：", ["在本地登记，具备独立法人资格", "有专人负责保护工作", "掌握相对完整的项目资料", "具备开展传承活动的场所和条件，能够组织传承人开展项目传承活动", "具有实施项目保护的能力"]⟩
theorem rule_15cc1f10c5cf_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_15cc1f10c5cf_20.items[k]? = some s) (a : eligible e s) :
    review check_15cc1f10c5cf_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_15cc1f10c5cf_20 e k s h a
example : tests check_15cc1f10c5cf_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第二十一条（节选）　非物质文化遗产代表性项目保护单位享有研究、合理利用该代表性项目的权利，并履行下列义务：（一）实施项目保护措施，并向本级文化主管部门报告保护措施落实情况；（二）收集与项目有关的实物和资料，并进行登记、整理和建档；（三）保护与项目有关的实物、资料、建（构）筑物和场所；（四）及时掌握代表性传承人传承活动情况，并为其开展传承活动提供支持；（五）组织开展项目的传习、展示、展演、出版、成果转化等工作。
清单义务适用
-/
def check_15cc1f10c5cf_21 : Rule := ⟨.duty, "非物质文化遗产代表性项目保护单位享有研究、合理利用该代表性项目的权利，并履行下列义务：", ["实施项目保护措施，并向本级文化主管部门报告保护措施落实情况", "收集与项目有关的实物和资料，并进行登记、整理和建档", "保护与项目有关的实物、资料、建（构）筑物和场所", "及时掌握代表性传承人传承活动情况，并为其开展传承活动提供支持", "组织开展项目的传习、展示、展演、出版、成果转化等工作"]⟩
theorem rule_15cc1f10c5cf_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_15cc1f10c5cf_21.items[k]? = some s) (a : eligible e s) :
    review check_15cc1f10c5cf_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_15cc1f10c5cf_21 e k s h a
example : tests check_15cc1f10c5cf_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第二十三条（节选）　非物质文化遗产代表性项目的代表性传承人应当注重提升自身修养，积极弘扬、传播中华优秀传统文化，并履行下列义务：（一）开展传承活动，培养传承人；（二）保护非物质文化遗产技艺，保存有关实物、资料等；（三）配合文化主管部门和其他有关部门开展非物质文化遗产保护工作，接受文化主管部门的业务指导和监督检查；（四）参与非物质文化遗产展示、交流、传播、培训等社会公益活动。
清单义务适用
-/
def check_15cc1f10c5cf_23 : Rule := ⟨.duty, "非物质文化遗产代表性项目的代表性传承人应当注重提升自身修养，积极弘扬、传播中华优秀传统文化，并履行下列义务：", ["开展传承活动，培养传承人", "保护非物质文化遗产技艺，保存有关实物、资料等", "配合文化主管部门和其他有关部门开展非物质文化遗产保护工作，接受文化主管部门的业务指导和监督检查", "参与非物质文化遗产展示、交流、传播、培训等社会公益活动"]⟩
theorem rule_15cc1f10c5cf_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_15cc1f10c5cf_23.items[k]? = some s) (a : eligible e s) :
    review check_15cc1f10c5cf_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_15cc1f10c5cf_23 e k s h a
example : tests check_15cc1f10c5cf_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第六条（节选）　教育行政部门负责预防和治理校园欺凌工作的组织、协调和监督检查，履行以下职责：（一）将预防校园欺凌列入学校思想道德、法治、心理健康、安全等教育的教学计划，并对学校落实教学计划进行监督、检查和考核；（二）将预防和治理校园欺凌纳入学校安全管理工作考核和文明校园、平安校园创建标准，加强对学校预防和治理校园欺凌工作的监督、检查和考核；（三）将预防和治理校园欺凌专题培训纳入教育行政部门相关人员和学校校长、教职工的在职培训；（四）健全学校、家庭、社会相互配合的工作机制；（五）组织、协调有关方面对校园欺凌进行研究分析，提出预防和治理校园欺凌的对策，推广预防和治理校园欺凌的成功经验；（六）办好专门（工读）教育，对实施校园欺凌构成严重不良行为、不适宜继续在普通学校学习的未成年学生，进行教育和矫治。
清单职责适用
-/
def check_7c815777aa26_6 : Rule := ⟨.responsibility, "教育行政部门负责预防和治理校园欺凌工作的组织、协调和监督检查，履行以下职责：", ["将预防校园欺凌列入学校思想道德、法治、心理健康、安全等教育的教学计划，并对学校落实教学计划进行监督、检查和考核", "将预防和治理校园欺凌纳入学校安全管理工作考核和文明校园、平安校园创建标准，加强对学校预防和治理校园欺凌工作的监督、检查和考核", "将预防和治理校园欺凌专题培训纳入教育行政部门相关人员和学校校长、教职工的在职培训", "健全学校、家庭、社会相互配合的工作机制", "组织、协调有关方面对校园欺凌进行研究分析，提出预防和治理校园欺凌的对策，推广预防和治理校园欺凌的成功经验", "办好专门（工读）教育，对实施校园欺凌构成严重不良行为、不适宜继续在普通学校学习的未成年学生，进行教育和矫治"]⟩
theorem rule_7c815777aa26_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_7c815777aa26_6.items[k]? = some s) (a : eligible e s) :
    review check_7c815777aa26_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_7c815777aa26_6 e k s h a
example : tests check_7c815777aa26_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
