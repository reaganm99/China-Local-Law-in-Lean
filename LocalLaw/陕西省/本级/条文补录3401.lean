import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第五十条（节选）　县级以上人力资源和社会保障行政主管部门工作人员在工资集体协商的监督管理工作中，玩忽职守、徇私舞弊、滥用职权的，依法给予处分。
履职行为处分核对
-/
def check_99a20e2e8c05_50 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "县级以上人力资源和社会保障行政主管部门工作人员在工资集体协商的监督管理工作中，玩忽职守、徇私舞弊、滥用职权的", []⟩
theorem rule_99a20e2e8c05_50 (e : Evidence) :
    review check_99a20e2e8c05_50 e = .matched ↔ supported check_99a20e2e8c05_50 e :=
  matched_iff check_99a20e2e8c05_50 e
example : tests check_99a20e2e8c05_50 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第五十一条（节选）　县级以上地方、产业工会的工作人员在工资集体协商工作中不依法履行职责损害职工权益的，依法给予处分。
履职行为处分核对
-/
def check_99a20e2e8c05_51 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "县级以上地方、产业工会的工作人员在工资集体协商工作中不依法履行职责损害职工权益的", []⟩
theorem rule_99a20e2e8c05_51 (e : Evidence) :
    review check_99a20e2e8c05_51 e = .matched ↔ supported check_99a20e2e8c05_51 e :=
  matched_iff check_99a20e2e8c05_51 e
example : tests check_99a20e2e8c05_51 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第三十一条（节选）　劳动行政主管部门工作人员在集体合同行政管理工作中，滥用职权、玩忽职守的，由其所在单位或者主管机关依法给予行政处分。
履职行为行政处分核对
-/
def check_2ad3164c83ee_31 : Rule := ⟨"", "由其所在单位或者主管机关依法给予行政处分", some "其所在单位或者主管机关", none, .administrative,
    "劳动行政主管部门工作人员在集体合同行政管理工作中，滥用职权、玩忽职守的", []⟩
theorem rule_2ad3164c83ee_31 (e : Evidence) :
    review check_2ad3164c83ee_31 e = .matched ↔ supported check_2ad3164c83ee_31 e :=
  matched_iff check_2ad3164c83ee_31 e
example : tests check_2ad3164c83ee_31 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第二十一条（节选）　体育行政管理部门工作人员滥用职权、徇私舞弊、玩忽职守、拒绝或拖延履行法定职责的，由其所在单位或其上级主管部门给予行政处分；
履职行为行政处分核对
-/
def check_cbecf423e4da_21 : Rule := ⟨"", "由其所在单位或其上级主管部门给予行政处分", some "其所在单位或其上级主管部门", none, .administrative,
    "体育行政管理部门工作人员滥用职权、徇私舞弊、玩忽职守、拒绝或拖延履行法定职责的", []⟩
theorem rule_cbecf423e4da_21 (e : Evidence) :
    review check_cbecf423e4da_21 e = .matched ↔ supported check_cbecf423e4da_21 e :=
  matched_iff check_cbecf423e4da_21 e
example : tests check_cbecf423e4da_21 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第三十八条（节选）　国家机关及其工作人员在路政管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_ac112346eb59_38 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在路政管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_ac112346eb59_38 (e : Evidence) :
    review check_ac112346eb59_38 e = .matched ↔ supported check_ac112346eb59_38 e :=
  matched_iff check_ac112346eb59_38 e
example : tests check_ac112346eb59_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第四十二条（节选）　违反本条例规定，省林业主管部门、县级以上人民政府及其有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反风景名胜区规划设立各类开发区、工矿企业的；（二）擅自修改风景名胜区规划的；（三）不依法履行监督管理职责的其他行为。
列举行为处分核对
-/
def check_c4b4f35d218b_42 : Rule := ⟨"违反本条例规定，省林业主管部门、县级以上人民政府及其有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反风景名胜区规划设立各类开发区、工矿企业的", ["擅自修改风景名胜区规划的", "不依法履行监督管理职责的其他行为"]⟩
theorem rule_c4b4f35d218b_42 (e : Evidence) :
    review check_c4b4f35d218b_42 e = .matched ↔ supported check_c4b4f35d218b_42 e :=
  matched_iff check_c4b4f35d218b_42 e
example : tests check_c4b4f35d218b_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第四十三条（节选）　县级以上人民政府及其古树名木主管部门、其他有关部门的工作人员在古树名木保护管理工作中滥用职权、徇私舞弊、玩忽职守的，依法给予处分。
履职行为处分核对
-/
def check_b81869629ec6_43 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "县级以上人民政府及其古树名木主管部门、其他有关部门的工作人员在古树名木保护管理工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_b81869629ec6_43 (e : Evidence) :
    review check_b81869629ec6_43 e = .matched ↔ supported check_b81869629ec6_43 e :=
  matched_iff check_b81869629ec6_43 e
example : tests check_b81869629ec6_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第五十条（节选）　县级以上林业行政主管部门或者其他有关国家机关违反本条例规定，有下列行为之一的，对负有责任的领导和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制天然林保护修复规划、实施方案或者弄虚作假的；（二）未依法履行天然林保护修复职责的；（三）因违法决策、违规审批或者未依法履行监管职责等导致天然林受到毁坏的；（四）挤占、截留、挪用、滞拨天然林保护修复资金的；（五）发现违法行为或者接到违法行为的举报后不予查处的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_06f6b2a2872b_50 : Rule := ⟨"县级以上林业行政主管部门或者其他有关国家机关违反本条例规定，", "对负有责任的领导和直接责任人员依法给予处分", none, some "负有责任的领导和直接责任人员", .discipline,
    "未按照规定编制天然林保护修复规划、实施方案或者弄虚作假的", ["未依法履行天然林保护修复职责的", "因违法决策、违规审批或者未依法履行监管职责等导致天然林受到毁坏的", "挤占、截留、挪用、滞拨天然林保护修复资金的", "发现违法行为或者接到违法行为的举报后不予查处的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_06f6b2a2872b_50 (e : Evidence) :
    review check_06f6b2a2872b_50 e = .matched ↔ supported check_06f6b2a2872b_50 e :=
  matched_iff check_06f6b2a2872b_50 e
example : tests check_06f6b2a2872b_50 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第六十四条（节选）　各级人民政府和有关部门的工作人员未按本条例规定履行职责，在安全生产监督管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；
履职行为处分核对
-/
def check_a97f9804cb12_64 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "各级人民政府和有关部门的工作人员未按本条例规定履行职责，在安全生产监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_a97f9804cb12_64 (e : Evidence) :
    review check_a97f9804cb12_64 e = .matched ↔ supported check_a97f9804cb12_64 e :=
  matched_iff check_a97f9804cb12_64 e
example : tests check_a97f9804cb12_64 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第二十五条（节选）　教育、广播电视、民政、文化、新闻出版、工商行政管理等有关行政管理部门及其工作人员，不依法履行职责或者滥用职权的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予行政处分。
履职行为行政处分核对
-/
def check_c41f018e438d_25 : Rule := ⟨"", "由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "其所在单位或者上级主管部门", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "教育、广播电视、民政、文化、新闻出版、工商行政管理等有关行政管理部门及其工作人员，不依法履行职责或者滥用职权的", []⟩
theorem rule_c41f018e438d_25 (e : Evidence) :
    review check_c41f018e438d_25 e = .matched ↔ supported check_c41f018e438d_25 e :=
  matched_iff check_c41f018e438d_25 e
example : tests check_c41f018e438d_25 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第二十九条（节选）　违反本办法第六条规定，没有正当理由，未完成防沙治沙年度目标任务，不向上一级人民政府书面报告，又不采取必要的补救措施的，对责任人由监察机关依法给予处分。
履职行为处分核对
-/
def check_b330a62c6896_29 : Rule := ⟨"", "对责任人由监察机关依法给予处分", none, some "责任人由监察机关", .discipline,
    "违反本办法第六条规定，没有正当理由，未完成防沙治沙年度目标任务，不向上一级人民政府书面报告，又不采取必要的补救措施的", []⟩
theorem rule_b330a62c6896_29 (e : Evidence) :
    review check_b330a62c6896_29 e = .matched ↔ supported check_b330a62c6896_29 e :=
  matched_iff check_b330a62c6896_29 e
example : tests check_b330a62c6896_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第三十七条（节选）　国家工作人员在延安革命旧址保护管理工作中滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者有关机关给予处分;
履职行为处分核对
-/
def check_d3a5f625d69f_37 : Rule := ⟨"", "由其所在单位或者有关机关给予处分", some "其所在单位或者有关机关", none, .discipline,
    "国家工作人员在延安革命旧址保护管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_d3a5f625d69f_37 (e : Evidence) :
    review check_d3a5f625d69f_37 e = .matched ↔ supported check_d3a5f625d69f_37 e :=
  matched_iff check_d3a5f625d69f_37 e
example : tests check_d3a5f625d69f_37 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第三十七条（节选）　机关事务管理部门、有关部门及其工作人员在机关运行保障工作中有下列行为之一的，由有权机关对负有责任的领导人员和其他直接责任人员依法依规给予处分；构成犯罪的，依法追究刑事责任：（一）未依法实行政府采购或者招标投标的；（二）挪用、截留、克扣机关后勤服务保障经费的；（三）违反国家和省有关规定使用机关运行经费的；（四）违反国家和省有关规定建设、配置、使用、维修和处置办公用房或者擅自改变办公用房的使用功能的；（五）违反国家和省有关规定配备、更新、使用、处置公务用车的；（六）违反国家和省有关规定，超规格、超标准公务接待的；（七）违反国家和省有关规定，超出开支范围或者标准举办会议、组织活动的；（八）违反国家和省有关节约使用能源资源规定，造成浪费的；（九）其他违反本条例规定的行为。
列举行为处分核对
-/
def check_c400b3f14503_37 : Rule := ⟨"机关事务管理部门、有关部门及其工作人员在机关运行保障工作中", "由有权机关对负有责任的领导人员和其他直接责任人员依法依规给予处分", some "有权机关", some "负有责任的领导人员和其他直接责任人员", .discipline,
    "未依法实行政府采购或者招标投标的", ["挪用、截留、克扣机关后勤服务保障经费的", "违反国家和省有关规定使用机关运行经费的", "违反国家和省有关规定建设、配置、使用、维修和处置办公用房或者擅自改变办公用房的使用功能的", "违反国家和省有关规定配备、更新、使用、处置公务用车的", "违反国家和省有关规定，超规格、超标准公务接待的", "违反国家和省有关规定，超出开支范围或者标准举办会议、组织活动的", "违反国家和省有关节约使用能源资源规定，造成浪费的", "其他违反本条例规定的行为"]⟩
theorem rule_c400b3f14503_37 (e : Evidence) :
    review check_c400b3f14503_37 e = .matched ↔ supported check_c400b3f14503_37 e :=
  matched_iff check_c400b3f14503_37 e
example : tests check_c400b3f14503_37 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第四十条（节选）　〔违法调整人员责任〕违反本办法规定，调整、变更村民委员会成员候选人，或者指定、委派、撤换村民委员会成员，由行为人所在单位或者上一级人民政府予以纠正，直接责任人为行政机关工作人员的，由其所在单位或者行政监察机关给予行政处分。
履职行为行政处分核对
-/
def check_9aa1d2537adf_40 : Rule := ⟨"", "由其所在单位或者行政监察机关给予行政处分", some "其所在单位或者行政监察机关", none, .administrative,
    "〔违法调整人员责任〕违反本办法规定，调整、变更村民委员会成员候选人，或者指定、委派、撤换村民委员会成员，由行为人所在单位或者上一级人民政府予以纠正，直接责任人为行政机关工作人员的", []⟩
theorem rule_9aa1d2537adf_40 (e : Evidence) :
    review check_9aa1d2537adf_40 e = .matched ↔ supported check_9aa1d2537adf_40 e :=
  matched_iff check_9aa1d2537adf_40 e
example : tests check_9aa1d2537adf_40 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第四十条（节选）　气象主管机构及其所属的气象台站的工作人员玩忽职守，导致重大漏报、错报公众气象预报、灾害性天气警报，丢失、毁坏原始气象探测资料、伪造气象资料的，依法给予处分；
履职行为处分核对
-/
def check_b8f78d49542e_40 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "气象主管机构及其所属的气象台站的工作人员玩忽职守，导致重大漏报、错报公众气象预报、灾害性天气警报，丢失、毁坏原始气象探测资料、伪造气象资料的", []⟩
theorem rule_b8f78d49542e_40 (e : Evidence) :
    review check_b8f78d49542e_40 e = .matched ↔ supported check_b8f78d49542e_40 e :=
  matched_iff check_b8f78d49542e_40 e
example : tests check_b8f78d49542e_40 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第三十一条（节选）　治理货物运输车辆超限超载的有关部门及其工作人员有下列情形之一的，由其主管部门或者有关机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）对非法生产、改装、销售货物运输车辆的行为不依法查处的；（二）对不符合国家安全技术标准和非法改装的货物运输车辆予以登记、许可或者检验、审验合格的；（三）对货物运输源头单位违法装载行为不依法查处的；（四）违反规定处罚、放行违法超限超载货物运输车辆或者违反规定办理公路超限运输许可的；（五）接到货物运输车辆违法超限超载的投诉、举报，不依法查处的；（六）对有关部门通报的违法信息不依法查处的；（七）索取、收受他人财物，为违法超限超载运输提供便利的；（八）其他滥用职权、徇私舞弊和玩忽职守的。
列举行为处分核对
-/
def check_11747e6df200_31 : Rule := ⟨"治理货物运输车辆超限超载的有关部门及其工作人员", "由其主管部门或者有关机关依法给予处分", some "其主管部门或者有关机关", none, .discipline,
    "对非法生产、改装、销售货物运输车辆的行为不依法查处的", ["对不符合国家安全技术标准和非法改装的货物运输车辆予以登记、许可或者检验、审验合格的", "对货物运输源头单位违法装载行为不依法查处的", "违反规定处罚、放行违法超限超载货物运输车辆或者违反规定办理公路超限运输许可的", "接到货物运输车辆违法超限超载的投诉、举报，不依法查处的", "对有关部门通报的违法信息不依法查处的", "索取、收受他人财物，为违法超限超载运输提供便利的", "其他滥用职权、徇私舞弊和玩忽职守的"]⟩
theorem rule_11747e6df200_31 (e : Evidence) :
    review check_11747e6df200_31 e = .matched ↔ supported check_11747e6df200_31 e :=
  matched_iff check_11747e6df200_31 e
example : tests check_11747e6df200_31 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第四十二条（节选）　国家机关及其工作人员在法律援助工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_2567c2f6331b_42 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在法律援助工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_2567c2f6331b_42 (e : Evidence) :
    review check_2567c2f6331b_42 e = .matched ↔ supported check_2567c2f6331b_42 e :=
  matched_iff check_2567c2f6331b_42 e
example : tests check_2567c2f6331b_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第七十九条（节选）　行政主管部门直接负责的主管人员和其他直接责任人员，以及消费者权益保护委员会的工作人员有下列行为之一的，由其所在单位或者上级主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）应当受理消费者投诉未依法受理的；（二）受理消费者投诉后，未在法定期限内办理的；（三）处理消费者投诉过程中发现违法行为未依法处理的；（四）在调解消费权益争议时，向消费者或者经营者收取或者变相收取费用的；（五）包庇经营者侵害消费者合法权益行为的；（六）以收取费用或者其他牟取利益的方式向消费者推荐商品和服务的；（七）其他违法行为。
列举行为行政处分核对
-/
def check_79513a30ca8f_79 : Rule := ⟨"行政主管部门直接负责的主管人员和其他直接责任人员，以及消费者权益保护委员会的工作人员", "由其所在单位或者上级主管部门依法给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "应当受理消费者投诉未依法受理的", ["受理消费者投诉后，未在法定期限内办理的", "处理消费者投诉过程中发现违法行为未依法处理的", "在调解消费权益争议时，向消费者或者经营者收取或者变相收取费用的", "包庇经营者侵害消费者合法权益行为的", "以收取费用或者其他牟取利益的方式向消费者推荐商品和服务的", "其他违法行为"]⟩
theorem rule_79513a30ca8f_79 (e : Evidence) :
    review check_79513a30ca8f_79 e = .matched ↔ supported check_79513a30ca8f_79 e :=
  matched_iff check_79513a30ca8f_79 e
example : tests check_79513a30ca8f_79 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第五十一条（节选）　国家机关及其工作人员违反本条例规定，有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法履行湿地保护修复、监督管理等职责，致使湿地资源受到严重损害的；（二）发现违法行为或者接到违法行为的举报后不予查处或者不依法查处的；（三）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_ec8e9484c4d5_51 : Rule := ⟨"国家机关及其工作人员违反本条例规定，", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "未依法履行湿地保护修复、监督管理等职责，致使湿地资源受到严重损害的", ["发现违法行为或者接到违法行为的举报后不予查处或者不依法查处的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_ec8e9484c4d5_51 (e : Evidence) :
    review check_ec8e9484c4d5_51 e = .matched ↔ supported check_ec8e9484c4d5_51 e :=
  matched_iff check_ec8e9484c4d5_51 e
example : tests check_ec8e9484c4d5_51 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第四十二条（节选）　各级人民政府、生态环境主管部门和其他主管部门的公职人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_92a292533651_42 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "各级人民政府、生态环境主管部门和其他主管部门的公职人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_92a292533651_42 (e : Evidence) :
    review check_92a292533651_42 e = .matched ↔ supported check_92a292533651_42 e :=
  matched_iff check_92a292533651_42 e
example : tests check_92a292533651_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第四十一条（节选）　电力行政主管部门、电力设施和电能保护监察机构及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，由司法机关依法追究刑事责任：（一）对于受理的举报、投诉案件，未予及时处理；（二）在执法过程中徇私舞弊，发现违法行为不予查处；（三）利用职权，侵犯他人合法权益；（四）泄露电力用户的商业秘密或者举报人情况；（五）收缴、罚没的财物据为己有；（六）不依法履行电力设施和电能保护职责的其他行为。
列举行为行政处分核对
-/
def check_4fd6db380f87_41 : Rule := ⟨"电力行政主管部门、电力设施和电能保护监察机构及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "对于受理的举报、投诉案件，未予及时处理", ["在执法过程中徇私舞弊，发现违法行为不予查处", "利用职权，侵犯他人合法权益", "泄露电力用户的商业秘密或者举报人情况", "收缴、罚没的财物据为己有", "不依法履行电力设施和电能保护职责的其他行为"]⟩
theorem rule_4fd6db380f87_41 (e : Evidence) :
    review check_4fd6db380f87_41 e = .matched ↔ supported check_4fd6db380f87_41 e :=
  matched_iff check_4fd6db380f87_41 e
example : tests check_4fd6db380f87_41 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第三十七条（节选）　有关人民政府及其组成部门、石峁遗址管理机构直接负责的主管人员和其他直接责任人员，在石峁遗址保护工作中，违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未纠正、制止破坏或者危害石峁遗址的生产建设活动的；（二）未依照石峁遗址保护规划实施遗址保护的；（三）在遗址保护范围内违规批准宅基地的；（四）未制定应急预案，或者未及时启动应急预案，给石峁遗址造成严重后果的；（五）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为行政处分核对
-/
def check_e26d9d33de57_37 : Rule := ⟨"有关人民政府及其组成部门、石峁遗址管理机构直接负责的主管人员和其他直接责任人员，在石峁遗址保护工作中，违反本条例规定，", "由其所在单位或者上级主管部门依法给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "未纠正、制止破坏或者危害石峁遗址的生产建设活动的", ["未依照石峁遗址保护规划实施遗址保护的", "在遗址保护范围内违规批准宅基地的", "未制定应急预案，或者未及时启动应急预案，给石峁遗址造成严重后果的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_e26d9d33de57_37 (e : Evidence) :
    review check_e26d9d33de57_37 e = .matched ↔ supported check_e26d9d33de57_37 e :=
  matched_iff check_e26d9d33de57_37 e
example : tests check_e26d9d33de57_37 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第五十六条（节选）　违反本条例规定，科学技术等有关部门及其工作人员，以及其他依法履行公职的人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_44af9bd304ee_56 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，科学技术等有关部门及其工作人员，以及其他依法履行公职的人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_44af9bd304ee_56 (e : Evidence) :
    review check_44af9bd304ee_56 e = .matched ↔ supported check_44af9bd304ee_56 e :=
  matched_iff check_44af9bd304ee_56 e
example : tests check_44af9bd304ee_56 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第三十二条（节选）　文物行政主管部门和其他国家机关及其工作人员有下列行为之一的，对负有责任的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未履行法定职责或者发现违法行为不予查处，造成严重后果的；（二）贪污、挪用文物保护经费的；（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_b8971c3d0208_32 : Rule := ⟨"文物行政主管部门和其他国家机关及其工作人员", "对负有责任的主管人员和其他直接责任人员，依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "未履行法定职责或者发现违法行为不予查处，造成严重后果的", ["贪污、挪用文物保护经费的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_b8971c3d0208_32 (e : Evidence) :
    review check_b8971c3d0208_32 e = .matched ↔ supported check_b8971c3d0208_32 e :=
  matched_iff check_b8971c3d0208_32 e
example : tests check_b8971c3d0208_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第三十八条（节选）　财政、价格、审计、监察部门工作人员在行政事业性收费管理和监督工作中滥用职权、徇私舞弊、玩忽职守、索贿受贿的，由任命机关或者行政监察部门给予行政处分；
履职行为行政处分核对
-/
def check_3a6329e2eed0_38 : Rule := ⟨"", "由任命机关或者行政监察部门给予行政处分", some "任命机关或者行政监察部门", none, .administrative,
    "财政、价格、审计、监察部门工作人员在行政事业性收费管理和监督工作中滥用职权、徇私舞弊、玩忽职守、索贿受贿的", []⟩
theorem rule_3a6329e2eed0_38 (e : Evidence) :
    review check_3a6329e2eed0_38 e = .matched ↔ supported check_3a6329e2eed0_38 e :=
  matched_iff check_3a6329e2eed0_38 e
example : tests check_3a6329e2eed0_38 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第三十条（节选）　风景名胜区管理机构及其工作人员违反本条例规定，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按规定设置警示标志和做出防范说明的；（二）串通经营单位或者个人，敲诈勒索游客的；（三）擅自提高门票和风景名胜资源有偿使用费的收取标准的；（四）不按风景名胜区规划要求和审批程序批准建设项目的；（五）超过允许容量接纳游客和在没有安全保障的区域开展游览活动；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_d47ff023e80b_30 : Rule := ⟨"风景名胜区管理机构及其工作人员违反本条例规定，", "依法给予处分", none, none, .discipline,
    "未按规定设置警示标志和做出防范说明的", ["串通经营单位或者个人，敲诈勒索游客的", "擅自提高门票和风景名胜资源有偿使用费的收取标准的", "不按风景名胜区规划要求和审批程序批准建设项目的", "超过允许容量接纳游客和在没有安全保障的区域开展游览活动", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_d47ff023e80b_30 (e : Evidence) :
    review check_d47ff023e80b_30 e = .matched ↔ supported check_d47ff023e80b_30 e :=
  matched_iff check_d47ff023e80b_30 e
example : tests check_d47ff023e80b_30 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第四十三条（节选）　各级人民政府、县级以上生态环境、水利等有关主管部门和机构的国家工作人员在饮用水水源保护工作中违反本条例规定，有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不符合行政许可条件准予行政许可的；（二）依法应当作出责令拆除、关闭的决定而未作出的；（三）未依法向社会公布饮用水水源相关信息的；（四）未依法划定饮用水水源保护区、设置饮用水水源保护区地理界标、警示标志、隔离防护设施的；（五）未组织开展饮用水水源保护巡查，造成严重后果的；（六）对发生事故或者突发事件造成或者可能造成饮用水水源水质污染，未及时按照国家和省有关规定采取应急措施，造成严重后果的；（七）发现违法行为或者接到对违法行为的举报不予查处的；（八）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_0d6822fc71dd_43 : Rule := ⟨"各级人民政府、县级以上生态环境、水利等有关主管部门和机构的国家工作人员在饮用水水源保护工作中违反本条例规定，", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "不符合行政许可条件准予行政许可的", ["依法应当作出责令拆除、关闭的决定而未作出的", "未依法向社会公布饮用水水源相关信息的", "未依法划定饮用水水源保护区、设置饮用水水源保护区地理界标、警示标志、隔离防护设施的", "未组织开展饮用水水源保护巡查，造成严重后果的", "对发生事故或者突发事件造成或者可能造成饮用水水源水质污染，未及时按照国家和省有关规定采取应急措施，造成严重后果的", "发现违法行为或者接到对违法行为的举报不予查处的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_0d6822fc71dd_43 (e : Evidence) :
    review check_0d6822fc71dd_43 e = .matched ↔ supported check_0d6822fc71dd_43 e :=
  matched_iff check_0d6822fc71dd_43 e
example : tests check_0d6822fc71dd_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第二十九条（节选）　国家机关及其工作人员违反本条例规定有下列行为之一的，对负有责任的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未履行法定职责或者发现违法行为不予查处，造成严重后果的；（二）贪污、挪用黄帝陵保护经费的；（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_8a1329c7f4f4_29 : Rule := ⟨"国家机关及其工作人员违反本条例规定", "对负有责任的主管人员和其他直接责任人员，依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "未履行法定职责或者发现违法行为不予查处，造成严重后果的", ["贪污、挪用黄帝陵保护经费的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_8a1329c7f4f4_29 (e : Evidence) :
    review check_8a1329c7f4f4_29 e = .matched ↔ supported check_8a1329c7f4f4_29 e :=
  matched_iff check_8a1329c7f4f4_29 e
example : tests check_8a1329c7f4f4_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
