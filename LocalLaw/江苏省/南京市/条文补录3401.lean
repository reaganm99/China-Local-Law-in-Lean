import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第二十八条（节选）　规划、教育、国土资源、住房和城乡建设等行政主管部门的工作人员有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反本条例第十九条规定，未及时办理接管手续的；（二）违反本条例第二十条规定，对不符合法定条件的建设单位核发规划核实合格书的；（三）违反本条例第二十条规定，对不合格的建设工程办理竣工验收备案或者房屋产权登记的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_2b08650ee011_28 : Rule := ⟨"规划、教育、国土资源、住房和城乡建设等行政主管部门的工作人员", "依法给予行政处分", none, none, .administrative,
    "违反本条例第十九条规定，未及时办理接管手续的", ["违反本条例第二十条规定，对不符合法定条件的建设单位核发规划核实合格书的", "违反本条例第二十条规定，对不合格的建设工程办理竣工验收备案或者房屋产权登记的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_2b08650ee011_28 (e : Evidence) :
    review check_2b08650ee011_28 e = .matched ↔ supported check_2b08650ee011_28 e :=
  matched_iff check_2b08650ee011_28 e
example : tests check_2b08650ee011_28 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第八十三条（节选）　物业管理行政主管部门、政府相关职能部门、街道办事处（镇人民政府）相关工作人员违反本条例规定，有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可或者行政处罚的；（二）未按照规定履行监督检查职责的；（三）发现违法行为不及时查处，或者包庇、纵容违法行为的；（四）其他玩忽职守、滥用职权、徇私舞弊的情形。
列举行为处分核对
-/
def check_0d36b2fd5de1_83 : Rule := ⟨"物业管理行政主管部门、政府相关职能部门、街道办事处（镇人民政府）相关工作人员违反本条例规定，", "依法给予处分", none, none, .discipline,
    "违法实施行政许可或者行政处罚的", ["未按照规定履行监督检查职责的", "发现违法行为不及时查处，或者包庇、纵容违法行为的", "其他玩忽职守、滥用职权、徇私舞弊的情形"]⟩
theorem rule_0d36b2fd5de1_83 (e : Evidence) :
    review check_0d36b2fd5de1_83 e = .matched ↔ supported check_0d36b2fd5de1_83 e :=
  matched_iff check_0d36b2fd5de1_83 e
example : tests check_0d36b2fd5de1_83 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第三十六条（节选）　地下文物保护相关部门及其工作人员违反本条例规定，在地下文物保护工作中有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不履行职责或者发现违法行为不予查处的；（二）因失职造成地下文物损毁或者流失的；（三）贪污、挪用地下文物保护经费的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_e5fb432bb24b_36 : Rule := ⟨"地下文物保护相关部门及其工作人员违反本条例规定，在地下文物保护工作中", "对负有责任的主管人员和其他直接责任人员依法给予行政处分", none, some "负有责任的主管人员和其他直接责任人员", .administrative,
    "不履行职责或者发现违法行为不予查处的", ["因失职造成地下文物损毁或者流失的", "贪污、挪用地下文物保护经费的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_e5fb432bb24b_36 (e : Evidence) :
    review check_e5fb432bb24b_36 e = .matched ↔ supported check_e5fb432bb24b_36 e :=
  matched_iff check_e5fb432bb24b_36 e
example : tests check_e5fb432bb24b_36 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第五十九条（节选）　生态环境和有关主管部门及其工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不符合行政许可条件准予行政许可的；（二）篡改、伪造或者指使篡改、伪造监测数据的；（三）应当依法公开大气环境质量信息而未公开的；（四）依法应当作出行政处罚决定而未作出的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_7be9f2a3a457_59 : Rule := ⟨"生态环境和有关主管部门及其工作人员", "依法给予处分", none, none, .discipline,
    "不符合行政许可条件准予行政许可的", ["篡改、伪造或者指使篡改、伪造监测数据的", "应当依法公开大气环境质量信息而未公开的", "依法应当作出行政处罚决定而未作出的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_7be9f2a3a457_59 (e : Evidence) :
    review check_7be9f2a3a457_59 e = .matched ↔ supported check_7be9f2a3a457_59 e :=
  matched_iff check_7be9f2a3a457_59 e
example : tests check_7be9f2a3a457_59 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第七十一条（节选）　房屋安全行政主管部门和相关行政主管部门工作人员违反本条例规定，有下列情形之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对法定职权范围内的事项未依法受理、敷衍拖延的；（二）未依法实施行政许可或者行政处罚的；（三）在监督检查中发现重大隐患不及时处理造成重大事故的；（四）在监督检查中不遵守法定程序或者对监督检查情况和处理结果未如实记录、归档的；（五）利用职权牟取部门或者个人利益的；（六）其他玩忽职守、滥用职权、徇私舞弊的情形。
列举行为行政处分核对
-/
def check_6d2f56e34b06_71 : Rule := ⟨"房屋安全行政主管部门和相关行政主管部门工作人员违反本条例规定，", "依法给予行政处分", none, none, .administrative,
    "对法定职权范围内的事项未依法受理、敷衍拖延的", ["未依法实施行政许可或者行政处罚的", "在监督检查中发现重大隐患不及时处理造成重大事故的", "在监督检查中不遵守法定程序或者对监督检查情况和处理结果未如实记录、归档的", "利用职权牟取部门或者个人利益的", "其他玩忽职守、滥用职权、徇私舞弊的情形"]⟩
theorem rule_6d2f56e34b06_71 (e : Evidence) :
    review check_6d2f56e34b06_71 e = .matched ↔ supported check_6d2f56e34b06_71 e :=
  matched_iff check_6d2f56e34b06_71 e
example : tests check_6d2f56e34b06_71 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第三十四条（节选）　市技术市场管理机构及其工作人员，在技术市场管理工作中有下列情形之一的，由市科学技术行政部门对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任：（一）未履行法定职责造成后果的；（二）利用职权谋取部门或者个人利益的；（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_6746d94ace10_34 : Rule := ⟨"市技术市场管理机构及其工作人员，在技术市场管理工作中", "由市科学技术行政部门对直接负责的主管人员和其他直接责任人员给予行政处分", some "市科学技术行政部门", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "未履行法定职责造成后果的", ["利用职权谋取部门或者个人利益的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_6746d94ace10_34 (e : Evidence) :
    review check_6746d94ace10_34 e = .matched ↔ supported check_6746d94ace10_34 e :=
  matched_iff check_6746d94ace10_34 e
example : tests check_6746d94ace10_34 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第五十八条（节选）　违反本条例规定，有关单位及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法履行保护残疾人法定职责导致严重后果的；（二）对侵害残疾人权益的行为，经投诉举报未及时制止，或者未给予受害残疾人必要帮助导致严重后果的；（三）其他严重侵害残疾人权益的行为。
列举行为处分核对
-/
def check_b6dd69a2af10_58 : Rule := ⟨"违反本条例规定，有关单位及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法履行保护残疾人法定职责导致严重后果的", ["对侵害残疾人权益的行为，经投诉举报未及时制止，或者未给予受害残疾人必要帮助导致严重后果的", "其他严重侵害残疾人权益的行为"]⟩
theorem rule_b6dd69a2af10_58 (e : Evidence) :
    review check_b6dd69a2af10_58 e = .matched ↔ supported check_b6dd69a2af10_58 e :=
  matched_iff check_b6dd69a2af10_58 e
example : tests check_b6dd69a2af10_58 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第三十二条（节选）　非物质文化遗产保护相关部门及其工作人员违反本条例规定，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行或者不正确履行非物质文化遗产保护、监督、管理职责的；（二）违反法定条件或者程序认定代表性项目、代表性传承人的；（三）对列入濒危项目名录的代表性项目未及时采取抢救性保护措施，造成严重后果的；（四）截留、挪用、侵占非物质文化遗产保护专项资金的；（五）其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_d17ffa001aa2_32 : Rule := ⟨"非物质文化遗产保护相关部门及其工作人员违反本条例规定，", "依法给予处分", none, none, .discipline,
    "不履行或者不正确履行非物质文化遗产保护、监督、管理职责的", ["违反法定条件或者程序认定代表性项目、代表性传承人的", "对列入濒危项目名录的代表性项目未及时采取抢救性保护措施，造成严重后果的", "截留、挪用、侵占非物质文化遗产保护专项资金的", "其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_d17ffa001aa2_32 (e : Evidence) :
    review check_d17ffa001aa2_32 e = .matched ↔ supported check_d17ffa001aa2_32 e :=
  matched_iff check_d17ffa001aa2_32 e
example : tests check_d17ffa001aa2_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
