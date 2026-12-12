import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第五十六条（节选）　违反本条例规定，县级以上人民政府及其有关部门的工作人员在人民调解工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_396b79cd5006_56 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，县级以上人民政府及其有关部门的工作人员在人民调解工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_396b79cd5006_56 (e : Evidence) :
    review check_396b79cd5006_56 e = .matched ↔ supported check_396b79cd5006_56 e :=
  matched_iff check_396b79cd5006_56 e
example : tests check_396b79cd5006_56 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第二十六条（节选）　冰川所在地各级人民政府、有关部门不履行冰川保护职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_3f3efb4dc3c9_26 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "冰川所在地各级人民政府、有关部门不履行冰川保护职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_3f3efb4dc3c9_26 (e : Evidence) :
    review check_3f3efb4dc3c9_26 e = .matched ↔ supported check_3f3efb4dc3c9_26 e :=
  matched_iff check_3f3efb4dc3c9_26 e
example : tests check_3f3efb4dc3c9_26 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第四十五条（节选）　生态环境主管部门或者其他负有固体废物污染环境防治监督管理职责的部门，在固体废物污染环境防治工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_8ec04bb8721f_45 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "生态环境主管部门或者其他负有固体废物污染环境防治监督管理职责的部门，在固体废物污染环境防治工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_8ec04bb8721f_45 (e : Evidence) :
    review check_8ec04bb8721f_45 e = .matched ↔ supported check_8ec04bb8721f_45 e :=
  matched_iff check_8ec04bb8721f_45 e
example : tests check_8ec04bb8721f_45 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第五十四条（节选）　各级人民政府、有关部门不依法履行国家固边兴边富民行动示范区创建工作职责，或者存在其他滥用职权、玩忽职守、徇私舞弊行为的，对直接负责的主管人员和其他责任人员依法给予处分。
履职行为处分核对
-/
def check_a6a525d62e0b_54 : Rule := ⟨"", "对直接负责的主管人员和其他责任人员依法给予处分", none, some "直接负责的主管人员和其他责任人员", .discipline,
    "各级人民政府、有关部门不依法履行国家固边兴边富民行动示范区创建工作职责，或者存在其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_a6a525d62e0b_54 (e : Evidence) :
    review check_a6a525d62e0b_54 e = .matched ↔ supported check_a6a525d62e0b_54 e :=
  matched_iff check_a6a525d62e0b_54 e
example : tests check_a6a525d62e0b_54 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第三十九条（节选）　违反本条例规定，各级人民政府及有关部门不履行社区治理职责，滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_c4abc0ad9c84_39 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反本条例规定，各级人民政府及有关部门不履行社区治理职责，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_c4abc0ad9c84_39 (e : Evidence) :
    review check_c4abc0ad9c84_39 e = .matched ↔ supported check_c4abc0ad9c84_39 e :=
  matched_iff check_c4abc0ad9c84_39 e
example : tests check_c4abc0ad9c84_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第六十二条（节选）　负有安全生产监督管理职责的部门的工作人员在安全生产管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_c565314c7ae0_62 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "负有安全生产监督管理职责的部门的工作人员在安全生产管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_c565314c7ae0_62 (e : Evidence) :
    review check_c565314c7ae0_62 e = .matched ↔ supported check_c565314c7ae0_62 e :=
  matched_iff check_c565314c7ae0_62 e
example : tests check_c565314c7ae0_62 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第四十条（节选）　各级人民政府、有关部门在农牧民专业合作社建设和发展工作中，滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_d65b11640eb8_40 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "各级人民政府、有关部门在农牧民专业合作社建设和发展工作中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_d65b11640eb8_40 (e : Evidence) :
    review check_d65b11640eb8_40 e = .matched ↔ supported check_d65b11640eb8_40 e :=
  matched_iff check_d65b11640eb8_40 e
example : tests check_d65b11640eb8_40 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第七十一条（节选）　国家机关及其工作人员在未成年人保护工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_4bf38e4a815f_71 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "国家机关及其工作人员在未成年人保护工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_4bf38e4a815f_71 (e : Evidence) :
    review check_4bf38e4a815f_71 e = .matched ↔ supported check_4bf38e4a815f_71 e :=
  matched_iff check_4bf38e4a815f_71 e
example : tests check_4bf38e4a815f_71 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第五十二条（节选）　档案行政部门工作人员滥用职权、徇私舞弊、玩忽职守的，由县级以上人民政府档案行政部门和有关主管部门依法给予处分。
履职行为处分核对
-/
def check_2baa97a9bbce_52 : Rule := ⟨"", "由县级以上人民政府档案行政部门和有关主管部门依法给予处分", some "县级以上人民政府档案行政部门和有关主管部门", none, .discipline,
    "档案行政部门工作人员滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_2baa97a9bbce_52 (e : Evidence) :
    review check_2baa97a9bbce_52 e = .matched ↔ supported check_2baa97a9bbce_52 e :=
  matched_iff check_2baa97a9bbce_52 e
example : tests check_2baa97a9bbce_52 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第四十八条（节选）　各级人民政府、有关部门不依法履行森林资源保护工作职责，玩忽职守、滥用职权、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_e48b5233847f_48 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "各级人民政府、有关部门不依法履行森林资源保护工作职责，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_e48b5233847f_48 (e : Evidence) :
    review check_e48b5233847f_48 e = .matched ↔ supported check_e48b5233847f_48 e :=
  matched_iff check_e48b5233847f_48 e
example : tests check_e48b5233847f_48 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第五十二条（节选）　违反本办法第四十八条规定，县级以上人民政府水行政主管部门及其水政监督检查人员玩忽职守、滥用职权、徇私舞弊的，由有关部门对主要责任人员和其他直接责任人员，依法给予行政处分。
履职行为行政处分核对
-/
def check_2a384ddce6c1_52 : Rule := ⟨"", "由有关部门对主要责任人员和其他直接责任人员，依法给予行政处分", some "有关部门", some "主要责任人员和其他直接责任人员", .administrative,
    "违反本办法第四十八条规定，县级以上人民政府水行政主管部门及其水政监督检查人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_2a384ddce6c1_52 (e : Evidence) :
    review check_2a384ddce6c1_52 e = .matched ↔ supported check_2a384ddce6c1_52 e :=
  matched_iff check_2a384ddce6c1_52 e
example : tests check_2a384ddce6c1_52 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第六十八条（节选）　有关行政部门及其工作人员违反本办法规定，玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他责任人依法给予处分；
履职行为处分核对
-/
def check_eb986fca3ed3_68 : Rule := ⟨"", "由其所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他责任人依法给予处分", some "其所在单位或者上级主管部门、监察机关", some "直接负责的主管人员和其他责任人", .discipline,
    "有关行政部门及其工作人员违反本办法规定，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_eb986fca3ed3_68 (e : Evidence) :
    review check_eb986fca3ed3_68 e = .matched ↔ supported check_eb986fca3ed3_68 e :=
  matched_iff check_eb986fca3ed3_68 e
example : tests check_eb986fca3ed3_68 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第四十七条（节选）　各级人民政府、有关部门在畜牧业发展和监督管理工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_ba9b2324490a_47 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "各级人民政府、有关部门在畜牧业发展和监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_ba9b2324490a_47 (e : Evidence) :
    review check_ba9b2324490a_47 e = .matched ↔ supported check_ba9b2324490a_47 e :=
  matched_iff check_ba9b2324490a_47 e
example : tests check_ba9b2324490a_47 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第五十六条（节选）　县级以上人民政府科学技术行政等有关部门不依法履行科学技术行政管理职责，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_54079843570b_56 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府科学技术行政等有关部门不依法履行科学技术行政管理职责，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_54079843570b_56 (e : Evidence) :
    review check_54079843570b_56 e = .matched ↔ supported check_54079843570b_56 e :=
  matched_iff check_54079843570b_56 e
example : tests check_54079843570b_56 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第三十七条（节选）　各级人民政府、有关部门和单位在红十字工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_6a78d5be8e88_37 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府、有关部门和单位在红十字工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_6a78d5be8e88_37 (e : Evidence) :
    review check_6a78d5be8e88_37 e = .matched ↔ supported check_6a78d5be8e88_37 e :=
  matched_iff check_6a78d5be8e88_37 e
example : tests check_6a78d5be8e88_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第五十五条（节选）　草原监督机构和草原管理机构工作人员以及相关国家机关工作人员有下列行为之一的，由所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）滥用职权、徇私舞弊、侵犯草原使用权或经营权的；（二）截留、挪用草原植被恢复费的；（三）对违法行为不予查处，造成严重后果的；（四）未及时提供草原生产与生态监测预警信息，或接到预警信息未及时采取相应措施的。
列举行为行政处分核对
-/
def check_8d22e6f31869_55 : Rule := ⟨"草原监督机构和草原管理机构工作人员以及相关国家机关工作人员", "由所在单位或者上级主管部门给予行政处分", some "所在单位或者上级主管部门", none, .administrative,
    "滥用职权、徇私舞弊、侵犯草原使用权或经营权的", ["截留、挪用草原植被恢复费的", "对违法行为不予查处，造成严重后果的", "未及时提供草原生产与生态监测预警信息，或接到预警信息未及时采取相应措施的"]⟩
theorem rule_8d22e6f31869_55 (e : Evidence) :
    review check_8d22e6f31869_55 e = .matched ↔ supported check_8d22e6f31869_55 e :=
  matched_iff check_8d22e6f31869_55 e
example : tests check_8d22e6f31869_55 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第四十五条（节选）　文化主管部门和其他有关部门的工作人员在非物质文化遗产保护、保存工作中玩忽职守、滥用职权、徇私舞弊，以及在进行非物质文化遗产调查时侵犯调查对象风俗习惯，造成严重后果的，依法给予行政处分；
履职行为行政处分核对
-/
def check_2f78473c90f6_45 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "文化主管部门和其他有关部门的工作人员在非物质文化遗产保护、保存工作中玩忽职守、滥用职权、徇私舞弊，以及在进行非物质文化遗产调查时侵犯调查对象风俗习惯，造成严重后果的", []⟩
theorem rule_2f78473c90f6_45 (e : Evidence) :
    review check_2f78473c90f6_45 e = .matched ↔ supported check_2f78473c90f6_45 e :=
  matched_iff check_2f78473c90f6_45 e
example : tests check_2f78473c90f6_45 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第三十八条（节选）　有关国家机关不依法履行预防未成年人犯罪职责，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_b7d1c1323c52_38 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关国家机关不依法履行预防未成年人犯罪职责，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_b7d1c1323c52_38 (e : Evidence) :
    review check_b7d1c1323c52_38 e = .matched ↔ supported check_b7d1c1323c52_38 e :=
  matched_iff check_b7d1c1323c52_38 e
example : tests check_b7d1c1323c52_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第五十三条（节选）　住房和城乡建设主管部门或者其他有关部门以及建设工程安全监督机构的工作人员，在建设工程安全生产监督管理工作中玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者监察机关给予行政处分；
履职行为行政处分核对
-/
def check_0fc350cb0dbe_53 : Rule := ⟨"", "由其所在单位或者监察机关给予行政处分", some "其所在单位或者监察机关", none, .administrative,
    "住房和城乡建设主管部门或者其他有关部门以及建设工程安全监督机构的工作人员，在建设工程安全生产监督管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_0fc350cb0dbe_53 (e : Evidence) :
    review check_0fc350cb0dbe_53 e = .matched ↔ supported check_0fc350cb0dbe_53 e :=
  matched_iff check_0fc350cb0dbe_53 e
example : tests check_0fc350cb0dbe_53 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第五十四条（节选）　违反本条例规定，各级人民政府、有关部门不依法履行文物保护职责，滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_51bd77633b37_54 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反本条例规定，各级人民政府、有关部门不依法履行文物保护职责，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_51bd77633b37_54 (e : Evidence) :
    review check_51bd77633b37_54 e = .matched ↔ supported check_51bd77633b37_54 e :=
  matched_iff check_51bd77633b37_54 e
example : tests check_51bd77633b37_54 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第九十条（节选）　县级以上人民政府旅游主管部门及相关部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由主管部门和监察机关依法给予处分。
履职行为处分核对
-/
def check_88912db05c36_90 : Rule := ⟨"", "由主管部门和监察机关依法给予处分", some "主管部门和监察机关", none, .discipline,
    "县级以上人民政府旅游主管部门及相关部门的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_88912db05c36_90 (e : Evidence) :
    review check_88912db05c36_90 e = .matched ↔ supported check_88912db05c36_90 e :=
  matched_iff check_88912db05c36_90 e
example : tests check_88912db05c36_90 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第四十八条（节选）　违反本条例规定，各级人民政府、有关部门不履行民族团结进步模范区创建职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_a8e2555458c8_48 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反本条例规定，各级人民政府、有关部门不履行民族团结进步模范区创建职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_a8e2555458c8_48 (e : Evidence) :
    review check_a8e2555458c8_48 e = .matched ↔ supported check_a8e2555458c8_48 e :=
  matched_iff check_a8e2555458c8_48 e
example : tests check_a8e2555458c8_48 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第三十二条（节选）　县级以上气象主管机构及其所属气象台站的工作人员由于玩忽职守，导致重大灾害性天气警报漏报、错报，以及丢失或者毁坏原始气象探测资料、伪造气象资料等事故的，依法给予行政处分；
履职行为行政处分核对
-/
def check_dab0a617fa17_32 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "县级以上气象主管机构及其所属气象台站的工作人员由于玩忽职守，导致重大灾害性天气警报漏报、错报，以及丢失或者毁坏原始气象探测资料、伪造气象资料等事故的", []⟩
theorem rule_dab0a617fa17_32 (e : Evidence) :
    review check_dab0a617fa17_32 e = .matched ↔ supported check_dab0a617fa17_32 e :=
  matched_iff check_dab0a617fa17_32 e
example : tests check_dab0a617fa17_32 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第六十条（节选）　各级人民政府、生态环境主管部门及其派出机构和其他负有水环境保护监督管理职责的部门及其工作人员在水污染防治工作中，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_1b3607fc53e0_60 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府、生态环境主管部门及其派出机构和其他负有水环境保护监督管理职责的部门及其工作人员在水污染防治工作中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_1b3607fc53e0_60 (e : Evidence) :
    review check_1b3607fc53e0_60 e = .matched ↔ supported check_1b3607fc53e0_60 e :=
  matched_iff check_1b3607fc53e0_60 e
example : tests check_1b3607fc53e0_60 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第四十三条（节选）　各级人民政府、有关部门不履行测绘管理职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_b60c080c7ac0_43 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "各级人民政府、有关部门不履行测绘管理职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_b60c080c7ac0_43 (e : Evidence) :
    review check_b60c080c7ac0_43 e = .matched ↔ supported check_b60c080c7ac0_43 e :=
  matched_iff check_b60c080c7ac0_43 e
example : tests check_b60c080c7ac0_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第四十一条（节选）　违反本条例规定，各级人民政府以及林业草原、自然资源、生态环境、住房城乡建设、水行政、农业农村等有关部门不履行湿地保护管理职责，滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_78fb7a790ec8_41 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反本条例规定，各级人民政府以及林业草原、自然资源、生态环境、住房城乡建设、水行政、农业农村等有关部门不履行湿地保护管理职责，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_78fb7a790ec8_41 (e : Evidence) :
    review check_78fb7a790ec8_41 e = .matched ↔ supported check_78fb7a790ec8_41 e :=
  matched_iff check_78fb7a790ec8_41 e
example : tests check_78fb7a790ec8_41 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第三十六条（节选）　有关国家机关不依法履行通信设施建设与保护职责，或者存在其他滥用职权、玩忽职守、徇私舞弊行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_6c815ebee569_36 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关国家机关不依法履行通信设施建设与保护职责，或者存在其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_6c815ebee569_36 (e : Evidence) :
    review check_6c815ebee569_36 e = .matched ↔ supported check_6c815ebee569_36 e :=
  matched_iff check_6c815ebee569_36 e
example : tests check_6c815ebee569_36 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第二十七条（节选）　气象主管机构工作人员在防雷工作中玩忽职守、滥用职权、徇私舞弊，导致雷电灾害重大事故的，由所在单位或者上级主管机构依法给予行政处分；
履职行为行政处分核对
-/
def check_67c3ed3cee5e_27 : Rule := ⟨"", "由所在单位或者上级主管机构依法给予行政处分", some "所在单位或者上级主管机构", none, .administrative,
    "气象主管机构工作人员在防雷工作中玩忽职守、滥用职权、徇私舞弊，导致雷电灾害重大事故的", []⟩
theorem rule_67c3ed3cee5e_27 (e : Evidence) :
    review check_67c3ed3cee5e_27 e = .matched ↔ supported check_67c3ed3cee5e_27 e :=
  matched_iff check_67c3ed3cee5e_27 e
example : tests check_67c3ed3cee5e_27 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
