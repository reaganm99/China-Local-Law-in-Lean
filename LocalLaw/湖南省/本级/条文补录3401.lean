import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第二十四条（节选）　违反本条例规定，各级人民政府和县级以上人民政府交通运输主管部门直接负责的主管人员和其他直接责任人员有下列行为之一的，给予行政处分；构成犯罪的，依法追究刑事责任：（一）未依法履行乡村公路建设、养护和管理职责的；（二）截留、侵占、挪用乡村公路建设、养护资金的；（三）其他玩忽职守、徇私舞弊、滥用职权的。
列举行为行政处分核对
-/
def check_d40ee9839b61_24 : Rule := ⟨"违反本条例规定，各级人民政府和县级以上人民政府交通运输主管部门直接负责的主管人员和其他直接责任人员", "给予行政处分", none, none, .administrative,
    "未依法履行乡村公路建设、养护和管理职责的", ["截留、侵占、挪用乡村公路建设、养护资金的", "其他玩忽职守、徇私舞弊、滥用职权的"]⟩
theorem rule_d40ee9839b61_24 (e : Evidence) :
    review check_d40ee9839b61_24 e = .matched ↔ supported check_d40ee9839b61_24 e :=
  matched_iff check_d40ee9839b61_24 e
example : tests check_d40ee9839b61_24 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第三十二条（节选）　人力资源社会保障部门或者有关部门工作人员在人力资源市场工作中有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违法作出行政许可决定的；（二）接到举报、投诉不依法及时处理的；（三）索取或者收受他人财物或者谋取其他非法利益的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_06004adb6b71_32 : Rule := ⟨"人力资源社会保障部门或者有关部门工作人员在人力资源市场工作中", "依法给予行政处分", none, none, .administrative,
    "违法作出行政许可决定的", ["接到举报、投诉不依法及时处理的", "索取或者收受他人财物或者谋取其他非法利益的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_06004adb6b71_32 (e : Evidence) :
    review check_06004adb6b71_32 e = .matched ↔ supported check_06004adb6b71_32 e :=
  matched_iff check_06004adb6b71_32 e
example : tests check_06004adb6b71_32 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第四十七条（节选）　国家机关及其工作人员在地方金融监督管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_3267d4dc36fb_47 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关及其工作人员在地方金融监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_3267d4dc36fb_47 (e : Evidence) :
    review check_3267d4dc36fb_47 e = .matched ↔ supported check_3267d4dc36fb_47 e :=
  matched_iff check_3267d4dc36fb_47 e
example : tests check_3267d4dc36fb_47 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第三十七条（节选）　各级人民政府、县级以上人民政府生态环境保护主管部门和其他负有大气环境保护监督管理职责的主管部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）包庇大气污染违法行为的；（二）未依法作出责令停产、限产决定的；（三）发现或者接到举报未及时查处大气污染违法行为的；（四）未依法公开大气环境信息或者公布虚假大气环境信息的；（五）其他滥用职权、玩忽职守、徇私舞弊、弄虚作假的行为。
列举行为行政处分核对
-/
def check_f247cf0f2efd_37 : Rule := ⟨"各级人民政府、县级以上人民政府生态环境保护主管部门和其他负有大气环境保护监督管理职责的主管部门", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "包庇大气污染违法行为的", ["未依法作出责令停产、限产决定的", "发现或者接到举报未及时查处大气污染违法行为的", "未依法公开大气环境信息或者公布虚假大气环境信息的", "其他滥用职权、玩忽职守、徇私舞弊、弄虚作假的行为"]⟩
theorem rule_f247cf0f2efd_37 (e : Evidence) :
    review check_f247cf0f2efd_37 e = .matched ↔ supported check_f247cf0f2efd_37 e :=
  matched_iff check_f247cf0f2efd_37 e
example : tests check_f247cf0f2efd_37 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第二十八条（节选）　违反本办法第七条第一款规定，城市规划主管部门未按照要求在规划条件中确定配套建设公共文化设施内容的、未对建设工程是否符合规划条件依法予以核实的，由本级人民政府、上级人民政府城市规划主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_09ac27ab7732_28 : Rule := ⟨"", "由本级人民政府、上级人民政府城市规划主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "本级人民政府、上级人民政府城市规划主管部门或者监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本办法第七条第一款规定，城市规划主管部门未按照要求在规划条件中确定配套建设公共文化设施内容的、未对建设工程是否符合规划条件依法予以核实的", []⟩
theorem rule_09ac27ab7732_28 (e : Evidence) :
    review check_09ac27ab7732_28 e = .matched ↔ supported check_09ac27ab7732_28 e :=
  matched_iff check_09ac27ab7732_28 e
example : tests check_09ac27ab7732_28 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文节选
第二十五条（节选）　国家机关工作人员在土壤污染防治工作中徇私舞弊、滥用职权、玩忽职守的，依法给予处分。
履职行为处分核对
-/
def check_08778ddacb4f_25 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关工作人员在土壤污染防治工作中徇私舞弊、滥用职权、玩忽职守的", []⟩
theorem rule_08778ddacb4f_25 (e : Evidence) :
    review check_08778ddacb4f_25 e = .matched ↔ supported check_08778ddacb4f_25 e :=
  matched_iff check_08778ddacb4f_25 e
example : tests check_08778ddacb4f_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第二十六条（节选）　县级以上人民政府及其有关部门在非物质文化遗产保护、保存工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违法批准境外组织或者个人在本省行政区域内进行非物质文化遗产调查的；（二）违反法定条件和程序认定非物质文化遗产代表性项目、保护单位或者代表性传承人的；（三）不依法制定非物质文化遗产代表性项目保护规划，或者不对保护规划的实施进行监督检查，造成严重后果的；（四）其他玩忽职守、徇私舞弊、滥用职权的行为。
列举行为行政处分核对
-/
def check_026da5afed9f_26 : Rule := ⟨"县级以上人民政府及其有关部门在非物质文化遗产保护、保存工作中", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "违法批准境外组织或者个人在本省行政区域内进行非物质文化遗产调查的", ["违反法定条件和程序认定非物质文化遗产代表性项目、保护单位或者代表性传承人的", "不依法制定非物质文化遗产代表性项目保护规划，或者不对保护规划的实施进行监督检查，造成严重后果的", "其他玩忽职守、徇私舞弊、滥用职权的行为"]⟩
theorem rule_026da5afed9f_26 (e : Evidence) :
    review check_026da5afed9f_26 e = .matched ↔ supported check_026da5afed9f_26 e :=
  matched_iff check_026da5afed9f_26 e
example : tests check_026da5afed9f_26 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
原文节选
第十四条（节选）　县级以上人民政府及其相关主管部门、乡镇人民政府、街道办事处以及居民委员会、村民委员会的相关责任人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_908427f30307_14 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "县级以上人民政府及其相关主管部门、乡镇人民政府、街道办事处以及居民委员会、村民委员会的相关责任人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_908427f30307_14 (e : Evidence) :
    review check_908427f30307_14 e = .matched ↔ supported check_908427f30307_14 e :=
  matched_iff check_908427f30307_14 e
example : tests check_908427f30307_14 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省政府投资建设工程造价管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c82301900679b9256bc6
原文节选
第九条（节选）　县级以上人民政府有关行政主管部门和建设单位及其工作人员，在政府投资建设工程造价管理工作中滥用职权、玩忽职守、徇私舞弊的，对负有直接责任的主管人员和其他直接责任人员依法给予处分；
履职行为处分核对
-/
def check_e135cb7ebf43_9 : Rule := ⟨"", "对负有直接责任的主管人员和其他直接责任人员依法给予处分", none, some "负有直接责任的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府有关行政主管部门和建设单位及其工作人员，在政府投资建设工程造价管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_e135cb7ebf43_9 (e : Evidence) :
    review check_e135cb7ebf43_9 e = .matched ↔ supported check_e135cb7ebf43_9 e :=
  matched_iff check_e135cb7ebf43_9 e
example : tests check_e135cb7ebf43_9 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第五十三条（节选）　国家机关及其工作人员在数据工作中滥用职权、玩忽职守、徇私舞弊的，由有权部门对其直接负责的主管人员和其他责任人员依法给予处分。
履职行为处分核对
-/
def check_466adab482f1_53 : Rule := ⟨"", "由有权部门对其直接负责的主管人员和其他责任人员依法给予处分", some "有权部门", some "其直接负责的主管人员和其他责任人员", .discipline,
    "国家机关及其工作人员在数据工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_466adab482f1_53 (e : Evidence) :
    review check_466adab482f1_53 e = .matched ↔ supported check_466adab482f1_53 e :=
  matched_iff check_466adab482f1_53 e
example : tests check_466adab482f1_53 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第四十二条（节选）　国家行政机关人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，依法给予行政处分。
履职行为行政处分核对
-/
def check_62f449e0197c_42 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "国家行政机关人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_62f449e0197c_42 (e : Evidence) :
    review check_62f449e0197c_42 e = .matched ↔ supported check_62f449e0197c_42 e :=
  matched_iff check_62f449e0197c_42 e
example : tests check_62f449e0197c_42 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第三十条（节选）　县级以上人民政府墙体材料行政主管部门及墙体材料改革管理机构工作人员滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级主管部门依法给予行政处分;
履职行为行政处分核对
-/
def check_3c67da2c6372_30 : Rule := ⟨"", "由其所在单位或者上级主管部门依法给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "县级以上人民政府墙体材料行政主管部门及墙体材料改革管理机构工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_3c67da2c6372_30 (e : Evidence) :
    review check_3c67da2c6372_30 e = .matched ↔ supported check_3c67da2c6372_30 e :=
  matched_iff check_3c67da2c6372_30 e
example : tests check_3c67da2c6372_30 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省植物园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939ff72e1863
原文节选
第十九条（节选）　国家工作人员在植物园的规划、建设、保护和管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_40bd4deff2af_19 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在植物园的规划、建设、保护和管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_40bd4deff2af_19 (e : Evidence) :
    review check_40bd4deff2af_19 e = .matched ↔ supported check_40bd4deff2af_19 e :=
  matched_iff check_40bd4deff2af_19 e
example : tests check_40bd4deff2af_19 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第三十七条（节选）　国家机关及其工作人员违反本条例，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自修改河道采砂规划或者违反河道采砂规划、年度采砂实施方案批准采砂的；（二）不按照规定审批发放河道采砂许可证的；（三）根据防汛抗洪需要所采砂石未按照防洪物资管理规定使用的；（四）违反规定批准销售因河道整治、航道整治和清淤疏浚等活动产生的砂石的；（五）不履行河道采砂监督管理职责，造成重大责任事故的；（六）违反规定参与河道采砂经营活动或者纵容、包庇河道采砂违法行为的；（七）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_21f949f58c39_37 : Rule := ⟨"国家机关及其工作人员违反本条例，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "擅自修改河道采砂规划或者违反河道采砂规划、年度采砂实施方案批准采砂的", ["不按照规定审批发放河道采砂许可证的", "根据防汛抗洪需要所采砂石未按照防洪物资管理规定使用的", "违反规定批准销售因河道整治、航道整治和清淤疏浚等活动产生的砂石的", "不履行河道采砂监督管理职责，造成重大责任事故的", "违反规定参与河道采砂经营活动或者纵容、包庇河道采砂违法行为的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_21f949f58c39_37 (e : Evidence) :
    review check_21f949f58c39_37 e = .matched ↔ supported check_21f949f58c39_37 e :=
  matched_iff check_21f949f58c39_37 e
example : tests check_21f949f58c39_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第三十二条（节选）　人民法院、人民检察院、司法行政部门和其他有关行政部门工作人员在法律援助工作中滥用职权、玩忽职守、徇私舞弊的，依法给予行政处分。
履职行为行政处分核对
-/
def check_750fb3fb3356_32 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "人民法院、人民检察院、司法行政部门和其他有关行政部门工作人员在法律援助工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_750fb3fb3356_32 (e : Evidence) :
    review check_750fb3fb3356_32 e = .matched ↔ supported check_750fb3fb3356_32 e :=
  matched_iff check_750fb3fb3356_32 e
example : tests check_750fb3fb3356_32 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第三十四条（节选）　省、洞庭湖区设区的市或者县（市、区）人民政府水行政主管部门或者其他有关行政管理部门的工作人员在洞庭湖区水利管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_ef5783cf724e_34 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "省、洞庭湖区设区的市或者县（市、区）人民政府水行政主管部门或者其他有关行政管理部门的工作人员在洞庭湖区水利管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_ef5783cf724e_34 (e : Evidence) :
    review check_ef5783cf724e_34 e = .matched ↔ supported check_ef5783cf724e_34 e :=
  matched_iff check_ef5783cf724e_34 e
example : tests check_ef5783cf724e_34 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第六十七条（节选）　履行市场监督管理职责的部门和其他有关行政管理部门工作人员在处理消费纠纷、查处侵害消费者合法权益违法行为的工作中玩忽职守、徇私舞弊、滥用职权的，依法给予行政处分；
履职行为行政处分核对
-/
def check_9719d3949c56_67 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "履行市场监督管理职责的部门和其他有关行政管理部门工作人员在处理消费纠纷、查处侵害消费者合法权益违法行为的工作中玩忽职守、徇私舞弊、滥用职权的", []⟩
theorem rule_9719d3949c56_67 (e : Evidence) :
    review check_9719d3949c56_67 e = .matched ↔ supported check_9719d3949c56_67 e :=
  matched_iff check_9719d3949c56_67 e
example : tests check_9719d3949c56_67 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第六十九条（节选）　湘江流域县级以上人民政府、有关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行供水安全监测、报告、预警职责，或者发生供水安全事故后不及时采取应急措施的；（二）不履行水污染物排放总量削减、控制职责，或者不依法责令拆除、关闭违法设施的；（三）不执行取水总量控制制度的；（四）不履行水资源调度职责的；（五）不履行水功能区、排污口（渠）管理职责的；（六）不履行监测职责或者发布虚假监测信息的；（七）不履行本条例规定的其他职责，玩忽职守、滥用职权、徇私舞弊的。
列举行为处分核对
-/
def check_e44140fc931c_69 : Rule := ⟨"湘江流域县级以上人民政府、有关部门及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行供水安全监测、报告、预警职责，或者发生供水安全事故后不及时采取应急措施的", ["不履行水污染物排放总量削减、控制职责，或者不依法责令拆除、关闭违法设施的", "不执行取水总量控制制度的", "不履行水资源调度职责的", "不履行水功能区、排污口（渠）管理职责的", "不履行监测职责或者发布虚假监测信息的", "不履行本条例规定的其他职责，玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_e44140fc931c_69 (e : Evidence) :
    review check_e44140fc931c_69 e = .matched ↔ supported check_e44140fc931c_69 e :=
  matched_iff check_e44140fc931c_69 e
example : tests check_e44140fc931c_69 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第三十四条（节选）　燃气主管部门和其他有关部门的工作人员，在燃气监督管理活动中，玩忽职守、滥用职权、徇私舞弊的，由所在单位或者其他有关行政主管部门依法给予行政处分。
履职行为行政处分核对
-/
def check_f34796336f02_34 : Rule := ⟨"", "由所在单位或者其他有关行政主管部门依法给予行政处分", some "所在单位或者其他有关行政主管部门", none, .administrative,
    "燃气主管部门和其他有关部门的工作人员，在燃气监督管理活动中，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_f34796336f02_34 (e : Evidence) :
    review check_f34796336f02_34 e = .matched ↔ supported check_f34796336f02_34 e :=
  matched_iff check_f34796336f02_34 e
example : tests check_f34796336f02_34 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第四十七条（节选）　电力行政主管部门和其他有关部门有下列行为之一的，由人民政府或者其行政监察部门对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反法定的条件、程序实施行政许可的；（二）对盗窃、危害电力设施和窃电行为不依法查处的；（三）对电力企业违反本条例的行为不依法查处的；（四）从电力设施保护和供用电秩序维护监督管理工作中谋取非法利益的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_bde946273f03_47 : Rule := ⟨"电力行政主管部门和其他有关部门", "由人民政府或者其行政监察部门对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "人民政府或者其行政监察部门", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "违反法定的条件、程序实施行政许可的", ["对盗窃、危害电力设施和窃电行为不依法查处的", "对电力企业违反本条例的行为不依法查处的", "从电力设施保护和供用电秩序维护监督管理工作中谋取非法利益的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_bde946273f03_47 (e : Evidence) :
    review check_bde946273f03_47 e = .matched ↔ supported check_bde946273f03_47 e :=
  matched_iff check_bde946273f03_47 e
example : tests check_bde946273f03_47 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第四十六条（节选）　县级以上人民政府及其有关部门违反本条例规定，在知识产权保护和促进工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_e35dfb48d30c_46 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府及其有关部门违反本条例规定，在知识产权保护和促进工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_e35dfb48d30c_46 (e : Evidence) :
    review check_e35dfb48d30c_46 e = .matched ↔ supported check_e35dfb48d30c_46 e :=
  matched_iff check_e35dfb48d30c_46 e
example : tests check_e35dfb48d30c_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第二十五条（节选）　科学技术行政部门和其他有关部门的工作人员在科普工作中玩忽职守、徇私舞弊、滥用职权的，依法给予行政处分;
履职行为行政处分核对
-/
def check_b78ca03ad620_25 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "科学技术行政部门和其他有关部门的工作人员在科普工作中玩忽职守、徇私舞弊、滥用职权的", []⟩
theorem rule_b78ca03ad620_25 (e : Evidence) :
    review check_b78ca03ad620_25 e = .matched ↔ supported check_b78ca03ad620_25 e :=
  matched_iff check_b78ca03ad620_25 e
example : tests check_b78ca03ad620_25 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第二十七条（节选）　风景名胜区管理机构和有关主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的，依法给予行政处分。
履职行为行政处分核对
-/
def check_702541819ee8_27 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "风景名胜区管理机构和有关主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_702541819ee8_27 (e : Evidence) :
    review check_702541819ee8_27 e = .matched ↔ supported check_702541819ee8_27 e :=
  matched_iff check_702541819ee8_27 e
example : tests check_702541819ee8_27 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第四十二条（节选）　国家工作人员在红色资源保护和利用工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_01b09441d620_42 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在红色资源保护和利用工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_01b09441d620_42 (e : Evidence) :
    review check_01b09441d620_42 e = .matched ↔ supported check_01b09441d620_42 e :=
  matched_iff check_01b09441d620_42 e
example : tests check_01b09441d620_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文节选
第二十三条（节选）　国家工作人员在统计工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_e7735d7e2f8d_23 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在统计工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_e7735d7e2f8d_23 (e : Evidence) :
    review check_e7735d7e2f8d_23 e = .matched ↔ supported check_e7735d7e2f8d_23 e :=
  matched_iff check_e7735d7e2f8d_23 e
example : tests check_e7735d7e2f8d_23 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第三十八条（节选）　县级以上人民政府住房和城乡建设主管部门和其他有关部门及其工作人员，在绿色建筑活动监督管理工作中玩忽职守、滥用职权、徇私舞弊的，由其上级行政机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_373c4c22b665_38 : Rule := ⟨"", "由其上级行政机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "其上级行政机关或者监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府住房和城乡建设主管部门和其他有关部门及其工作人员，在绿色建筑活动监督管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_373c4c22b665_38 (e : Evidence) :
    review check_373c4c22b665_38 e = .matched ↔ supported check_373c4c22b665_38 e :=
  matched_iff check_373c4c22b665_38 e
example : tests check_373c4c22b665_38 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖南省职业病防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6d4cd700d7d
原文节选
第十七条（节选）　各级人民政府及有关部门不履行本规定的职责，滥用职权、玩忽职守、徇私舞弊的，依法对直接负责的主管人员和其他直接责任人员给予处分。
履职行为处分核对
-/
def check_2d702b0d0b3c_17 : Rule := ⟨"", "依法对直接负责的主管人员和其他直接责任人员给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府及有关部门不履行本规定的职责，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_2d702b0d0b3c_17 (e : Evidence) :
    review check_2d702b0d0b3c_17 e = .matched ↔ supported check_2d702b0d0b3c_17 e :=
  matched_iff check_2d702b0d0b3c_17 e
example : tests check_2d702b0d0b3c_17 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第五十六条（节选）　通信管理机构及其他有关部门有下列情形之一的，对直接负责的主管人员和其他责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未编制或者组织实施通信基础设施专项规划的；（二）未依法履行通信设施建设和保护监督职责的；（三）未依法履行应急通信组织协调职责的；（四）其他玩忽职守、滥用职权和徇私舞弊的行为。
列举行为处分核对
-/
def check_7fc5fe70fe96_56 : Rule := ⟨"通信管理机构及其他有关部门", "对直接负责的主管人员和其他责任人员依法给予处分", none, some "直接负责的主管人员和其他责任人员", .discipline,
    "未编制或者组织实施通信基础设施专项规划的", ["未依法履行通信设施建设和保护监督职责的", "未依法履行应急通信组织协调职责的", "其他玩忽职守、滥用职权和徇私舞弊的行为"]⟩
theorem rule_7fc5fe70fe96_56 (e : Evidence) :
    review check_7fc5fe70fe96_56 e = .matched ↔ supported check_7fc5fe70fe96_56 e :=
  matched_iff check_7fc5fe70fe96_56 e
example : tests check_7fc5fe70fe96_56 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文节选
第三十一条（节选）　县级以上人民政府交通运输主管部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不按照规定的条件、程序和期限实施行政许可；（二）违反规定拦截、检查正常行驶的道路运输车辆；（三）违法暂扣运输车辆、《道路运输证》；（四）参与或者变相参与道路运输经营以及道路运输相关业务；（五）索取、收受他人财物或者谋取其他利益；（六）发现违法行为不及时查处；（七）其他滥用职权、玩忽职守、徇私舞弊的违法行为。
列举行为处分核对
-/
def check_64b038802951_31 : Rule := ⟨"县级以上人民政府交通运输主管部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不按照规定的条件、程序和期限实施行政许可", ["违反规定拦截、检查正常行驶的道路运输车辆", "违法暂扣运输车辆、《道路运输证》", "参与或者变相参与道路运输经营以及道路运输相关业务", "索取、收受他人财物或者谋取其他利益", "发现违法行为不及时查处", "其他滥用职权、玩忽职守、徇私舞弊的违法行为"]⟩
theorem rule_64b038802951_31 (e : Evidence) :
    review check_64b038802951_31 e = .matched ↔ supported check_64b038802951_31 e :=
  matched_iff check_64b038802951_31 e
example : tests check_64b038802951_31 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第三十七条（节选）　国家工作人员在非税收入管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_a3755dbfc8d0_37 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在非税收入管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_a3755dbfc8d0_37 (e : Evidence) :
    review check_a3755dbfc8d0_37 e = .matched ↔ supported check_a3755dbfc8d0_37 e :=
  matched_iff check_a3755dbfc8d0_37 e
example : tests check_a3755dbfc8d0_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第四十一条（节选）　省、湘潭市、韶山市人民政府及其有关部门工作人员，在韶山风景名胜区保护、建设和管理活动中玩忽职守、滥用职权、徇私舞弊的，依法给予行政处分。
履职行为行政处分核对
-/
def check_0810c7e216df_41 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "省、湘潭市、韶山市人民政府及其有关部门工作人员，在韶山风景名胜区保护、建设和管理活动中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_0810c7e216df_41 (e : Evidence) :
    review check_0810c7e216df_41 e = .matched ↔ supported check_0810c7e216df_41 e :=
  matched_iff check_0810c7e216df_41 e
example : tests check_0810c7e216df_41 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第四十三条（节选）　县级以上人民政府及其有关部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未在规定期限内依法组织编制风景名胜区总体规划的；（二）对经审定的风景名胜区总体规划、详细规划不予以公布的；（三）不按照相关规定和程序批准风景名胜区建设活动的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_5c502569772d_43 : Rule := ⟨"县级以上人民政府及其有关部门违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未在规定期限内依法组织编制风景名胜区总体规划的", ["对经审定的风景名胜区总体规划、详细规划不予以公布的", "不按照相关规定和程序批准风景名胜区建设活动的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_5c502569772d_43 (e : Evidence) :
    review check_5c502569772d_43 e = .matched ↔ supported check_5c502569772d_43 e :=
  matched_iff check_5c502569772d_43 e
example : tests check_5c502569772d_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第四十四条（节选）　风景名胜区管理机构违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）超过风景名胜区规划确定的接待容量接纳游客或者没有为游览活动提供必要安全保障的；（二）审核同意在风景名胜区内进行不符合风景名胜区规划的建设活动的；（三）发现违法行为不予查处的；（四）将规划、管理和监督等行政管理职能委托给企业或者个人行使的；（五）对符合招标条件的项目，未经招标或者不根据招标结果确定经营者的；（六）擅自提高门票价格的；（七）允许风景名胜区管理机构的工作人员在风景名胜区内的企业兼职的；（八）其他不履行保护、利用和统一管理职责的行为。
列举行为处分核对
-/
def check_5c502569772d_44 : Rule := ⟨"风景名胜区管理机构违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "超过风景名胜区规划确定的接待容量接纳游客或者没有为游览活动提供必要安全保障的", ["审核同意在风景名胜区内进行不符合风景名胜区规划的建设活动的", "发现违法行为不予查处的", "将规划、管理和监督等行政管理职能委托给企业或者个人行使的", "对符合招标条件的项目，未经招标或者不根据招标结果确定经营者的", "擅自提高门票价格的", "允许风景名胜区管理机构的工作人员在风景名胜区内的企业兼职的", "其他不履行保护、利用和统一管理职责的行为"]⟩
theorem rule_5c502569772d_44 (e : Evidence) :
    review check_5c502569772d_44 e = .matched ↔ supported check_5c502569772d_44 e :=
  matched_iff check_5c502569772d_44 e
example : tests check_5c502569772d_44 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第四十二条（节选）　有关监督管理部门及其工作人员有下列情形之一的，对其直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）明知申请人不符合条件准予许可，或者对符合条件的申请人不予许可；（二）未按照本条例第二十四条规定向有关单位书面告知食品摊贩登记信息，造成严重后果；（三）不履行食品安全监督管理职责，导致发生食品安全事故；（四）发现违法行为、食品安全事故隐患，或者接到相关食品安全违法行为的移送、举报、投诉后未及时依法处理，造成严重后果；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_8f5076f2d086_42 : Rule := ⟨"有关监督管理部门及其工作人员", "对其直接负责的主管人员和其他直接责任人员依法给予处分", none, some "其直接负责的主管人员和其他直接责任人员", .discipline,
    "明知申请人不符合条件准予许可，或者对符合条件的申请人不予许可", ["未按照本条例第二十四条规定向有关单位书面告知食品摊贩登记信息，造成严重后果", "不履行食品安全监督管理职责，导致发生食品安全事故", "发现违法行为、食品安全事故隐患，或者接到相关食品安全违法行为的移送、举报、投诉后未及时依法处理，造成严重后果", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_8f5076f2d086_42 (e : Evidence) :
    review check_8f5076f2d086_42 e = .matched ↔ supported check_8f5076f2d086_42 e :=
  matched_iff check_8f5076f2d086_42 e
example : tests check_8f5076f2d086_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第六十一条（节选）　违反本条例规定，国家机关及其工作人员在高速公路管理工作中滥用职权、玩忽职守、徇私舞弊的，由有权部门对直接负责的主管人员和其他责任人员依法给予处分。
履职行为处分核对
-/
def check_d85874de50f2_61 : Rule := ⟨"", "由有权部门对直接负责的主管人员和其他责任人员依法给予处分", some "有权部门", some "直接负责的主管人员和其他责任人员", .discipline,
    "违反本条例规定，国家机关及其工作人员在高速公路管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_d85874de50f2_61 (e : Evidence) :
    review check_d85874de50f2_61 e = .matched ↔ supported check_d85874de50f2_61 e :=
  matched_iff check_d85874de50f2_61 e
example : tests check_d85874de50f2_61 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
