import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第五十三条（节选）　在传统村落保护工作中，县级以上人民政府及其有关部门的工作人员，不履行法定职责，发现违法行为不予查处或者有其他滥用职权、玩忽职守、徇私舞弊行为的，依法给予处分。
履职行为处分核对
-/
def check_ec49ceb88006_53 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "在传统村落保护工作中，县级以上人民政府及其有关部门的工作人员，不履行法定职责，发现违法行为不予查处或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_ec49ceb88006_53 (e : Evidence) :
    review check_ec49ceb88006_53 e = .matched ↔ supported check_ec49ceb88006_53 e :=
  matched_iff check_ec49ceb88006_53 e
example : tests check_ec49ceb88006_53 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第五十四条（节选）　违反本条例第二十条第一款规定，县级以上人民政府自然资源主管部门未在规划条件中确定配套建设公共文化设施内容的、未对建设工程是否符合规划条件依法予以核实的，由本级人民政府、上级人民政府自然资源主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_4043d8a9983f_54 : Rule := ⟨"", "由本级人民政府、上级人民政府自然资源主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "本级人民政府、上级人民政府自然资源主管部门或者监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例第二十条第一款规定，县级以上人民政府自然资源主管部门未在规划条件中确定配套建设公共文化设施内容的、未对建设工程是否符合规划条件依法予以核实的", []⟩
theorem rule_4043d8a9983f_54 (e : Evidence) :
    review check_4043d8a9983f_54 e = .matched ↔ supported check_4043d8a9983f_54 e :=
  matched_iff check_4043d8a9983f_54 e
example : tests check_4043d8a9983f_54 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第四十五条（节选）　县级以上人民政府农业农村主管部门及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_71ae564d8fc3_45 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府农业农村主管部门及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_71ae564d8fc3_45 (e : Evidence) :
    review check_71ae564d8fc3_45 e = .matched ↔ supported check_71ae564d8fc3_45 e :=
  matched_iff check_71ae564d8fc3_45 e
example : tests check_71ae564d8fc3_45 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第二十九条（节选）　县级以上人民政府水行政主管部门和其他有关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制农田水利规划或者违反农田水利规划审批农田水利工程建设项目的；（二）在农田水利工程建设、管理过程中徇私舞弊、弄虚作假的；（三）截留、挤占、挪用政府投入的农田水利建设资金的；（四）不履行监督检查职责或者发现违法行为不予查处的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_be3134af0827_29 : Rule := ⟨"县级以上人民政府水行政主管部门和其他有关部门及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定编制农田水利规划或者违反农田水利规划审批农田水利工程建设项目的", ["在农田水利工程建设、管理过程中徇私舞弊、弄虚作假的", "截留、挤占、挪用政府投入的农田水利建设资金的", "不履行监督检查职责或者发现违法行为不予查处的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_be3134af0827_29 (e : Evidence) :
    review check_be3134af0827_29 e = .matched ↔ supported check_be3134af0827_29 e :=
  matched_iff check_be3134af0827_29 e
example : tests check_be3134af0827_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第二十九条（节选）　在古树名木保护和管理工作中，林业、城市绿化行政主管部门因保护、整治措施不力，或者因其工作人员滥用职权、徇私舞弊、玩忽职守导致古树名木损伤或者死亡的，由其所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予行政处分。
履职行为行政处分核对
-/
def check_eebe8a9883e1_29 : Rule := ⟨"", "由其所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "其所在单位或者上级主管机关", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "在古树名木保护和管理工作中，林业、城市绿化行政主管部门因保护、整治措施不力，或者因其工作人员滥用职权、徇私舞弊、玩忽职守导致古树名木损伤或者死亡的", []⟩
theorem rule_eebe8a9883e1_29 (e : Evidence) :
    review check_eebe8a9883e1_29 e = .matched ↔ supported check_eebe8a9883e1_29 e :=
  matched_iff check_eebe8a9883e1_29 e
example : tests check_eebe8a9883e1_29 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第二十五条（节选）　县级以上人民政府语言文字工作委员会或者其他有关主管部门及其工作人员不依法履行语言文字工作职责、滥用职权、徇私舞弊的，对负有责任的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_5347b250296c_25 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府语言文字工作委员会或者其他有关主管部门及其工作人员不依法履行语言文字工作职责、滥用职权、徇私舞弊的", []⟩
theorem rule_5347b250296c_25 (e : Evidence) :
    review check_5347b250296c_25 e = .matched ↔ supported check_5347b250296c_25 e :=
  matched_iff check_5347b250296c_25 e
example : tests check_5347b250296c_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第六十九条（节选）　对招标投标活动负有行政监督职责的有关部门工作人员有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不按照规定处理投诉和举报的；（二）明知招标人、投标人、招标代理机构、评标专家等招标投标参加人员存在违法违纪行为而不查处的；（三）对招标投标违法行为的行政处理决定不依法公告的；（四）收受招标人、投标人、招标代理机构、评标专家等招标投标参加人员财物或者获取其他利益的；（五）利用职务便利，以直接或者间接、明示或者暗示等任何方式非法干涉招标投标活动的；（六）其他行政违法的行为。
列举行为处分核对
-/
def check_db8c38cd5f79_69 : Rule := ⟨"对招标投标活动负有行政监督职责的有关部门工作人员", "依法给予处分", none, none, .discipline,
    "不按照规定处理投诉和举报的", ["明知招标人、投标人、招标代理机构、评标专家等招标投标参加人员存在违法违纪行为而不查处的", "对招标投标违法行为的行政处理决定不依法公告的", "收受招标人、投标人、招标代理机构、评标专家等招标投标参加人员财物或者获取其他利益的", "利用职务便利，以直接或者间接、明示或者暗示等任何方式非法干涉招标投标活动的", "其他行政违法的行为"]⟩
theorem rule_db8c38cd5f79_69 (e : Evidence) :
    review check_db8c38cd5f79_69 e = .matched ↔ supported check_db8c38cd5f79_69 e :=
  matched_iff check_db8c38cd5f79_69 e
example : tests check_db8c38cd5f79_69 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第三十三条（节选）　气象主管机构工作人员玩忽职守，或者其所属气象台站工作人员违反规章制度，导致重大漏报、错报公众气象预报、灾害性天气警报，以及丢失或者毁坏原始气象探测资料、伪造气象资料等事故的，依法给予处分；
履职行为处分核对
-/
def check_f9cd050fb1b9_33 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "气象主管机构工作人员玩忽职守，或者其所属气象台站工作人员违反规章制度，导致重大漏报、错报公众气象预报、灾害性天气警报，以及丢失或者毁坏原始气象探测资料、伪造气象资料等事故的", []⟩
theorem rule_f9cd050fb1b9_33 (e : Evidence) :
    review check_f9cd050fb1b9_33 e = .matched ↔ supported check_f9cd050fb1b9_33 e :=
  matched_iff check_f9cd050fb1b9_33 e
example : tests check_f9cd050fb1b9_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第四十二条（节选）　县级以上人民政府管理节能工作的部门和有关部门的工作人员在节能监督管理工作中有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合条件的节能评估报告予以审查通过的；（二）对未依法进行节能审查或者未通过节能审查的固定资产投资项目予以审批或者核准的；（三）不依法实施监督检查和行政处罚的；（四）违反专项资金使用和管理规定的；（五）对违法用能行为的举报、投诉不依法处理的；（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_c18e0e5a40f5_42 : Rule := ⟨"县级以上人民政府管理节能工作的部门和有关部门的工作人员在节能监督管理工作中", "依法给予处分", none, none, .discipline,
    "对不符合条件的节能评估报告予以审查通过的", ["对未依法进行节能审查或者未通过节能审查的固定资产投资项目予以审批或者核准的", "不依法实施监督检查和行政处罚的", "违反专项资金使用和管理规定的", "对违法用能行为的举报、投诉不依法处理的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_c18e0e5a40f5_42 (e : Evidence) :
    review check_c18e0e5a40f5_42 e = .matched ↔ supported check_c18e0e5a40f5_42 e :=
  matched_iff check_c18e0e5a40f5_42 e
example : tests check_c18e0e5a40f5_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第五十八条（节选）　违反本条例规定，人力资源和社会保障等部门及其工作人员有下列情形之一的，由其所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）截留、侵占、挪用就业专项资金的；（二）违反担保的程序和条件规定提供创业贷款担保的；（三）对职业中介机构疏于管理，造成不良影响的；（四）选定为享受政府培训补贴人员提供就业培训的培训机构，未采取招标等公开、公平方式的；（五）与培训机构串通，或者因审核不严，导致培训机构采取虚报培训人数或者培训时间等手段套取政府培训补贴的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_57e3d3b5b0ff_58 : Rule := ⟨"违反本条例规定，人力资源和社会保障等部门及其工作人员", "由其所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "其所在单位或者上级主管机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "截留、侵占、挪用就业专项资金的", ["违反担保的程序和条件规定提供创业贷款担保的", "对职业中介机构疏于管理，造成不良影响的", "选定为享受政府培训补贴人员提供就业培训的培训机构，未采取招标等公开、公平方式的", "与培训机构串通，或者因审核不严，导致培训机构采取虚报培训人数或者培训时间等手段套取政府培训补贴的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_57e3d3b5b0ff_58 (e : Evidence) :
    review check_57e3d3b5b0ff_58 e = .matched ↔ supported check_57e3d3b5b0ff_58 e :=
  matched_iff check_57e3d3b5b0ff_58 e
example : tests check_57e3d3b5b0ff_58 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第四十七条（节选）　县级以上人民政府财政、审计、发展改革、市场监督管理等部门工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）包庇或者纵容政府非税收入管理违法行为的；（二）对举报和投诉事项拖延、推诿或者不依法处理的；（三）不履行政府非税收入监督管理法定职责的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_1034aad14dff_47 : Rule := ⟨"县级以上人民政府财政、审计、发展改革、市场监督管理等部门工作人员", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "包庇或者纵容政府非税收入管理违法行为的", ["对举报和投诉事项拖延、推诿或者不依法处理的", "不履行政府非税收入监督管理法定职责的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_1034aad14dff_47 (e : Evidence) :
    review check_1034aad14dff_47 e = .matched ↔ supported check_1034aad14dff_47 e :=
  matched_iff check_1034aad14dff_47 e
example : tests check_1034aad14dff_47 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第六十七条（节选）　违反本条例规定，文化和旅游主管部门或者其他有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不执行旅游发展规划和旅游专项规划，造成旅游资源和旅游环境破坏的；（二）不依法颁发有关旅游经营许可证或者执业资格证的；（三）违法向旅游经营者收费、摊派或者实施处罚的；（四）未按法定时限受理、处理旅游投诉或者未按规定移送有关部门的；（五）不依法履行监管职责，发生重大安全事故或者造成重大损失的。
列举行为处分核对
-/
def check_d2e73a7c2a80_67 : Rule := ⟨"违反本条例规定，文化和旅游主管部门或者其他有关部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不执行旅游发展规划和旅游专项规划，造成旅游资源和旅游环境破坏的", ["不依法颁发有关旅游经营许可证或者执业资格证的", "违法向旅游经营者收费、摊派或者实施处罚的", "未按法定时限受理、处理旅游投诉或者未按规定移送有关部门的", "不依法履行监管职责，发生重大安全事故或者造成重大损失的"]⟩
theorem rule_d2e73a7c2a80_67 (e : Evidence) :
    review check_d2e73a7c2a80_67 e = .matched ↔ supported check_d2e73a7c2a80_67 e :=
  matched_iff check_d2e73a7c2a80_67 e
example : tests check_d2e73a7c2a80_67 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第四十七条（节选）　无线电管理机构和其他有关主管部门在无线电监督管理工作中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反法定条件和程序实施无线电频率许可、批准设置和使用无线电台（站）的；（二）未依法实施无线电监测或者检测的；（三）未依法履行监督检查职责或者发现违法行为不及时查处的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_7afb6123e475_47 : Rule := ⟨"无线电管理机构和其他有关主管部门在无线电监督管理工作中，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反法定条件和程序实施无线电频率许可、批准设置和使用无线电台（站）的", ["未依法实施无线电监测或者检测的", "未依法履行监督检查职责或者发现违法行为不及时查处的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_7afb6123e475_47 (e : Evidence) :
    review check_7afb6123e475_47 e = .matched ↔ supported check_7afb6123e475_47 e :=
  matched_iff check_7afb6123e475_47 e
example : tests check_7afb6123e475_47 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第四十三条（节选）　县级以上人民政府及其有关部门的工作人员在林产品质量安全监督管理工作中，有下列行为之一的，对其直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行林产品质量安全监督管理职责的；（二）超越权限发布林产品质量安全信息的；（三）迟报、漏报、谎报或者瞒报重大林产品质量安全突发事件的；（四）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为处分核对
-/
def check_cf7acbb8e847_43 : Rule := ⟨"县级以上人民政府及其有关部门的工作人员在林产品质量安全监督管理工作中，", "对其直接负责的主管人员和其他直接责任人员依法给予处分", none, some "其直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行林产品质量安全监督管理职责的", ["超越权限发布林产品质量安全信息的", "迟报、漏报、谎报或者瞒报重大林产品质量安全突发事件的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_cf7acbb8e847_43 (e : Evidence) :
    review check_cf7acbb8e847_43 e = .matched ↔ supported check_cf7acbb8e847_43 e :=
  matched_iff check_cf7acbb8e847_43 e
example : tests check_cf7acbb8e847_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文节选
第二十二条（节选）　生态环境主管部门或者其他负有生态环境保护监督管理职责的部门及其工作人员在污染源自动监测数据管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_323badb83ed1_22 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "生态环境主管部门或者其他负有生态环境保护监督管理职责的部门及其工作人员在污染源自动监测数据管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_323badb83ed1_22 (e : Evidence) :
    review check_323badb83ed1_22 e = .matched ↔ supported check_323badb83ed1_22 e :=
  matched_iff check_323badb83ed1_22 e
example : tests check_323badb83ed1_22 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第五十一条（节选）　河道主管机关的工作人员以及河道监理人员玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_228549236539_51 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "河道主管机关的工作人员以及河道监理人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_228549236539_51 (e : Evidence) :
    review check_228549236539_51 e = .matched ↔ supported check_228549236539_51 e :=
  matched_iff check_228549236539_51 e
example : tests check_228549236539_51 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第四十六条（节选）　县级以上人民政府渔业主管部门及其工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不按照规定核发养殖证、捕捞许可证或者超捕捞限额指标发放捕捞许可证的；（二）参与或者从事渔业生产经营活动的；（三）违反规定征收、使用渔业资源增殖保护费等款项的；（四）未依法履行渔业安全生产管理职责的；（五）未依法履行水产品质量安全监督管理职责，造成水产品安全事故的；（六）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_1aa3b7c3a431_46 : Rule := ⟨"县级以上人民政府渔业主管部门及其工作人员", "依法给予处分", none, none, .discipline,
    "不按照规定核发养殖证、捕捞许可证或者超捕捞限额指标发放捕捞许可证的", ["参与或者从事渔业生产经营活动的", "违反规定征收、使用渔业资源增殖保护费等款项的", "未依法履行渔业安全生产管理职责的", "未依法履行水产品质量安全监督管理职责，造成水产品安全事故的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_1aa3b7c3a431_46 (e : Evidence) :
    review check_1aa3b7c3a431_46 e = .matched ↔ supported check_1aa3b7c3a431_46 e :=
  matched_iff check_1aa3b7c3a431_46 e
example : tests check_1aa3b7c3a431_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第四十九条（节选）　从事湿地保护和行政管理的工作人员，滥用职权、玩忽职守、徇私舞弊，造成湿地资源破坏的，由县级以上人民政府及有关部门依法给予处分。
履职行为处分核对
-/
def check_017f367cf7cb_49 : Rule := ⟨"", "由县级以上人民政府及有关部门依法给予处分", some "县级以上人民政府及有关部门", none, .discipline,
    "从事湿地保护和行政管理的工作人员，滥用职权、玩忽职守、徇私舞弊，造成湿地资源破坏的", []⟩
theorem rule_017f367cf7cb_49 (e : Evidence) :
    review check_017f367cf7cb_49 e = .matched ↔ supported check_017f367cf7cb_49 e :=
  matched_iff check_017f367cf7cb_49 e
example : tests check_017f367cf7cb_49 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第二十一条（节选）　烟草专卖执法人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_e30e448815a4_21 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "烟草专卖执法人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_e30e448815a4_21 (e : Evidence) :
    review check_e30e448815a4_21 e = .matched ↔ supported check_e30e448815a4_21 e :=
  matched_iff check_e30e448815a4_21 e
example : tests check_e30e448815a4_21 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第六十四条（节选）　省通信管理机构及其他有关部门有下列情形之一的，对直接负责的主管人员和其他责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法行使职权，导致国家利益和公民、法人或者其他组织合法权益受到损害的；（二）泄露电信业务经营者商业秘密的；（三）其他滥用职权、徇私舞弊、玩忽职守的违法行为。
列举行为处分核对
-/
def check_e12f1ac97a7b_64 : Rule := ⟨"省通信管理机构及其他有关部门", "对直接负责的主管人员和其他责任人员，依法给予处分", none, some "直接负责的主管人员和其他责任人员", .discipline,
    "违法行使职权，导致国家利益和公民、法人或者其他组织合法权益受到损害的", ["泄露电信业务经营者商业秘密的", "其他滥用职权、徇私舞弊、玩忽职守的违法行为"]⟩
theorem rule_e12f1ac97a7b_64 (e : Evidence) :
    review check_e12f1ac97a7b_64 e = .matched ↔ supported check_e12f1ac97a7b_64 e :=
  matched_iff check_e12f1ac97a7b_64 e
example : tests check_e12f1ac97a7b_64 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第二十五条（节选）　国家机关及其工作人员在电动自行车消防安全管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_f06651661462_25 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在电动自行车消防安全管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_f06651661462_25 (e : Evidence) :
    review check_f06651661462_25 e = .matched ↔ supported check_f06651661462_25 e :=
  matched_iff check_f06651661462_25 e
example : tests check_f06651661462_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第三十三条（节选）　资源综合利用主管部门和其他有关部门的工作人员在资源综合利用管理工作中，玩忽职守、滥用职权、徇私舞弊，不按本条例规定办理审批、认定，或者不按本条例规定落实优惠政策等事项的，由其所在单位或者上级主管机关给予行政处分。
履职行为行政处分核对
-/
def check_2df9c29578e6_33 : Rule := ⟨"", "由其所在单位或者上级主管机关给予行政处分", some "其所在单位或者上级主管机关", none, .administrative,
    "资源综合利用主管部门和其他有关部门的工作人员在资源综合利用管理工作中，玩忽职守、滥用职权、徇私舞弊，不按本条例规定办理审批、认定，或者不按本条例规定落实优惠政策等事项的", []⟩
theorem rule_2df9c29578e6_33 (e : Evidence) :
    review check_2df9c29578e6_33 e = .matched ↔ supported check_2df9c29578e6_33 e :=
  matched_iff check_2df9c29578e6_33 e
example : tests check_2df9c29578e6_33 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第三十七条（节选）　人力资源和社会保障主管部门工作人员在集体合同的管理和监督工作中，滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_a9f5c93d8fb4_37 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "人力资源和社会保障主管部门工作人员在集体合同的管理和监督工作中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_a9f5c93d8fb4_37 (e : Evidence) :
    review check_a9f5c93d8fb4_37 e = .matched ↔ supported check_a9f5c93d8fb4_37 e :=
  matched_iff check_a9f5c93d8fb4_37 e
example : tests check_a9f5c93d8fb4_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第五十七条（节选）　县级以上人民政府及其有关主管部门和非物质文化遗产保护机构的工作人员，违反本条例规定，有下列行为之一的，由主管部门或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行保护管理职责，造成非物质文化遗产调查中取得的实物图片、资料及档案损毁、流失的；（二）在非物质文化遗产代表性项目和保护单位、代表性传承人评审认定过程中弄虚作假、徇私舞弊的；（三）不采取有效保护措施，造成濒危非物质文化遗产代表性项目失传的；（四）过度开发致使非物质文化遗产遭到破坏或者造成不良影响的；（五）贪污、截留、挪用、挤占非物质文化遗产保护、保存经费的；（六）发现境外组织或者个人违反本条例规定在本行政区域内开展非物质文化遗产调查活动而不予以查处的；（七）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_116bace29055_57 : Rule := ⟨"县级以上人民政府及其有关主管部门和非物质文化遗产保护机构的工作人员，违反本条例规定，", "由主管部门或者监察机关依法给予处分", some "主管部门或者监察机关", none, .discipline,
    "不履行保护管理职责，造成非物质文化遗产调查中取得的实物图片、资料及档案损毁、流失的", ["在非物质文化遗产代表性项目和保护单位、代表性传承人评审认定过程中弄虚作假、徇私舞弊的", "不采取有效保护措施，造成濒危非物质文化遗产代表性项目失传的", "过度开发致使非物质文化遗产遭到破坏或者造成不良影响的", "贪污、截留、挪用、挤占非物质文化遗产保护、保存经费的", "发现境外组织或者个人违反本条例规定在本行政区域内开展非物质文化遗产调查活动而不予以查处的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_116bace29055_57 (e : Evidence) :
    review check_116bace29055_57 e = .matched ↔ supported check_116bace29055_57 e :=
  matched_iff check_116bace29055_57 e
example : tests check_116bace29055_57 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
原文节选
第十六条（节选）　违反本条例规定，设区的市人民政府生态环境主管部门或者其派出机构、县级以上人民政府其他负有监督管理职责的主管部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分。
履职行为处分核对
-/
def check_272ee52d9bcb_16 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，设区的市人民政府生态环境主管部门或者其派出机构、县级以上人民政府其他负有监督管理职责的主管部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_272ee52d9bcb_16 (e : Evidence) :
    review check_272ee52d9bcb_16 e = .matched ↔ supported check_272ee52d9bcb_16 e :=
  matched_iff check_272ee52d9bcb_16 e
example : tests check_272ee52d9bcb_16 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第四十一条（节选）　违反本条例规定，省人民政府林业主管部门、县级以上人民政府及其有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反风景名胜区规划设立各类开发区的；（二）选择不具备相应资质等级的规划编制单位编制风景名胜区规划的；（三）风景名胜区规划批准前批准在龙虎山和龟峰风景名胜区内进行建设活动的；（四）擅自修改风景名胜区规划的；（五）不依法履行监督管理职责的其他行为。
列举行为处分核对
-/
def check_f49e4e0b1b01_41 : Rule := ⟨"违反本条例规定，省人民政府林业主管部门、县级以上人民政府及其有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反风景名胜区规划设立各类开发区的", ["选择不具备相应资质等级的规划编制单位编制风景名胜区规划的", "风景名胜区规划批准前批准在龙虎山和龟峰风景名胜区内进行建设活动的", "擅自修改风景名胜区规划的", "不依法履行监督管理职责的其他行为"]⟩
theorem rule_f49e4e0b1b01_41 (e : Evidence) :
    review check_f49e4e0b1b01_41 e = .matched ↔ supported check_f49e4e0b1b01_41 e :=
  matched_iff check_f49e4e0b1b01_41 e
example : tests check_f49e4e0b1b01_41 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
