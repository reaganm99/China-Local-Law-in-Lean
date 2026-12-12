import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第四十四条（节选）　违反本条例规定，市和县、区住房和城乡建设管理部门、街道办事处、乡镇人民政府或者其他有关行政管理部门及其工作人员有滥用职权、徇私舞弊、玩忽职守等行为的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_07db8bafcc31_44 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，市和县、区住房和城乡建设管理部门、街道办事处、乡镇人民政府或者其他有关行政管理部门及其工作人员有滥用职权、徇私舞弊、玩忽职守等行为的", []⟩
theorem rule_07db8bafcc31_44 (e : Evidence) :
    review check_07db8bafcc31_44 e = .matched ↔ supported check_07db8bafcc31_44 e :=
  matched_iff check_07db8bafcc31_44 e
example : tests check_07db8bafcc31_44 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第二十二条（节选）　负有反餐饮浪费职责的有关部门及其工作人员在工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_6d7eafdbf981_22 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "负有反餐饮浪费职责的有关部门及其工作人员在工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_6d7eafdbf981_22 (e : Evidence) :
    review check_6d7eafdbf981_22 e = .matched ↔ supported check_6d7eafdbf981_22 e :=
  matched_iff check_6d7eafdbf981_22 e
example : tests check_6d7eafdbf981_22 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第三十六条（节选）　地名主管部门和其他相关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员，依法给予行政处分。
履职行为行政处分核对
-/
def check_d817c29c4d9b_36 : Rule := ⟨"", "由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员，依法给予行政处分", some "其所在单位或者上级主管部门", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "地名主管部门和其他相关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_d817c29c4d9b_36 (e : Evidence) :
    review check_d817c29c4d9b_36 e = .matched ↔ supported check_d817c29c4d9b_36 e :=
  matched_iff check_d817c29c4d9b_36 e
example : tests check_d817c29c4d9b_36 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第三十八条（节选）　市房地产行政主管部门和其他有关部门的工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_9e2aeb89dcff_38 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市房地产行政主管部门和其他有关部门的工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_9e2aeb89dcff_38 (e : Evidence) :
    review check_9e2aeb89dcff_38 e = .matched ↔ supported check_9e2aeb89dcff_38 e :=
  matched_iff check_9e2aeb89dcff_38 e
example : tests check_9e2aeb89dcff_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第三十四条（节选）　违反本条例规定，市城市建设档案行政主管部门、管理机构及其工作人员滥用职权、玩忽职守、徇私舞弊或者泄露国家秘密、商业秘密、个人隐私的，对有关人员依法给予处分。
履职行为处分核对
-/
def check_55060b2510ec_34 : Rule := ⟨"", "对有关人员依法给予处分", none, some "有关人员", .discipline,
    "违反本条例规定，市城市建设档案行政主管部门、管理机构及其工作人员滥用职权、玩忽职守、徇私舞弊或者泄露国家秘密、商业秘密、个人隐私的", []⟩
theorem rule_55060b2510ec_34 (e : Evidence) :
    review check_55060b2510ec_34 e = .matched ↔ supported check_55060b2510ec_34 e :=
  matched_iff check_55060b2510ec_34 e
example : tests check_55060b2510ec_34 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第三十六条（节选）　城市管理行政执法部门和有关行政管理部门及其工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未履行巡查职责，或者巡查发现问题未及时报告，或者发现违法行为后未及时制止、移送；（二）使用或者损毁查封、扣押的物品；（三）采用非法手段收集证据或者伪造、隐匿证据；（四）泄露举报人信息；（五）对违法行为不查处或者帮助违法行为人逃避查处；（六）擅自设立行政处罚或者改变种类、幅度，违反法定程序；（七）对涉嫌犯罪的案件不移交；（八）截留、私分涉案物品或者罚款、没收财物；（九）利用职务便利，索取或者收受他人财物;（十）违规使用行政执法车辆和制式服装；（十一）不履行城市管理行政执法协助义务；（十二）其他滥用职权、玩忽职守、徇私舞弊行为。
列举行为处分核对
-/
def check_d5683fd7101c_36 : Rule := ⟨"城市管理行政执法部门和有关行政管理部门及其工作人员", "依法给予处分", none, none, .discipline,
    "未履行巡查职责，或者巡查发现问题未及时报告，或者发现违法行为后未及时制止、移送", ["使用或者损毁查封、扣押的物品", "采用非法手段收集证据或者伪造、隐匿证据", "泄露举报人信息", "对违法行为不查处或者帮助违法行为人逃避查处", "擅自设立行政处罚或者改变种类、幅度，违反法定程序", "对涉嫌犯罪的案件不移交", "截留、私分涉案物品或者罚款、没收财物", "利用职务便利，索取或者收受他人财物", "违规使用行政执法车辆和制式服装", "不履行城市管理行政执法协助义务", "其他滥用职权、玩忽职守、徇私舞弊行为"]⟩
theorem rule_d5683fd7101c_36 (e : Evidence) :
    review check_d5683fd7101c_36 e = .matched ↔ supported check_d5683fd7101c_36 e :=
  matched_iff check_d5683fd7101c_36 e
example : tests check_d5683fd7101c_36 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第三十九条（节选）　教育行政部门及其他相关部门工作人员在学前教育管理工作中玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级行政主管部门依法给予行政处分。
履职行为行政处分核对
-/
def check_ce006ee71984_39 : Rule := ⟨"", "由其所在单位或者上级行政主管部门依法给予行政处分", some "其所在单位或者上级行政主管部门", none, .administrative,
    "教育行政部门及其他相关部门工作人员在学前教育管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_ce006ee71984_39 (e : Evidence) :
    review check_ce006ee71984_39 e = .matched ↔ supported check_ce006ee71984_39 e :=
  matched_iff check_ce006ee71984_39 e
example : tests check_ce006ee71984_39 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第五十二条（节选）　城乡建设等行政主管部门和市政设施管理机构的工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_060a05c4725d_52 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "城乡建设等行政主管部门和市政设施管理机构的工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_060a05c4725d_52 (e : Evidence) :
    review check_060a05c4725d_52 e = .matched ↔ supported check_060a05c4725d_52 e :=
  matched_iff check_060a05c4725d_52 e
example : tests check_060a05c4725d_52 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第三十条（节选）　负有扬尘污染防治监督管理职责的部门及其工作人员在扬尘污染防治工作中滥用职权、徇私舞弊、玩忽职守的，依法给予处分。
履职行为处分核对
-/
def check_a2f3a4273e43_30 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "负有扬尘污染防治监督管理职责的部门及其工作人员在扬尘污染防治工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_a2f3a4273e43_30 (e : Evidence) :
    review check_a2f3a4273e43_30 e = .matched ↔ supported check_a2f3a4273e43_30 e :=
  matched_iff check_a2f3a4273e43_30 e
example : tests check_a2f3a4273e43_30 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
