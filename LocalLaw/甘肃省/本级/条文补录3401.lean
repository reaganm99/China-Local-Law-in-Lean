import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第七十六条（节选）　县级以上人民政府交通运输主管部门、公路管理机构以及其他履行公路保护管理职责的工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法履行公路工程质量安全监管职责的；（二）未及时采取措施处理公路坍塌、坑槽、隆起等损毁的；（三）不依法及时处理公路突发事件的；（四）截留、挤占、挪用公路专项资金的；（五）对未消除违法状态的超限超载运输车辆予以放行的；（六）发现违法行为或者接到对违法行为的投诉举报后不依法查处的；（七）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_85b302223cfa_76 : Rule := ⟨"县级以上人民政府交通运输主管部门、公路管理机构以及其他履行公路保护管理职责的工作人员", "依法给予处分", none, none, .discipline,
    "不依法履行公路工程质量安全监管职责的", ["未及时采取措施处理公路坍塌、坑槽、隆起等损毁的", "不依法及时处理公路突发事件的", "截留、挤占、挪用公路专项资金的", "对未消除违法状态的超限超载运输车辆予以放行的", "发现违法行为或者接到对违法行为的投诉举报后不依法查处的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_85b302223cfa_76 (e : Evidence) :
    review check_85b302223cfa_76 e = .matched ↔ supported check_85b302223cfa_76 e :=
  matched_iff check_85b302223cfa_76 e
example : tests check_85b302223cfa_76 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第三十三条（节选）　农业农村主管部门及其工作人员有下列行为之一的，对负有责任的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不按规定核发种子生产经营许可证的；（二）非法干预种子生产经营者自主权的；（三）侵害被检查者商业秘密的；（四）对违法生产经营种子的行为或者接到对违法行为的举报不予查处的；（五）参与和从事种子生产经营活动的。
列举行为处分核对
-/
def check_3f8c023d0159_33 : Rule := ⟨"农业农村主管部门及其工作人员", "对负有责任的主管人员和其他直接责任人员，依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "不按规定核发种子生产经营许可证的", ["非法干预种子生产经营者自主权的", "侵害被检查者商业秘密的", "对违法生产经营种子的行为或者接到对违法行为的举报不予查处的", "参与和从事种子生产经营活动的"]⟩
theorem rule_3f8c023d0159_33 (e : Evidence) :
    review check_3f8c023d0159_33 e = .matched ↔ supported check_3f8c023d0159_33 e :=
  matched_iff check_3f8c023d0159_33 e
example : tests check_3f8c023d0159_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第三十二条（节选）　国家工作人员在农民教育培训工作中滥用职权、玩忽职守、徇私舞弊的，由主管部门或者监察机关依法给予处分;
履职行为处分核对
-/
def check_5eb2087f7e16_32 : Rule := ⟨"", "由主管部门或者监察机关依法给予处分", some "主管部门或者监察机关", none, .discipline,
    "国家工作人员在农民教育培训工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_5eb2087f7e16_32 (e : Evidence) :
    review check_5eb2087f7e16_32 e = .matched ↔ supported check_5eb2087f7e16_32 e :=
  matched_iff check_5eb2087f7e16_32 e
example : tests check_5eb2087f7e16_32 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第三十一条（节选）　县级以上人民政府及其相关部门工作人员在反餐饮浪费监督管理过程中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_6576b4bf35c6_31 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府及其相关部门工作人员在反餐饮浪费监督管理过程中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_6576b4bf35c6_31 (e : Evidence) :
    review check_6576b4bf35c6_31 e = .matched ↔ supported check_6576b4bf35c6_31 e :=
  matched_iff check_6576b4bf35c6_31 e
example : tests check_6576b4bf35c6_31 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文节选
第十七条（节选）　语言文字工作部门和其他有关部门及其工作人员不履行监督管理职责的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员给予行政处分。
履职行为行政处分核对
-/
def check_539e7d7ce588_17 : Rule := ⟨"", "由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员给予行政处分", some "所在单位或者上级主管部门", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "语言文字工作部门和其他有关部门及其工作人员不履行监督管理职责的", []⟩
theorem rule_539e7d7ce588_17 (e : Evidence) :
    review check_539e7d7ce588_17 e = .matched ↔ supported check_539e7d7ce588_17 e :=
  matched_iff check_539e7d7ce588_17 e
example : tests check_539e7d7ce588_17 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第六十条（节选）　水行政主管部门或者其他有关部门以及水工程管理单位及其工作人员，有下列情形之一的，由有关部门按照管理权限对直接负责的主管人员和其他责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合法定条件的单位或者个人核发许可证、签署审查同意意见的；（二）违反规定收取水资源费的；（三）不履行监督检查职责或者发现违法行为不予查处，造成严重后果的；（四）不执行禁止开采期限规定，放任取水用水单位和个人在禁止开采区开采地下水的；（五）拒不执行水量分配方案和水量调度预案的；（六）拒不服从水量统一调度的；（七）未按径流调蓄计划和水量分配方案蓄水、放水，造成损害的；（八）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_0c3c655e3f95_60 : Rule := ⟨"水行政主管部门或者其他有关部门以及水工程管理单位及其工作人员，", "由有关部门按照管理权限对直接负责的主管人员和其他责任人员依法给予处分", some "有关部门", some "直接负责的主管人员和其他责任人员", .discipline,
    "对不符合法定条件的单位或者个人核发许可证、签署审查同意意见的", ["违反规定收取水资源费的", "不履行监督检查职责或者发现违法行为不予查处，造成严重后果的", "不执行禁止开采期限规定，放任取水用水单位和个人在禁止开采区开采地下水的", "拒不执行水量分配方案和水量调度预案的", "拒不服从水量统一调度的", "未按径流调蓄计划和水量分配方案蓄水、放水，造成损害的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_0c3c655e3f95_60 (e : Evidence) :
    review check_0c3c655e3f95_60 e = .matched ↔ supported check_0c3c655e3f95_60 e :=
  matched_iff check_0c3c655e3f95_60 e
example : tests check_0c3c655e3f95_60 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第三十二条（节选）　县级以上人民政府有关部门发现破坏湿地的违法行为或者接到对违法行为的举报，不予查处或者不依法查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_33c0bf768101_32 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府有关部门发现破坏湿地的违法行为或者接到对违法行为的举报，不予查处或者不依法查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的", []⟩
theorem rule_33c0bf768101_32 (e : Evidence) :
    review check_33c0bf768101_32 e = .matched ↔ supported check_33c0bf768101_32 e :=
  matched_iff check_33c0bf768101_32 e
example : tests check_33c0bf768101_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第四十四条（节选）　防汛指挥机构及其办事机构、水行政主管部门或者其他主管部门以及防洪工程设施建设、管理等单位的国家工作人员，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反本办法第十三条、第十五条或者第十八条规定，严重影响防洪的；（二）滥用职权、玩忽职守、徇私舞弊，致使防汛抗洪工作遭受重大损失的；（三）拒不执行防御洪水方案、防汛抢险指令或者汛期调度运用计划等防汛调度方案的；（四）违反本办法规定，导致或者加重毗邻地区或者其他单位洪灾损失的。
列举行为处分核对
-/
def check_1f2c3ed51a00_44 : Rule := ⟨"防汛指挥机构及其办事机构、水行政主管部门或者其他主管部门以及防洪工程设施建设、管理等单位的国家工作人员，", "依法给予处分", none, none, .discipline,
    "违反本办法第十三条、第十五条或者第十八条规定，严重影响防洪的", ["滥用职权、玩忽职守、徇私舞弊，致使防汛抗洪工作遭受重大损失的", "拒不执行防御洪水方案、防汛抢险指令或者汛期调度运用计划等防汛调度方案的", "违反本办法规定，导致或者加重毗邻地区或者其他单位洪灾损失的"]⟩
theorem rule_1f2c3ed51a00_44 (e : Evidence) :
    review check_1f2c3ed51a00_44 e = .matched ↔ supported check_1f2c3ed51a00_44 e :=
  matched_iff check_1f2c3ed51a00_44 e
example : tests check_1f2c3ed51a00_44 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第五十三条（节选）　违反本条例规定，人力资源和社会保障部门或者其他主管部门及其工作人员有下列情形之一的，由其所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）截留、侵占、挪用就业专项资金的；（二）违反担保的程序和条件规定提供创业贷款担保的；（三）对职业中介和职业培训机构疏于管理，造成不良影响的；（四）与培训机构串通，或者因审核不严，导致培训机构采取虚报培训人数或者培训时间等手段套取政府培训补贴的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_dfe0c77d9a1e_53 : Rule := ⟨"违反本条例规定，人力资源和社会保障部门或者其他主管部门及其工作人员", "由其所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "其所在单位或者上级主管机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "截留、侵占、挪用就业专项资金的", ["违反担保的程序和条件规定提供创业贷款担保的", "对职业中介和职业培训机构疏于管理，造成不良影响的", "与培训机构串通，或者因审核不严，导致培训机构采取虚报培训人数或者培训时间等手段套取政府培训补贴的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_dfe0c77d9a1e_53 (e : Evidence) :
    review check_dfe0c77d9a1e_53 e = .matched ↔ supported check_dfe0c77d9a1e_53 e :=
  matched_iff check_dfe0c77d9a1e_53 e
example : tests check_dfe0c77d9a1e_53 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第五十一条（节选）　国家机关工作人员在建设工程质量和建设工程安全生产监督管理工作中有下列行为之一的，由所在单位或者上级主管部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）对发现的施工质量和安全生产违法违规行为不予查处的；（二）在监督工作中，索取、收受他人财物，或者非法谋取其他利益的；（三）对涉及施工质量和安全生产的举报、投诉不处理的；（四）其他滥用职权、玩忽职守、徇私舞弊的情形。
列举行为处分核对
-/
def check_40eb5e28222a_51 : Rule := ⟨"国家机关工作人员在建设工程质量和建设工程安全生产监督管理工作中", "由所在单位或者上级主管部门依法给予处分", some "所在单位或者上级主管部门", none, .discipline,
    "对发现的施工质量和安全生产违法违规行为不予查处的", ["在监督工作中，索取、收受他人财物，或者非法谋取其他利益的", "对涉及施工质量和安全生产的举报、投诉不处理的", "其他滥用职权、玩忽职守、徇私舞弊的情形"]⟩
theorem rule_40eb5e28222a_51 (e : Evidence) :
    review check_40eb5e28222a_51 e = .matched ↔ supported check_40eb5e28222a_51 e :=
  matched_iff check_40eb5e28222a_51 e
example : tests check_40eb5e28222a_51 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第三十九条（节选）　有关行政部门、项目审批核准部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）设置不合理的条件限制或者排斥潜在投标人的；（二）以获得本地区、本系统奖项作为评标加分或者中标条件的；（三）要挟、暗示投标人在中标后分包部分工程给特定的承包商、供货商的；（四）任意增加招标投标审批事项的；（五）不按照规定处理投诉和举报的；（六）违反法律、法规规定，向招标投标活动当事人收取费用的；（七）其他徇私舞弊、滥用职权、玩忽职守的行为。
列举行为行政处分核对
-/
def check_bbe0c75b8c95_39 : Rule := ⟨"有关行政部门、项目审批核准部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "设置不合理的条件限制或者排斥潜在投标人的", ["以获得本地区、本系统奖项作为评标加分或者中标条件的", "要挟、暗示投标人在中标后分包部分工程给特定的承包商、供货商的", "任意增加招标投标审批事项的", "不按照规定处理投诉和举报的", "违反法律、法规规定，向招标投标活动当事人收取费用的", "其他徇私舞弊、滥用职权、玩忽职守的行为"]⟩
theorem rule_bbe0c75b8c95_39 (e : Evidence) :
    review check_bbe0c75b8c95_39 e = .matched ↔ supported check_bbe0c75b8c95_39 e :=
  matched_iff check_bbe0c75b8c95_39 e
example : tests check_bbe0c75b8c95_39 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第六十条（节选）　国家机关不履行数据安全保护义务的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_178da1c14f8d_60 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关不履行数据安全保护义务的", []⟩
theorem rule_178da1c14f8d_60 (e : Evidence) :
    review check_178da1c14f8d_60 e = .matched ↔ supported check_178da1c14f8d_60 e :=
  matched_iff check_178da1c14f8d_60 e
example : tests check_178da1c14f8d_60 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第三十三条（节选）　县级以上气象主管机构及其所属的气象台站的工作人员由于玩忽职守导致重大漏报、错报公众气象预报、气象灾害预警信息，以及丢失或者毁坏原始气象探测资料、伪造气象资料等事故的，依法给予处分；
履职行为处分核对
-/
def check_5b1655f14cd9_33 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "县级以上气象主管机构及其所属的气象台站的工作人员由于玩忽职守导致重大漏报、错报公众气象预报、气象灾害预警信息，以及丢失或者毁坏原始气象探测资料、伪造气象资料等事故的", []⟩
theorem rule_5b1655f14cd9_33 (e : Evidence) :
    review check_5b1655f14cd9_33 e = .matched ↔ supported check_5b1655f14cd9_33 e :=
  matched_iff check_5b1655f14cd9_33 e
example : tests check_5b1655f14cd9_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第三十条（节选）　国家机关及其工作人员在法律援助工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分;
履职行为处分核对
-/
def check_a6b504e9dcdb_30 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在法律援助工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_a6b504e9dcdb_30 (e : Evidence) :
    review check_a6b504e9dcdb_30 e = .matched ↔ supported check_a6b504e9dcdb_30 e :=
  matched_iff check_a6b504e9dcdb_30 e
example : tests check_a6b504e9dcdb_30 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第三十四条（节选）　教育、人力资源和社会保障行政部门及其他有关行政部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由主管部门或者监察机关按照管理权限，依法给予行政处分。
履职行为行政处分核对
-/
def check_19d7ba6ff740_34 : Rule := ⟨"", "由主管部门或者监察机关按照管理权限，依法给予行政处分", some "主管部门或者监察机关", none, .administrative,
    "教育、人力资源和社会保障行政部门及其他有关行政部门的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_19d7ba6ff740_34 (e : Evidence) :
    review check_19d7ba6ff740_34 e = .matched ↔ supported check_19d7ba6ff740_34 e :=
  matched_iff check_19d7ba6ff740_34 e
example : tests check_19d7ba6ff740_34 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第五十六条（节选）　县级以上人民政府文化和旅游主管部门以及其他有关部门的工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行保护管理职责，造成严重后果的；（二）不采取有效保护措施，造成列入代表性项目名录的项目失传的；（三）截留、挤占、挪用、贪污非物质文化遗产保护、保存经费的；（四）进行非物质文化遗产调查时侵犯调查对象风俗习惯，造成严重后果的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_3ff8b573fae6_56 : Rule := ⟨"县级以上人民政府文化和旅游主管部门以及其他有关部门的工作人员，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行保护管理职责，造成严重后果的", ["不采取有效保护措施，造成列入代表性项目名录的项目失传的", "截留、挤占、挪用、贪污非物质文化遗产保护、保存经费的", "进行非物质文化遗产调查时侵犯调查对象风俗习惯，造成严重后果的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_3ff8b573fae6_56 (e : Evidence) :
    review check_3ff8b573fae6_56 e = .matched ↔ supported check_3ff8b573fae6_56 e :=
  matched_iff check_3ff8b573fae6_56 e
example : tests check_3ff8b573fae6_56 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第五十二条（节选）　县级以上人民政府市场监督管理部门及机构以及其他管理部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）受理投诉、举报后不依法处理的；（二）泄露举报人信息或者举报内容的；（三）隐瞒、谎报、缓报食品安全事故的；（四）不履行食品安全监督管理职责，导致发生食品安全事故或者对食品安全事故不及时报告、处理的；（五）违法实施检查、实施行政强制措施的；（六）其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_7331dedaea1a_52 : Rule := ⟨"县级以上人民政府市场监督管理部门及机构以及其他管理部门违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "受理投诉、举报后不依法处理的", ["泄露举报人信息或者举报内容的", "隐瞒、谎报、缓报食品安全事故的", "不履行食品安全监督管理职责，导致发生食品安全事故或者对食品安全事故不及时报告、处理的", "违法实施检查、实施行政强制措施的", "其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_7331dedaea1a_52 (e : Evidence) :
    review check_7331dedaea1a_52 e = .matched ↔ supported check_7331dedaea1a_52 e :=
  matched_iff check_7331dedaea1a_52 e
example : tests check_7331dedaea1a_52 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第三十八条（节选）　违反本条例规定，县级以上人民政府及其有关部门、管委会及其工作人员有下列行为之一的，对有关责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）批准、审核同意禁止建设的项目或者活动的；（二）批准未经管委会审核的行政许可的；（三）超过允许容量接纳游客或者在没有安全保障的区域开展游览活动的；（四）未设置风景名胜区标志和路标、安全警示等标牌的；（五）从事以营利为目的的经营活动的；（六）将规划、管理和监督等行政管理职能委托给企业或者个人行使的；（七）允许管委会工作人员在风景名胜区内的企业兼职的；（八）未履行法定的监督检查职责或者发现违法行为未依法处置，造成严重后果的；（九）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_d24f97614274_38 : Rule := ⟨"违反本条例规定，县级以上人民政府及其有关部门、管委会及其工作人员", "对有关责任人员依法给予处分", none, some "有关责任人员", .discipline,
    "批准、审核同意禁止建设的项目或者活动的", ["批准未经管委会审核的行政许可的", "超过允许容量接纳游客或者在没有安全保障的区域开展游览活动的", "未设置风景名胜区标志和路标、安全警示等标牌的", "从事以营利为目的的经营活动的", "将规划、管理和监督等行政管理职能委托给企业或者个人行使的", "允许管委会工作人员在风景名胜区内的企业兼职的", "未履行法定的监督检查职责或者发现违法行为未依法处置，造成严重后果的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_d24f97614274_38 (e : Evidence) :
    review check_d24f97614274_38 e = .matched ↔ supported check_d24f97614274_38 e :=
  matched_iff check_d24f97614274_38 e
example : tests check_d24f97614274_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
