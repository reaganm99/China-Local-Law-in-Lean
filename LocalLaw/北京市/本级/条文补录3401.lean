import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第二十五条（节选）　园林绿化、城市管理综合执法部门及其他有关部门的工作人员在古树名木的保护管理工作中，滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级机关给予行政处分；
履职行为行政处分核对
-/
def check_f821c3e47422_25 : Rule := ⟨"", "由其所在单位或者上级机关给予行政处分", some "其所在单位或者上级机关", none, .administrative,
    "园林绿化、城市管理综合执法部门及其他有关部门的工作人员在古树名木的保护管理工作中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_f821c3e47422_25 (e : Evidence) :
    review check_f821c3e47422_25 e = .matched ↔ supported check_f821c3e47422_25 e :=
  matched_iff check_f821c3e47422_25 e
example : tests check_f821c3e47422_25 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第四十二条（节选）　本市气象工作人员由于玩忽职守，导致重大漏报、错报公众气象预报、灾害性天气警报，以及丢失或者毁坏原始气象探测资料、伪造气象资料等事故的，依法给予行政处分；
履职行为行政处分核对
-/
def check_de0bb4aa3ade_42 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "本市气象工作人员由于玩忽职守，导致重大漏报、错报公众气象预报、灾害性天气警报，以及丢失或者毁坏原始气象探测资料、伪造气象资料等事故的", []⟩
theorem rule_de0bb4aa3ade_42 (e : Evidence) :
    review check_de0bb4aa3ade_42 e = .matched ↔ supported check_de0bb4aa3ade_42 e :=
  matched_iff check_de0bb4aa3ade_42 e
example : tests check_de0bb4aa3ade_42 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《北京市就业援助规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c
原文节选
第十八条（节选）　有关行政部门、公共就业服务机构及其工作人员违反本规定，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_41920b4784ac_18 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关行政部门、公共就业服务机构及其工作人员违反本规定，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_41920b4784ac_18 (e : Evidence) :
    review check_41920b4784ac_18 e = .matched ↔ supported check_41920b4784ac_18 e :=
  matched_iff check_41920b4784ac_18 e
example : tests check_41920b4784ac_18 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第三十七条（节选）　国家工作人员在技术市场管理工作中徇私舞弊、收受贿赂、玩忽职守、滥用职权的，由所在单位或者上级主管部门给予处分；
履职行为处分核对
-/
def check_c045ca4c6261_37 : Rule := ⟨"", "由所在单位或者上级主管部门给予处分", some "所在单位或者上级主管部门", none, .discipline,
    "国家工作人员在技术市场管理工作中徇私舞弊、收受贿赂、玩忽职守、滥用职权的", []⟩
theorem rule_c045ca4c6261_37 (e : Evidence) :
    review check_c045ca4c6261_37 e = .matched ↔ supported check_c045ca4c6261_37 e :=
  matched_iff check_c045ca4c6261_37 e
example : tests check_c045ca4c6261_37 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第二十五条（节选）　国家机关工作人员在京津冀一卡通服务管理工作中不履行或者不正确履行职责的，对负有责任的领导人员和直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_45d8995b8dcc_25 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "国家机关工作人员在京津冀一卡通服务管理工作中不履行或者不正确履行职责的", []⟩
theorem rule_45d8995b8dcc_25 (e : Evidence) :
    review check_45d8995b8dcc_25 e = .matched ↔ supported check_45d8995b8dcc_25 e :=
  matched_iff check_45d8995b8dcc_25 e
example : tests check_45d8995b8dcc_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第五十四条（节选）　违反本条例的规定，道路运输管理机构的工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不按照法定条件、程序和期限实施行政许可的；（二）没有法定依据或者不遵守法定程序实施行政处罚的；（三）在执行公务时发现违法行为不及时查处，造成严重后果的；（四）参与或者变相参与道路运输经营以及道路运输相关业务的；（五）利用职务便利，索取他人财物或者收受他人财物，为他人谋利的；（六）要求当事人承担非法定义务的；（七）截留、挪用、私分或者变相私分查封、扣押、没收的财物的；（八）对生产安全事故隐瞒不报、谎报或者拖延不报的；（九）其他违法行为。
列举行为处分核对
-/
def check_80728dd05c7f_54 : Rule := ⟨"违反本条例的规定，道路运输管理机构的工作人员", "依法给予处分", none, none, .discipline,
    "不按照法定条件、程序和期限实施行政许可的", ["没有法定依据或者不遵守法定程序实施行政处罚的", "在执行公务时发现违法行为不及时查处，造成严重后果的", "参与或者变相参与道路运输经营以及道路运输相关业务的", "利用职务便利，索取他人财物或者收受他人财物，为他人谋利的", "要求当事人承担非法定义务的", "截留、挪用、私分或者变相私分查封、扣押、没收的财物的", "对生产安全事故隐瞒不报、谎报或者拖延不报的", "其他违法行为"]⟩
theorem rule_80728dd05c7f_54 (e : Evidence) :
    review check_80728dd05c7f_54 e = .matched ↔ supported check_80728dd05c7f_54 e :=
  matched_iff check_80728dd05c7f_54 e
example : tests check_80728dd05c7f_54 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
