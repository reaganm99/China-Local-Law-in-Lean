import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第五十七条（节选）　国家机关工作人员在人参监督管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_2e4d9cf7473b_57 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关工作人员在人参监督管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_2e4d9cf7473b_57 (e : Evidence) :
    review check_2e4d9cf7473b_57 e = .matched ↔ supported check_2e4d9cf7473b_57 e :=
  matched_iff check_2e4d9cf7473b_57 e
example : tests check_2e4d9cf7473b_57 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第三十七条（节选）　违反本条例规定，有关部门及其工作人员不依法履行农村供水管理和监督职责，造成严重后果的，对负有责任的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_14a4fb4679e8_37 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，有关部门及其工作人员不依法履行农村供水管理和监督职责，造成严重后果的", []⟩
theorem rule_14a4fb4679e8_37 (e : Evidence) :
    review check_14a4fb4679e8_37 e = .matched ↔ supported check_14a4fb4679e8_37 e :=
  matched_iff check_14a4fb4679e8_37 e
example : tests check_14a4fb4679e8_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第五十一条（节选）　违反本条例规定，地方各级人民政府和县级以上人民政府有关部门及其工作人员，以及其他依法履行公职的人员，滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_c585ace03d55_51 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反本条例规定，地方各级人民政府和县级以上人民政府有关部门及其工作人员，以及其他依法履行公职的人员，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_c585ace03d55_51 (e : Evidence) :
    review check_c585ace03d55_51 e = .matched ↔ supported check_c585ace03d55_51 e :=
  matched_iff check_c585ace03d55_51 e
example : tests check_c585ace03d55_51 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第五十条（节选）　国家机关及其工作人员在历史文化名城、名镇、名村保护工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_cb72b751a051_50 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在历史文化名城、名镇、名村保护工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_cb72b751a051_50 (e : Evidence) :
    review check_cb72b751a051_50 e = .matched ↔ supported check_cb72b751a051_50 e :=
  matched_iff check_cb72b751a051_50 e
example : tests check_cb72b751a051_50 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第二十五条（节选）　有关管理部门和供电企业的工作人员，在反窃电工作中，玩忽职守、滥用职权、徇私舞弊的，由其所在单位、上级机关或者有关主管部门，依法给予行政处分。
履职行为行政处分核对
-/
def check_43d2f3050348_25 : Rule := ⟨"", "由其所在单位、上级机关或者有关主管部门，依法给予行政处分", some "其所在单位、上级机关或者有关主管部门", none, .administrative,
    "有关管理部门和供电企业的工作人员，在反窃电工作中，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_43d2f3050348_25 (e : Evidence) :
    review check_43d2f3050348_25 e = .matched ↔ supported check_43d2f3050348_25 e :=
  matched_iff check_43d2f3050348_25 e
example : tests check_43d2f3050348_25 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第四十一条（节选）　县级以上人民政府及其古树名木主管部门、其他有关部门的工作人员在古树名木保护管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_0a1b5ce57a17_41 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "县级以上人民政府及其古树名木主管部门、其他有关部门的工作人员在古树名木保护管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_0a1b5ce57a17_41 (e : Evidence) :
    review check_0a1b5ce57a17_41 e = .matched ↔ supported check_0a1b5ce57a17_41 e :=
  matched_iff check_0a1b5ce57a17_41 e
example : tests check_0a1b5ce57a17_41 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第二十九条（节选）　各级语言文字工作部门及其他有关部门的工作人员，在执行本条例过程中，滥用职权、徇私舞弊的，由所在单位或者有关部门给予行政处分。
履职行为行政处分核对
-/
def check_df63dd0f45c9_29 : Rule := ⟨"", "由所在单位或者有关部门给予行政处分", some "所在单位或者有关部门", none, .administrative,
    "各级语言文字工作部门及其他有关部门的工作人员，在执行本条例过程中，滥用职权、徇私舞弊的", []⟩
theorem rule_df63dd0f45c9_29 (e : Evidence) :
    review check_df63dd0f45c9_29 e = .matched ↔ supported check_df63dd0f45c9_29 e :=
  matched_iff check_df63dd0f45c9_29 e
example : tests check_df63dd0f45c9_29 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第六十二条（节选）　县级以上人民政府及自然资源、农业农村等有关部门、乡（镇）人民政府、街道办事处及其工作人员玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_818527fe48c0_62 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府及自然资源、农业农村等有关部门、乡（镇）人民政府、街道办事处及其工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_818527fe48c0_62 (e : Evidence) :
    review check_818527fe48c0_62 e = .matched ↔ supported check_818527fe48c0_62 e :=
  matched_iff check_818527fe48c0_62 e
example : tests check_818527fe48c0_62 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第四十四条（节选）　违反本条例规定，地方各级人民政府、国土资源主管部门和其他有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分:（一）未按规定编制地质灾害应急预案，或者未按地质灾害应急预案的要求采取措施、履行有关义务的；（二）编制地质灾害易发区内的城市规划、镇规划、乡规划和村庄规划，未按规定对规划区进行地质灾害危险性评估的；（三）批准未包含地质灾害危险性评估结果可行性研究报告的；（四）隐瞒、谎报或者授意他人隐瞒、谎报地质灾害灾情，或者擅自发布地质灾害预报的；（五）对不符合条件的单位颁发地质灾害危险性评估资质证书或者地质灾害治理工程勘查、设计、施工、监理资质证书的；（六）在地质灾害防治工作中有其他渎职行为的。
列举行为行政处分核对
-/
def check_2d8205710ad5_44 : Rule := ⟨"违反本条例规定，地方各级人民政府、国土资源主管部门和其他有关部门", "对直接负责的主管人员和其他直接责任人员，依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "未按规定编制地质灾害应急预案，或者未按地质灾害应急预案的要求采取措施、履行有关义务的", ["编制地质灾害易发区内的城市规划、镇规划、乡规划和村庄规划，未按规定对规划区进行地质灾害危险性评估的", "批准未包含地质灾害危险性评估结果可行性研究报告的", "隐瞒、谎报或者授意他人隐瞒、谎报地质灾害灾情，或者擅自发布地质灾害预报的", "对不符合条件的单位颁发地质灾害危险性评估资质证书或者地质灾害治理工程勘查、设计、施工、监理资质证书的", "在地质灾害防治工作中有其他渎职行为的"]⟩
theorem rule_2d8205710ad5_44 (e : Evidence) :
    review check_2d8205710ad5_44 e = .matched ↔ supported check_2d8205710ad5_44 e :=
  matched_iff check_2d8205710ad5_44 e
example : tests check_2d8205710ad5_44 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第七十二条（节选）　城市交通运输主管部门工作人员有下列行为之一的，由有关部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照法定的条件、程序和期限实施行政许可的；（二）参与或者变相参与城市公共客运经营的；（三）未及时查处违法行为的；（四）未按照规定处理投诉的；（五）违法扣留城市公共客运车辆或者有关证件的；（六）收受、索取他人财物或者以其他方式非法谋取利益的；（七）未按照法律、法规规定实施行政处罚的。
列举行为处分核对
-/
def check_4f7b9d5e80c3_72 : Rule := ⟨"城市交通运输主管部门工作人员", "由有关部门依法给予处分", some "有关部门", none, .discipline,
    "未按照法定的条件、程序和期限实施行政许可的", ["参与或者变相参与城市公共客运经营的", "未及时查处违法行为的", "未按照规定处理投诉的", "违法扣留城市公共客运车辆或者有关证件的", "收受、索取他人财物或者以其他方式非法谋取利益的", "未按照法律、法规规定实施行政处罚的"]⟩
theorem rule_4f7b9d5e80c3_72 (e : Evidence) :
    review check_4f7b9d5e80c3_72 e = .matched ↔ supported check_4f7b9d5e80c3_72 e :=
  matched_iff check_4f7b9d5e80c3_72 e
example : tests check_4f7b9d5e80c3_72 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第五十六条（节选）　地方各级人民政府、生态环境主管部门和其他负有大气环境保护监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_0ca52f429a69_56 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "地方各级人民政府、生态环境主管部门和其他负有大气环境保护监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_0ca52f429a69_56 (e : Evidence) :
    review check_0ca52f429a69_56 e = .matched ↔ supported check_0ca52f429a69_56 e :=
  matched_iff check_0ca52f429a69_56 e
example : tests check_0ca52f429a69_56 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第三十五条（节选）　县级以上人民政府水行政主管部门或者其他有关部门以及水工程管理单位及其工作人员，有下列情形之一的，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对符合法定条件的取水、河道采砂申请不予受理或者不在法定期限内批准的；（二）对不符合法定条件的申请人签发取水、河道采砂申请批准文件或者发放取水、河道采砂许可证的；（三）违反审批权限签发取水、河道采砂申请批准文件或者发放取水、河道采砂许可证的；（四）未取得取水申请批准文件，擅自审批、核准建设项目的；（五）在地下水资源禁止开采区批准新开采地下水资源的；（六）城市公共供水管网能够满足用水需要时，批准建设项目自备取水设施取用地下水的；（七）不按照规定征收水资源费，或者对不符合缓缴条件而批准缓缴水资源费的；（八）侵占、截留、挪用水资源费、河道采砂管理费的；（九）不履行监督职责，发现违法行为不予查处的；（十）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为处分核对
-/
def check_417957edae3a_35 : Rule := ⟨"县级以上人民政府水行政主管部门或者其他有关部门以及水工程管理单位及其工作人员，", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "对符合法定条件的取水、河道采砂申请不予受理或者不在法定期限内批准的", ["对不符合法定条件的申请人签发取水、河道采砂申请批准文件或者发放取水、河道采砂许可证的", "违反审批权限签发取水、河道采砂申请批准文件或者发放取水、河道采砂许可证的", "未取得取水申请批准文件，擅自审批、核准建设项目的", "在地下水资源禁止开采区批准新开采地下水资源的", "城市公共供水管网能够满足用水需要时，批准建设项目自备取水设施取用地下水的", "不按照规定征收水资源费，或者对不符合缓缴条件而批准缓缴水资源费的", "侵占、截留、挪用水资源费、河道采砂管理费的", "不履行监督职责，发现违法行为不予查处的", "其他玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_417957edae3a_35 (e : Evidence) :
    review check_417957edae3a_35 e = .matched ↔ supported check_417957edae3a_35 e :=
  matched_iff check_417957edae3a_35 e
example : tests check_417957edae3a_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第四十一条（节选）　县级以上人民政府及其有关部门工作人员在建筑市场监督管理工作中，滥用职权、玩忽职守、徇私舞弊、弄虚作假的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_251b2e9bf458_41 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府及其有关部门工作人员在建筑市场监督管理工作中，滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_251b2e9bf458_41 (e : Evidence) :
    review check_251b2e9bf458_41 e = .matched ↔ supported check_251b2e9bf458_41 e :=
  matched_iff check_251b2e9bf458_41 e
example : tests check_251b2e9bf458_41 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第三十二条（节选）　违反本条例第十六条第二款，没有取得国务院文物行政部门颁发的考古发掘证书，擅自进行考古发掘的，对主管人员和直接责任人员依法给予行政处分；
履职行为行政处分核对
-/
def check_79b0a8d5c013_32 : Rule := ⟨"", "对主管人员和直接责任人员依法给予行政处分", none, some "主管人员和直接责任人员", .administrative,
    "违反本条例第十六条第二款，没有取得国务院文物行政部门颁发的考古发掘证书，擅自进行考古发掘的", []⟩
theorem rule_79b0a8d5c013_32 (e : Evidence) :
    review check_79b0a8d5c013_32 e = .matched ↔ supported check_79b0a8d5c013_32 e :=
  matched_iff check_79b0a8d5c013_32 e
example : tests check_79b0a8d5c013_32 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第三十七条（节选）　各级人民政府、生态环境主管部门和其他负有监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_d42be48565b9_37 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "各级人民政府、生态环境主管部门和其他负有监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_d42be48565b9_37 (e : Evidence) :
    review check_d42be48565b9_37 e = .matched ↔ supported check_d42be48565b9_37 e :=
  matched_iff check_d42be48565b9_37 e
example : tests check_d42be48565b9_37 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第六十一条（节选）　违反本条例规定，各级人民政府有关部门的工作人员在松花江流域水生态环境保护工作中，滥用职权、玩忽职守、徇私舞弊的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_d30df981da4e_61 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "违反本条例规定，各级人民政府有关部门的工作人员在松花江流域水生态环境保护工作中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_d30df981da4e_61 (e : Evidence) :
    review check_d30df981da4e_61 e = .matched ↔ supported check_d30df981da4e_61 e :=
  matched_iff check_d30df981da4e_61 e
example : tests check_d30df981da4e_61 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第四十条（节选）　从事林地保护管理、监督检查工作的林业和草原主管部门工作人员和其他行政机关的有关工作人员玩忽职守，徇私舞弊，滥用职权的，依法给予处分；
履职行为处分核对
-/
def check_ab302f4a14e9_40 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "从事林地保护管理、监督检查工作的林业和草原主管部门工作人员和其他行政机关的有关工作人员玩忽职守，徇私舞弊，滥用职权的", []⟩
theorem rule_ab302f4a14e9_40 (e : Evidence) :
    review check_ab302f4a14e9_40 e = .matched ↔ supported check_ab302f4a14e9_40 e :=
  matched_iff check_ab302f4a14e9_40 e
example : tests check_ab302f4a14e9_40 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第三十五条（节选）　县级以上人民政府有关部门违反本条例规定有下列情形之一的，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对设计方案不符合民用建筑节能强制性标准的民用建筑项目颁发建设工程规划许可证的；（二）对不符合民用建筑节能强制性标准的设计方案出具合格意见的；（三）对施工图设计文件不符合民用建筑节能强制性标准的民用建筑项目颁发施工许可证的；（四）对违反国家和省关于禁止使用粘土砖的行为未予制止的；（五）不依法履行监督管理职责造成严重社会影响的其他行为。
列举行为处分核对
-/
def check_c31abd5f85ef_35 : Rule := ⟨"县级以上人民政府有关部门违反本条例规定", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "对设计方案不符合民用建筑节能强制性标准的民用建筑项目颁发建设工程规划许可证的", ["对不符合民用建筑节能强制性标准的设计方案出具合格意见的", "对施工图设计文件不符合民用建筑节能强制性标准的民用建筑项目颁发施工许可证的", "对违反国家和省关于禁止使用粘土砖的行为未予制止的", "不依法履行监督管理职责造成严重社会影响的其他行为"]⟩
theorem rule_c31abd5f85ef_35 (e : Evidence) :
    review check_c31abd5f85ef_35 e = .matched ↔ supported check_c31abd5f85ef_35 e :=
  matched_iff check_c31abd5f85ef_35 e
example : tests check_c31abd5f85ef_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第三十五条（节选）　各级气象主管机构及其所属气象台站的工作人员由于玩忽职守，导致重大漏报、错报公众气象预报、灾害性天气警报，以及丢失或者毁坏原始气象探测资料、伪造气象资料等事故的，依法给予行政处分。
履职行为行政处分核对
-/
def check_9f629c603d43_35 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "各级气象主管机构及其所属气象台站的工作人员由于玩忽职守，导致重大漏报、错报公众气象预报、灾害性天气警报，以及丢失或者毁坏原始气象探测资料、伪造气象资料等事故的", []⟩
theorem rule_9f629c603d43_35 (e : Evidence) :
    review check_9f629c603d43_35 e = .matched ↔ supported check_9f629c603d43_35 e :=
  matched_iff check_9f629c603d43_35 e
example : tests check_9f629c603d43_35 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第四十三条（节选）　县级以上人民政府水行政主管部门和其他有关部门工作人员有滥用职权、徇私舞弊、玩忽职守等行为，致使水网工程受到损坏以及影响工程安全运行的，依法给予处分。
履职行为处分核对
-/
def check_c24229e3dc52_43 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "县级以上人民政府水行政主管部门和其他有关部门工作人员有滥用职权、徇私舞弊、玩忽职守等行为，致使水网工程受到损坏以及影响工程安全运行的", []⟩
theorem rule_c24229e3dc52_43 (e : Evidence) :
    review check_c24229e3dc52_43 e = .matched ↔ supported check_c24229e3dc52_43 e :=
  matched_iff check_c24229e3dc52_43 e
example : tests check_c24229e3dc52_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第四十七条（节选）　违反本条例规定，乡(镇)人民政府、街道办事处或者相关单位及其工作人员出具虚假经济状况证明的，由其上级主管部门、监察机关或者所在单位对其主管人员和其他责任人员给予处分。
履职行为处分核对
-/
def check_b04da6b8ebff_47 : Rule := ⟨"", "由其上级主管部门、监察机关或者所在单位对其主管人员和其他责任人员给予处分", some "其上级主管部门、监察机关或者所在单位", some "其主管人员和其他责任人员", .discipline,
    "违反本条例规定，乡(镇)人民政府、街道办事处或者相关单位及其工作人员出具虚假经济状况证明的", []⟩
theorem rule_b04da6b8ebff_47 (e : Evidence) :
    review check_b04da6b8ebff_47 e = .matched ↔ supported check_b04da6b8ebff_47 e :=
  matched_iff check_b04da6b8ebff_47 e
example : tests check_b04da6b8ebff_47 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第四十三条（节选）　违反本条例规定，县级以上人民政府测绘地理信息主管部门或者其他有关部门工作人员利用职务上的便利收受他人财物、其他好处或者玩忽职守，对不符合法定条件的单位核发测绘资质证书，不依法履行监督管理职责，或者发现违法行为不予查处的，对负有责任的领导人员和直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_6d08c8f9923f_43 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反本条例规定，县级以上人民政府测绘地理信息主管部门或者其他有关部门工作人员利用职务上的便利收受他人财物、其他好处或者玩忽职守，对不符合法定条件的单位核发测绘资质证书，不依法履行监督管理职责，或者发现违法行为不予查处的", []⟩
theorem rule_6d08c8f9923f_43 (e : Evidence) :
    review check_6d08c8f9923f_43 e = .matched ↔ supported check_6d08c8f9923f_43 e :=
  matched_iff check_6d08c8f9923f_43 e
example : tests check_6d08c8f9923f_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第二十一条（节选）　国家机关工作人员在清真食品生产经营管理工作中不作为或者滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者有关部门依法给予行政处分。
履职行为行政处分核对
-/
def check_218f4dce1bfa_21 : Rule := ⟨"", "由其所在单位或者有关部门依法给予行政处分", some "其所在单位或者有关部门", none, .administrative,
    "国家机关工作人员在清真食品生产经营管理工作中不作为或者滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_218f4dce1bfa_21 (e : Evidence) :
    review check_218f4dce1bfa_21 e = .matched ↔ supported check_218f4dce1bfa_21 e :=
  matched_iff check_218f4dce1bfa_21 e
example : tests check_218f4dce1bfa_21 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第五十二条（节选）　渔业行政主管部门和其所属的渔政渔港监督管理机构的工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定发放捕捞证、养殖证等许可证的；（二）违反规定分配捕捞限额指标的；（三）参与或者从事渔业生产经营活动的；（四）不按规定收取渔业资源增殖保护费的；（五）发现违法行为不予查处的；（六）利用职务便利收受他人财物或者谋取其他利益的；（七）包庇、纵容或者伙同他人实施违反渔业法律、法规行为的；（八）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为处分核对
-/
def check_cd30c5ab4628_52 : Rule := ⟨"渔业行政主管部门和其所属的渔政渔港监督管理机构的工作人员", "依法给予处分", none, none, .discipline,
    "违反规定发放捕捞证、养殖证等许可证的", ["违反规定分配捕捞限额指标的", "参与或者从事渔业生产经营活动的", "不按规定收取渔业资源增殖保护费的", "发现违法行为不予查处的", "利用职务便利收受他人财物或者谋取其他利益的", "包庇、纵容或者伙同他人实施违反渔业法律、法规行为的", "其他玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_cd30c5ab4628_52 (e : Evidence) :
    review check_cd30c5ab4628_52 e = .matched ↔ supported check_cd30c5ab4628_52 e :=
  matched_iff check_cd30c5ab4628_52 e
example : tests check_cd30c5ab4628_52 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第三十五条（节选）　县级以上人民政府有关部门发现破坏湿地的违法行为或者接到对违法行为的举报，不予查处或者不依法查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_09d8848d4898_35 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府有关部门发现破坏湿地的违法行为或者接到对违法行为的举报，不予查处或者不依法查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的", []⟩
theorem rule_09d8848d4898_35 (e : Evidence) :
    review check_09d8848d4898_35 e = .matched ↔ supported check_09d8848d4898_35 e :=
  matched_iff check_09d8848d4898_35 e
example : tests check_09d8848d4898_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第二十九条（节选）　地质矿产主管部门工作人员徇私舞弊、滥用职权、玩忽职守的，由其所在单位或上级主管机关、监察机关给予行政处分；
履职行为行政处分核对
-/
def check_958672ca2485_29 : Rule := ⟨"", "由其所在单位或上级主管机关、监察机关给予行政处分", some "其所在单位或上级主管机关、监察机关", none, .administrative,
    "地质矿产主管部门工作人员徇私舞弊、滥用职权、玩忽职守的", []⟩
theorem rule_958672ca2485_29 (e : Evidence) :
    review check_958672ca2485_29 e = .matched ↔ supported check_958672ca2485_29 e :=
  matched_iff check_958672ca2485_29 e
example : tests check_958672ca2485_29 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第五十三条（节选）　地质矿产主管部门工作人员玩忽职守、弄虚作假、滥用职权或者徇私舞弊的，由其所在单位或其上级主管部门给予行政处分。
履职行为行政处分核对
-/
def check_14d6367da2ce_53 : Rule := ⟨"", "由其所在单位或其上级主管部门给予行政处分", some "其所在单位或其上级主管部门", none, .administrative,
    "地质矿产主管部门工作人员玩忽职守、弄虚作假、滥用职权或者徇私舞弊的", []⟩
theorem rule_14d6367da2ce_53 (e : Evidence) :
    review check_14d6367da2ce_53 e = .matched ↔ supported check_14d6367da2ce_53 e :=
  matched_iff check_14d6367da2ce_53 e
example : tests check_14d6367da2ce_53 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第六十条（节选）　县级以上人民政府确定的节约用水主管部门或者节约用水管理机构的工作人员，有下列行为之一的，由其所在单位、上级主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任:（一）对不符合法定条件的建设项目签署节水措施方案审查同意意见的；（二）不按照规定核定、下达年度用水计划的；（三）违反规定征收超计划累进加价水费的；（四）强制用水单位或者个人购买、使用特定的节水产品或者器具的；（五）不履行监督职责，发现违法行为不予查处的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_79cf5b887d7a_60 : Rule := ⟨"县级以上人民政府确定的节约用水主管部门或者节约用水管理机构的工作人员，", "由其所在单位、上级主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "其所在单位、上级主管机关或者监察机关", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "对不符合法定条件的建设项目签署节水措施方案审查同意意见的", ["不按照规定核定、下达年度用水计划的", "违反规定征收超计划累进加价水费的", "强制用水单位或者个人购买、使用特定的节水产品或者器具的", "不履行监督职责，发现违法行为不予查处的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_79cf5b887d7a_60 (e : Evidence) :
    review check_79cf5b887d7a_60 e = .matched ↔ supported check_79cf5b887d7a_60 e :=
  matched_iff check_79cf5b887d7a_60 e
example : tests check_79cf5b887d7a_60 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第二十六条（节选）　财政部门、有关部门及其工作人员在实施财会监督中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_1dc403572e10_26 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "财政部门、有关部门及其工作人员在实施财会监督中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_1dc403572e10_26 (e : Evidence) :
    review check_1dc403572e10_26 e = .matched ↔ supported check_1dc403572e10_26 e :=
  matched_iff check_1dc403572e10_26 e
example : tests check_1dc403572e10_26 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第五十八条（节选）　交通运输主管部门管理人员有下列行为之一的，由其所在单位、上级机关或者有关主管部门给予处分；构成犯罪的，由司法机关依法追究其刑事责任：（一）非法扣押道路运输许可证、车辆的；（二）违法拦截车辆、乱收费、乱罚款的；（三）滥用职权、徇私舞弊和索贿受贿的；（四）其他阻碍经营者正常经营活动的。
列举行为处分核对
-/
def check_116a26f32e0c_58 : Rule := ⟨"交通运输主管部门管理人员", "由其所在单位、上级机关或者有关主管部门给予处分", some "其所在单位、上级机关或者有关主管部门", none, .discipline,
    "非法扣押道路运输许可证、车辆的", ["违法拦截车辆、乱收费、乱罚款的", "滥用职权、徇私舞弊和索贿受贿的", "其他阻碍经营者正常经营活动的"]⟩
theorem rule_116a26f32e0c_58 (e : Evidence) :
    review check_116a26f32e0c_58 e = .matched ↔ supported check_116a26f32e0c_58 e :=
  matched_iff check_116a26f32e0c_58 e
example : tests check_116a26f32e0c_58 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第五十三条（节选）　县级以上人民政府地震工作主管部门和依照本条例规定行使管理权的其他部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分:（一）未依法作出行政许可或者办理批准文件的；（二）未执行抗震设防要求规定和标准，造成严重后果的；（三）迟报、谎报、瞒报震情、灾情信息的；（四）拒不服从上级人民政府或者抗震救灾指挥机构的决定和指挥，造成重大损失的；（五）其他未依法履行职责的行为。
列举行为处分核对
-/
def check_2d817a16367d_53 : Rule := ⟨"县级以上人民政府地震工作主管部门和依照本条例规定行使管理权的其他部门及其工作人员，", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法作出行政许可或者办理批准文件的", ["未执行抗震设防要求规定和标准，造成严重后果的", "迟报、谎报、瞒报震情、灾情信息的", "拒不服从上级人民政府或者抗震救灾指挥机构的决定和指挥，造成重大损失的", "其他未依法履行职责的行为"]⟩
theorem rule_2d817a16367d_53 (e : Evidence) :
    review check_2d817a16367d_53 e = .matched ↔ supported check_2d817a16367d_53 e :=
  matched_iff check_2d817a16367d_53 e
example : tests check_2d817a16367d_53 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
