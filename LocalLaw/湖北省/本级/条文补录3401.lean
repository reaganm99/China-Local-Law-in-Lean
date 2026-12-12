import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第四十六条（节选）　国家机关及其工作人员违反本条例规定，有下列行为之一的，由其主管机关或者监察机关依法对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任：（一）不按照规定制定、调整价格和收费标准的；（二）不按照规定实施定价成本监审、公开成本监审结论，或者弄虚作假导致成本监审结论失真的；（三）不按照规定开展价格监测预警、发布监测预警信息的；（四）违法干预政府定价机构及其工作人员履行法定职责的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_6de1381e0511_46 : Rule := ⟨"国家机关及其工作人员违反本条例规定，", "由其主管机关或者监察机关依法对直接负责的主管人员和其他直接责任人员给予行政处分", some "其主管机关或者监察机关", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "不按照规定制定、调整价格和收费标准的", ["不按照规定实施定价成本监审、公开成本监审结论，或者弄虚作假导致成本监审结论失真的", "不按照规定开展价格监测预警、发布监测预警信息的", "违法干预政府定价机构及其工作人员履行法定职责的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_6de1381e0511_46 (e : Evidence) :
    review check_6de1381e0511_46 e = .matched ↔ supported check_6de1381e0511_46 e :=
  matched_iff check_6de1381e0511_46 e
example : tests check_6de1381e0511_46 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第四十条（节选）　信息化主管部门及其他有关部门的工作人员在信息化监督管理工作中有徇私舞弊、滥用职权、玩忽职守行为的，由有关部门依法给予处分。
履职行为处分核对
-/
def check_fc111b2819ed_40 : Rule := ⟨"", "由有关部门依法给予处分", some "有关部门", none, .discipline,
    "信息化主管部门及其他有关部门的工作人员在信息化监督管理工作中有徇私舞弊、滥用职权、玩忽职守行为的", []⟩
theorem rule_fc111b2819ed_40 (e : Evidence) :
    review check_fc111b2819ed_40 e = .matched ↔ supported check_fc111b2819ed_40 e :=
  matched_iff check_fc111b2819ed_40 e
example : tests check_fc111b2819ed_40 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第三十八条（节选）　国家工作人员在农村公路建设、养护和管理等工作中玩忽职守、滥用职权、徇私舞弊的，依法给予行政处分。
履职行为行政处分核对
-/
def check_d1ff492bedb4_38 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "国家工作人员在农村公路建设、养护和管理等工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_d1ff492bedb4_38 (e : Evidence) :
    review check_d1ff492bedb4_38 e = .matched ↔ supported check_d1ff492bedb4_38 e :=
  matched_iff check_d1ff492bedb4_38 e
example : tests check_d1ff492bedb4_38 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第五十九条（节选）　国家机关及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）违反法定条件和程序办理司法鉴定机构、司法鉴定人登记的；（二）收受或者索取司法鉴定机构、司法鉴定人财物或者谋取其他不正当利益的；（三）收到投诉举报或者发现违法行为线索，不及时履行调查处理和监督职责的；（四）非法干预司法鉴定机构、司法鉴定人依法独立开展司法鉴定活动的;（五）其他滥用职权、玩忽职守、徇私舞弊情形的。
列举行为处分核对
-/
def check_8d9affa2c75a_59 : Rule := ⟨"国家机关及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反法定条件和程序办理司法鉴定机构、司法鉴定人登记的", ["收受或者索取司法鉴定机构、司法鉴定人财物或者谋取其他不正当利益的", "收到投诉举报或者发现违法行为线索，不及时履行调查处理和监督职责的", "非法干预司法鉴定机构、司法鉴定人依法独立开展司法鉴定活动的", "其他滥用职权、玩忽职守、徇私舞弊情形的"]⟩
theorem rule_8d9affa2c75a_59 (e : Evidence) :
    review check_8d9affa2c75a_59 e = .matched ↔ supported check_8d9affa2c75a_59 e :=
  matched_iff check_8d9affa2c75a_59 e
example : tests check_8d9affa2c75a_59 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第五十八条（节选）　国家机关及其工作人员违反本条例规定，有下列情形之一的，由其主管机关或者监察机关依法对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定开展土壤环境质量状况普查、调查的；（二）未依法实行土壤污染防治工作目标责任考核评价制度的；（三）未按照规定监测、监控和督查的；（四）违反产业政策批准项目建设、造成土壤污染的；（五）应当停止审批新增污染物建设项目的环境影响评价文件而未停止审批的；（六）违法批准土壤污染控制计划或者修复方案的；（七）违法批准占用农产品产地的；（八）违法办理建设用地供地手续的；（九）未依法履行信息公开义务的；（十）其他不依法履行职责的行为。
列举行为处分核对
-/
def check_b306c911ce54_58 : Rule := ⟨"国家机关及其工作人员违反本条例规定，", "由其主管机关或者监察机关依法对直接负责的主管人员和其他直接责任人员给予处分", some "其主管机关或者监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定开展土壤环境质量状况普查、调查的", ["未依法实行土壤污染防治工作目标责任考核评价制度的", "未按照规定监测、监控和督查的", "违反产业政策批准项目建设、造成土壤污染的", "应当停止审批新增污染物建设项目的环境影响评价文件而未停止审批的", "违法批准土壤污染控制计划或者修复方案的", "违法批准占用农产品产地的", "违法办理建设用地供地手续的", "未依法履行信息公开义务的", "其他不依法履行职责的行为"]⟩
theorem rule_b306c911ce54_58 (e : Evidence) :
    review check_b306c911ce54_58 e = .matched ↔ supported check_b306c911ce54_58 e :=
  matched_iff check_b306c911ce54_58 e
example : tests check_b306c911ce54_58 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第五十三条（节选）　国家机关及其工作人员在地方金融监督管理工作中玩忽职守、滥用职权、徇私舞弊的，由其主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_4f44de9d7fdf_53 : Rule := ⟨"", "由其主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "其主管机关或者监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在地方金融监督管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_4f44de9d7fdf_53 (e : Evidence) :
    review check_4f44de9d7fdf_53 e = .matched ↔ supported check_4f44de9d7fdf_53 e :=
  matched_iff check_4f44de9d7fdf_53 e
example : tests check_4f44de9d7fdf_53 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第四十一条（节选）　国家机关及其工作人员违反本条例，有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定落实天然林应保尽保责任的；（二）未按照规定编制和组织实施天然林保护规划及实施方案的；（三）未按照规定审核批准森林抚育作业设计的；（四）因违法决策或者未依法履行监管职责等导致天然林受到毁坏的；（五）挤占、截留、挪用天然林保护相关补助补偿资金的；（六）发现违法行为或者接到违法行为的举报后不予查处的；（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_a4ed74d30762_41 : Rule := ⟨"国家机关及其工作人员违反本条例，", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "未按照规定落实天然林应保尽保责任的", ["未按照规定编制和组织实施天然林保护规划及实施方案的", "未按照规定审核批准森林抚育作业设计的", "因违法决策或者未依法履行监管职责等导致天然林受到毁坏的", "挤占、截留、挪用天然林保护相关补助补偿资金的", "发现违法行为或者接到违法行为的举报后不予查处的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_a4ed74d30762_41 (e : Evidence) :
    review check_a4ed74d30762_41 e = .matched ↔ supported check_a4ed74d30762_41 e :=
  matched_iff check_a4ed74d30762_41 e
example : tests check_a4ed74d30762_41 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第十八条（节选）　语言文字工作部门和其他有关部门及其工作人员不依法履行职责或者滥用职权的，由所在单位或者上级主管部门对主要负责人和直接责任人依法给予行政处分。
履职行为行政处分核对
-/
def check_bedfb3cb109e_18 : Rule := ⟨"", "由所在单位或者上级主管部门对主要负责人和直接责任人依法给予行政处分", some "所在单位或者上级主管部门", some "主要负责人和直接责任人", .administrative,
    "语言文字工作部门和其他有关部门及其工作人员不依法履行职责或者滥用职权的", []⟩
theorem rule_bedfb3cb109e_18 (e : Evidence) :
    review check_bedfb3cb109e_18 e = .matched ↔ supported check_bedfb3cb109e_18 e :=
  matched_iff check_bedfb3cb109e_18 e
example : tests check_bedfb3cb109e_18 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第二十五条（节选）　国家机关及其工作人员违反本办法规定，有下列情形之一的，由其主管机关或者监察机关依法对负有责任的领导人员和直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）不依法编制水土保持规划的；（二）不依法划定水土流失重点预防区、重点治理区等区域并向社会公告的；（三）不依法批准水土保持方案的；（四）不依法查处违反水土保持法律、法规行为的；（五）不依法公开水土保持有关信息的；（六）其他不依法履行水土保持工作职责的情形。
列举行为处分核对
-/
def check_278d154d3bcf_25 : Rule := ⟨"国家机关及其工作人员违反本办法规定，", "由其主管机关或者监察机关依法对负有责任的领导人员和直接责任人员给予处分", some "其主管机关或者监察机关", some "负有责任的领导人员和直接责任人员", .discipline,
    "不依法编制水土保持规划的", ["不依法划定水土流失重点预防区、重点治理区等区域并向社会公告的", "不依法批准水土保持方案的", "不依法查处违反水土保持法律、法规行为的", "不依法公开水土保持有关信息的", "其他不依法履行水土保持工作职责的情形"]⟩
theorem rule_278d154d3bcf_25 (e : Evidence) :
    review check_278d154d3bcf_25 e = .matched ↔ supported check_278d154d3bcf_25 e :=
  matched_iff check_278d154d3bcf_25 e
example : tests check_278d154d3bcf_25 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第三十八条（节选）　国家机关及其工作人员在烟草专卖行政管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；
履职行为处分核对
-/
def check_2ebef7767791_38 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关及其工作人员在烟草专卖行政管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_2ebef7767791_38 (e : Evidence) :
    review check_2ebef7767791_38 e = .matched ↔ supported check_2ebef7767791_38 e :=
  matched_iff check_2ebef7767791_38 e
example : tests check_2ebef7767791_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第四十九条（节选）　节能行政主管部门和其他有关部门工作人员在节能监督管理工作中有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对不符合条件的节能评估报告予以审查通过的；（二）对未经节能审查或者审查未通过的政府投资项目予以批准建设的；（三）干扰监督检查对象的合法生产经营活动，向监督检查对象收取费用或者谋取其他非法利益的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_60eb3371f326_49 : Rule := ⟨"节能行政主管部门和其他有关部门工作人员在节能监督管理工作中", "依法给予行政处分", none, none, .administrative,
    "对不符合条件的节能评估报告予以审查通过的", ["对未经节能审查或者审查未通过的政府投资项目予以批准建设的", "干扰监督检查对象的合法生产经营活动，向监督检查对象收取费用或者谋取其他非法利益的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_60eb3371f326_49 (e : Evidence) :
    review check_60eb3371f326_49 e = .matched ↔ supported check_60eb3371f326_49 e :=
  matched_iff check_60eb3371f326_49 e
example : tests check_60eb3371f326_49 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第五十二条（节选）　国家机关及其工作人员在广播电视管理和相关公共服务工作中违法行使职权或者不依法履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_361ff688f952_52 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在广播电视管理和相关公共服务工作中违法行使职权或者不依法履行职责的", []⟩
theorem rule_361ff688f952_52 (e : Evidence) :
    review check_361ff688f952_52 e = .matched ↔ supported check_361ff688f952_52 e :=
  matched_iff check_361ff688f952_52 e
example : tests check_361ff688f952_52 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第五十八条（节选）　建设行政主管部门和有关部门的工作人员在建筑市场监督管理工作中有下列行为之一的，由其所在单位或者上级主管部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不具备资质、资格条件的单位和个人颁发资质、资格证书的；（二）对不具备施工条件的工程颁发施工许可证的；（三）对符合法定条件的申请人未在规定期限内颁发资质、资格证书的；（四）发现违法行为不及时查处的；（五）在监督检查工作中索取或者接受管理对象的财物，或者谋取其他利益的；（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_6f4ef5f0be3e_58 : Rule := ⟨"建设行政主管部门和有关部门的工作人员在建筑市场监督管理工作中", "由其所在单位或者上级主管部门依法给予处分", some "其所在单位或者上级主管部门", none, .discipline,
    "对不具备资质、资格条件的单位和个人颁发资质、资格证书的", ["对不具备施工条件的工程颁发施工许可证的", "对符合法定条件的申请人未在规定期限内颁发资质、资格证书的", "发现违法行为不及时查处的", "在监督检查工作中索取或者接受管理对象的财物，或者谋取其他利益的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_6f4ef5f0be3e_58 (e : Evidence) :
    review check_6f4ef5f0be3e_58 e = .matched ↔ supported check_6f4ef5f0be3e_58 e :=
  matched_iff check_6f4ef5f0be3e_58 e
example : tests check_6f4ef5f0be3e_58 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文节选
第三十五条（节选）　国家机关及其工作人员有下列行为之一的，依法对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定进行气候资源综合调查评估、编制气候资源区划和气候资源保护和利用规划的；（二）在气候资源保护区域内批准建设破坏气候资源的项目的；（三）未按照规定将气候可行性论证报告作为项目审查内容的；（四）未按照规定对可能影响气候变化或者侵害公众气候环境权益的气候资源利用项目组织听证的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_abc73e5515db_35 : Rule := ⟨"国家机关及其工作人员", "依法对直接负责的主管人员和其他直接责任人员给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定进行气候资源综合调查评估、编制气候资源区划和气候资源保护和利用规划的", ["在气候资源保护区域内批准建设破坏气候资源的项目的", "未按照规定将气候可行性论证报告作为项目审查内容的", "未按照规定对可能影响气候变化或者侵害公众气候环境权益的气候资源利用项目组织听证的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_abc73e5515db_35 (e : Evidence) :
    review check_abc73e5515db_35 e = .matched ↔ supported check_abc73e5515db_35 e :=
  matched_iff check_abc73e5515db_35 e
example : tests check_abc73e5515db_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第三十七条（节选）　国家机关及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不执行已经批准的河道采砂规划，擅自修改河道采砂规划或者违反河道采砂规划批准采砂的；（二）不履行河道采砂监督管理职责，造成河道采砂管理秩序混乱或者重大责任事故的；（三）不按照规定审批发放河道采砂许可证或者其他批准文件的；（四）不按照规定征收砂石矿业权出让收益，致使国家资源流失的；（五）截留、挪用砂石矿业权出让收益的；（六）违反规定参与河道采砂经营活动或者纵容、包庇河道采砂违法行为的；（七）擅自利用因整治疏浚河道、航道、涉水工程所产生的砂石的；（八）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_4eae8bf072a2_37 : Rule := ⟨"国家机关及其工作人员", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "不执行已经批准的河道采砂规划，擅自修改河道采砂规划或者违反河道采砂规划批准采砂的", ["不履行河道采砂监督管理职责，造成河道采砂管理秩序混乱或者重大责任事故的", "不按照规定审批发放河道采砂许可证或者其他批准文件的", "不按照规定征收砂石矿业权出让收益，致使国家资源流失的", "截留、挪用砂石矿业权出让收益的", "违反规定参与河道采砂经营活动或者纵容、包庇河道采砂违法行为的", "擅自利用因整治疏浚河道、航道、涉水工程所产生的砂石的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_4eae8bf072a2_37 (e : Evidence) :
    review check_4eae8bf072a2_37 e = .matched ↔ supported check_4eae8bf072a2_37 e :=
  matched_iff check_4eae8bf072a2_37 e
example : tests check_4eae8bf072a2_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第四十七条（节选）　交通主管部门、运管机构和其他有关部门及其工作人员有下列行为之一的，对责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反本条例规定核发道路运输经营许可证件的；（二）参与或者变相参与道路运输经营、道路运输相关业务的；（三）发现违法行为不依法查处的；（四）对投诉超过规定期限未作出处理、答复的；（五）刁难当事人、乱收费或者索贿受贿的；（六）其他违法行为。
列举行为处分核对
-/
def check_6c94a8a8a5c2_47 : Rule := ⟨"交通主管部门、运管机构和其他有关部门及其工作人员", "对责任人员依法给予处分", none, some "责任人员", .discipline,
    "违反本条例规定核发道路运输经营许可证件的", ["参与或者变相参与道路运输经营、道路运输相关业务的", "发现违法行为不依法查处的", "对投诉超过规定期限未作出处理、答复的", "刁难当事人、乱收费或者索贿受贿的", "其他违法行为"]⟩
theorem rule_6c94a8a8a5c2_47 (e : Evidence) :
    review check_6c94a8a8a5c2_47 e = .matched ↔ supported check_6c94a8a8a5c2_47 e :=
  matched_iff check_6c94a8a8a5c2_47 e
example : tests check_6c94a8a8a5c2_47 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第五十五条（节选）　县级以上人民政府、有关主管部门和非物质文化遗产保护工作机构的工作人员，违反本条例规定，有下列行为之一的，由主管部门或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行保护管理职责的；（二）在非物质文化遗产代表性项目和保护单位、代表性传承人评审认定过程中弄虚作假、徇私舞弊的；（三）不采取有效保护措施，造成濒危非物质文化遗产失传的；（四）贪污、挪用非物质文化遗产保护、保存经费的；（五）其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_2bdfbe7f95fd_55 : Rule := ⟨"县级以上人民政府、有关主管部门和非物质文化遗产保护工作机构的工作人员，违反本条例规定，", "由主管部门或者监察机关依法给予处分", some "主管部门或者监察机关", none, .discipline,
    "不履行保护管理职责的", ["在非物质文化遗产代表性项目和保护单位、代表性传承人评审认定过程中弄虚作假、徇私舞弊的", "不采取有效保护措施，造成濒危非物质文化遗产失传的", "贪污、挪用非物质文化遗产保护、保存经费的", "其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_2bdfbe7f95fd_55 (e : Evidence) :
    review check_2bdfbe7f95fd_55 e = .matched ↔ supported check_2bdfbe7f95fd_55 e :=
  matched_iff check_2bdfbe7f95fd_55 e
example : tests check_2bdfbe7f95fd_55 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
