import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第三十二条（节选）　防汛指挥机构、水行政主管部门及其他有关部门有下列行为之一的，对其主管人员和直接责任人依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不执行防洪规划的；（二）截留、挤占、挪用防汛资金和物资的；（三）违法批准建设严重影响防洪的建筑物的；（四）不执行防汛抢险指令的；（五）滥用职权、玩忽职守、徇私舞弊，致使防汛抗洪工作遭受重大损失的。
列举行为行政处分核对
-/
def check_45377f78dd0a_32 : Rule := ⟨"防汛指挥机构、水行政主管部门及其他有关部门", "对其主管人员和直接责任人依法给予行政处分", none, some "其主管人员和直接责任人", .administrative,
    "不执行防洪规划的", ["截留、挤占、挪用防汛资金和物资的", "违法批准建设严重影响防洪的建筑物的", "不执行防汛抢险指令的", "滥用职权、玩忽职守、徇私舞弊，致使防汛抗洪工作遭受重大损失的"]⟩
theorem rule_45377f78dd0a_32 (e : Evidence) :
    review check_45377f78dd0a_32 e = .matched ↔ supported check_45377f78dd0a_32 e :=
  matched_iff check_45377f78dd0a_32 e
example : tests check_45377f78dd0a_32 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第二十八条（节选）　对见义勇为负有确认、保护、奖励职责的国家机关工作人员，贪污、挪用见义勇为保护奖励基金，或者滥用职权、玩忽职守、徇私枉法的，由有关部门依法给予处分；
履职行为处分核对
-/
def check_4596a561c399_28 : Rule := ⟨"", "由有关部门依法给予处分", some "有关部门", none, .discipline,
    "对见义勇为负有确认、保护、奖励职责的国家机关工作人员，贪污、挪用见义勇为保护奖励基金，或者滥用职权、玩忽职守、徇私枉法的", []⟩
theorem rule_4596a561c399_28 (e : Evidence) :
    review check_4596a561c399_28 e = .matched ↔ supported check_4596a561c399_28 e :=
  matched_iff check_4596a561c399_28 e
example : tests check_4596a561c399_28 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第二十四条（节选）　劳动和社会保障行政部门工作人员在监察工作中不认真履行职责、玩忽职守、滥用职权、徇私舞弊、索贿受贿的，由有权机关给予行政处分；
履职行为行政处分核对
-/
def check_30f10677ce82_24 : Rule := ⟨"", "由有权机关给予行政处分", some "有权机关", none, .administrative,
    "劳动和社会保障行政部门工作人员在监察工作中不认真履行职责、玩忽职守、滥用职权、徇私舞弊、索贿受贿的", []⟩
theorem rule_30f10677ce82_24 (e : Evidence) :
    review check_30f10677ce82_24 e = .matched ↔ supported check_30f10677ce82_24 e :=
  matched_iff check_30f10677ce82_24 e
example : tests check_30f10677ce82_24 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第三十一条（节选）　监督检查部门的工作人员滥用职权、玩忽职守、徇私舞弊或者泄露调查过程中知悉的商业秘密的，依法给予处分。
履职行为处分核对
-/
def check_4b3d5bda42de_31 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "监督检查部门的工作人员滥用职权、玩忽职守、徇私舞弊或者泄露调查过程中知悉的商业秘密的", []⟩
theorem rule_4b3d5bda42de_31 (e : Evidence) :
    review check_4b3d5bda42de_31 e = .matched ↔ supported check_4b3d5bda42de_31 e :=
  matched_iff check_4b3d5bda42de_31 e
example : tests check_4b3d5bda42de_31 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第六十三条（节选）　地方各级人民政府、有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）侵吞、挪用、私分、截留地质灾害防治、救灾经费、物资的；（二）未按照规定编制并公布地质灾害防治规划、年度地质灾害防治方案、突发地质灾害应急预案，或者未按照地质灾害防治规划、年度地质灾害防治方案、突发地质灾害应急预案要求落实防范应对措施，履行相关责任的；（三）批准应包含而未包含地质灾害危险性评估结果的可行性研究报告的；（四）编制国土空间规划时，未按照规定进行地质灾害危险性评估的；（五）给不符合条件的单位颁发地质灾害危险性评估资质证书或者地质灾害治理工程勘查、设计、施工、监理资质证书的；（六）迟报、谎报、瞒报、漏报或者授意他人迟报、谎报、瞒报以及阻碍他人报告有关地质灾害的信息，或者通报、报送、公布虚假信息，造成后果的；（七）未及时划定、公告地质灾害危险区，并设置警示标志标牌，造成后果的；（八）在地质灾害防治工作中有其他滥用职权、徇私舞弊、玩忽职守行为的。
列举行为处分核对
-/
def check_8e7ec063d542_63 : Rule := ⟨"地方各级人民政府、有关部门及其工作人员", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "侵吞、挪用、私分、截留地质灾害防治、救灾经费、物资的", ["未按照规定编制并公布地质灾害防治规划、年度地质灾害防治方案、突发地质灾害应急预案，或者未按照地质灾害防治规划、年度地质灾害防治方案、突发地质灾害应急预案要求落实防范应对措施，履行相关责任的", "批准应包含而未包含地质灾害危险性评估结果的可行性研究报告的", "编制国土空间规划时，未按照规定进行地质灾害危险性评估的", "给不符合条件的单位颁发地质灾害危险性评估资质证书或者地质灾害治理工程勘查、设计、施工、监理资质证书的", "迟报、谎报、瞒报、漏报或者授意他人迟报、谎报、瞒报以及阻碍他人报告有关地质灾害的信息，或者通报、报送、公布虚假信息，造成后果的", "未及时划定、公告地质灾害危险区，并设置警示标志标牌，造成后果的", "在地质灾害防治工作中有其他滥用职权、徇私舞弊、玩忽职守行为的"]⟩
theorem rule_8e7ec063d542_63 (e : Evidence) :
    review check_8e7ec063d542_63 e = .matched ↔ supported check_8e7ec063d542_63 e :=
  matched_iff check_8e7ec063d542_63 e
example : tests check_8e7ec063d542_63 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第六十四条（节选）　国家工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_a918762fe453_64 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_a918762fe453_64 (e : Evidence) :
    review check_a918762fe453_64 e = .matched ↔ supported check_a918762fe453_64 e :=
  matched_iff check_a918762fe453_64 e
example : tests check_a918762fe453_64 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第四十二条（节选）　林业主管部门和其他有关部门的工作人员、国有森林经营单位的主管人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予行政处分。
履职行为行政处分核对
-/
def check_0b15e21c1158_42 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "林业主管部门和其他有关部门的工作人员、国有森林经营单位的主管人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_0b15e21c1158_42 (e : Evidence) :
    review check_0b15e21c1158_42 e = .matched ↔ supported check_0b15e21c1158_42 e :=
  matched_iff check_0b15e21c1158_42 e
example : tests check_0b15e21c1158_42 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第五十九条（节选）　人力资源社会保障等有关行政部门、公共就业创业服务管理机构、基层公共就业创业服务平台及其工作人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_d6911ad3f3a7_59 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "人力资源社会保障等有关行政部门、公共就业创业服务管理机构、基层公共就业创业服务平台及其工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_d6911ad3f3a7_59 (e : Evidence) :
    review check_d6911ad3f3a7_59 e = .matched ↔ supported check_d6911ad3f3a7_59 e :=
  matched_iff check_d6911ad3f3a7_59 e
example : tests check_d6911ad3f3a7_59 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第四十八条（节选）　水行政主管部门和其他部门的工作人员有玩忽职守、滥用职权、徇私舞弊等行为，影响村镇供水安全的，依法给予行政处分;
履职行为行政处分核对
-/
def check_1bf635de57c3_48 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "水行政主管部门和其他部门的工作人员有玩忽职守、滥用职权、徇私舞弊等行为，影响村镇供水安全的", []⟩
theorem rule_1bf635de57c3_48 (e : Evidence) :
    review check_1bf635de57c3_48 e = .matched ↔ supported check_1bf635de57c3_48 e :=
  matched_iff check_1bf635de57c3_48 e
example : tests check_1bf635de57c3_48 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第四十八条（节选）　档案主管部门和其他有关部门及其工作人员违反本条例规定，不履行法定职责或者滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法依规给予处分。
履职行为处分核对
-/
def check_0228fd29d47e_48 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法依规给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "档案主管部门和其他有关部门及其工作人员违反本条例规定，不履行法定职责或者滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_0228fd29d47e_48 (e : Evidence) :
    review check_0228fd29d47e_48 e = .matched ↔ supported check_0228fd29d47e_48 e :=
  matched_iff check_0228fd29d47e_48 e
example : tests check_0228fd29d47e_48 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第三十二条（节选）　行政主管部门及其工作人员有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不执行已经批准的河道采砂规划、擅自修改河道采砂规划或者违反河道采砂规划组织采砂的；（二）不按照规定审批发放河道采砂许可证或者其他批准文件的；（三）不履行现场管理和监督检查职责，造成河道采砂秩序混乱、通航条件恶化或者发生重大责任事故的；（四）不按照规定的项目、范围和标准征收河道砂石资源费的；（五）截留、挪用河道砂石资源费的；（六）其他在河道采砂管理中玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_eed328498255_32 : Rule := ⟨"行政主管部门及其工作人员", "对负有责任的主管人员和其他直接责任人员依法给予行政处分", none, some "负有责任的主管人员和其他直接责任人员", .administrative,
    "不执行已经批准的河道采砂规划、擅自修改河道采砂规划或者违反河道采砂规划组织采砂的", ["不按照规定审批发放河道采砂许可证或者其他批准文件的", "不履行现场管理和监督检查职责，造成河道采砂秩序混乱、通航条件恶化或者发生重大责任事故的", "不按照规定的项目、范围和标准征收河道砂石资源费的", "截留、挪用河道砂石资源费的", "其他在河道采砂管理中玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_eed328498255_32 (e : Evidence) :
    review check_eed328498255_32 e = .matched ↔ supported check_eed328498255_32 e :=
  matched_iff check_eed328498255_32 e
example : tests check_eed328498255_32 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第七十二条（节选）　国家机关工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门依法给予行政处分；
履职行为行政处分核对
-/
def check_4ba3cd5029e6_72 : Rule := ⟨"", "由其所在单位或者上级主管部门依法给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "国家机关工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_4ba3cd5029e6_72 (e : Evidence) :
    review check_4ba3cd5029e6_72 e = .matched ↔ supported check_4ba3cd5029e6_72 e :=
  matched_iff check_4ba3cd5029e6_72 e
example : tests check_4ba3cd5029e6_72 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第四十七条（节选）　县级以上地方人民政府有关部门和受委托的自然保护地管理机构及其工作人员发现破坏湿地的违法行为或者接到对违法行为的举报，不予查处或者不依法查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_885e8e373a45_47 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上地方人民政府有关部门和受委托的自然保护地管理机构及其工作人员发现破坏湿地的违法行为或者接到对违法行为的举报，不予查处或者不依法查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的", []⟩
theorem rule_885e8e373a45_47 (e : Evidence) :
    review check_885e8e373a45_47 e = .matched ↔ supported check_885e8e373a45_47 e :=
  matched_iff check_885e8e373a45_47 e
example : tests check_885e8e373a45_47 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第五十五条（节选）　电力管理部门和其他相关部门及其工作人员在电力设施保护和供用电秩序维护中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
履职行为行政处分核对
-/
def check_3d0f2a230e2c_55 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "电力管理部门和其他相关部门及其工作人员在电力设施保护和供用电秩序维护中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_3d0f2a230e2c_55 (e : Evidence) :
    review check_3d0f2a230e2c_55 e = .matched ↔ supported check_3d0f2a230e2c_55 e :=
  matched_iff check_3d0f2a230e2c_55 e
example : tests check_3d0f2a230e2c_55 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第六十四条（节选）　赤水河流域地方各级人民政府、负有生态环境保护监督管理职责的部门、机构未履行本条例规定职责，有玩忽职守、滥用职权、徇私舞弊行为的，对负有责任的领导人员和直接责任人员依法给予处分；
履职行为处分核对
-/
def check_f328f43bb027_64 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "赤水河流域地方各级人民政府、负有生态环境保护监督管理职责的部门、机构未履行本条例规定职责，有玩忽职守、滥用职权、徇私舞弊行为的", []⟩
theorem rule_f328f43bb027_64 (e : Evidence) :
    review check_f328f43bb027_64 e = .matched ↔ supported check_f328f43bb027_64 e :=
  matched_iff check_f328f43bb027_64 e
example : tests check_f328f43bb027_64 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第四十二条（节选）　劳动保障部门或者有关部门的工作人员在协调处理因签订集体合同发生争议或者审查集体合同过程中，滥用职权、玩忽职守的，由劳动保障部门或者有关部门给予行政处分。
履职行为行政处分核对
-/
def check_88b13df21348_42 : Rule := ⟨"", "由劳动保障部门或者有关部门给予行政处分", some "劳动保障部门或者有关部门", none, .administrative,
    "劳动保障部门或者有关部门的工作人员在协调处理因签订集体合同发生争议或者审查集体合同过程中，滥用职权、玩忽职守的", []⟩
theorem rule_88b13df21348_42 (e : Evidence) :
    review check_88b13df21348_42 e = .matched ↔ supported check_88b13df21348_42 e :=
  matched_iff check_88b13df21348_42 e
example : tests check_88b13df21348_42 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第四十一条（节选）　财政部门和其他有关部门工作人员在非税收入监督管理工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关对直接负责的主管人员及其直接责任人员依法给予处分。
履职行为处分核对
-/
def check_9285a0a8458d_41 : Rule := ⟨"", "由有权机关对直接负责的主管人员及其直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员及其直接责任人员", .discipline,
    "财政部门和其他有关部门工作人员在非税收入监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_9285a0a8458d_41 (e : Evidence) :
    review check_9285a0a8458d_41 e = .matched ↔ supported check_9285a0a8458d_41 e :=
  matched_iff check_9285a0a8458d_41 e
example : tests check_9285a0a8458d_41 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
