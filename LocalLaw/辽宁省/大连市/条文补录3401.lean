import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第四十七条（节选）　市及区市县人民政府城市管理主管部门和有关部门、具有行政管理职能的市政府派出机构及其工作人员，在城市市容管理工作中玩忽职守、滥用职权、徇私舞弊的，由任免机关或者监察机关依法给予行政处分。
履职行为行政处分核对
-/
def check_9298c057eda6_47 : Rule := ⟨"", "由任免机关或者监察机关依法给予行政处分", some "任免机关或者监察机关", none, .administrative,
    "市及区市县人民政府城市管理主管部门和有关部门、具有行政管理职能的市政府派出机构及其工作人员，在城市市容管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_9298c057eda6_47 (e : Evidence) :
    review check_9298c057eda6_47 e = .matched ↔ supported check_9298c057eda6_47 e :=
  matched_iff check_9298c057eda6_47 e
example : tests check_9298c057eda6_47 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第三十三条（节选）　司法行政部门工作人员在法律援助的监督管理工作中，有滥用职权、玩忽职守行为的，依法给予处分。
履职行为处分核对
-/
def check_ba7f9f4980ba_33 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "司法行政部门工作人员在法律援助的监督管理工作中，有滥用职权、玩忽职守行为的", []⟩
theorem rule_ba7f9f4980ba_33 (e : Evidence) :
    review check_ba7f9f4980ba_33 e = .matched ↔ supported check_ba7f9f4980ba_33 e :=
  matched_iff check_ba7f9f4980ba_33 e
example : tests check_ba7f9f4980ba_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第四十条（节选）　市和区（市）县人民政府及其海洋行政主管部门或者其所属的中国海监机构违反本条例规定颁发海域使用权证书，或者颁发海域使用权证书后不进行监督管理，或者发现违法行为不予查处的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分；
履职行为行政处分核对
-/
def check_b0d9c219fc9c_40 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "市和区（市）县人民政府及其海洋行政主管部门或者其所属的中国海监机构违反本条例规定颁发海域使用权证书，或者颁发海域使用权证书后不进行监督管理，或者发现违法行为不予查处的", []⟩
theorem rule_b0d9c219fc9c_40 (e : Evidence) :
    review check_b0d9c219fc9c_40 e = .matched ↔ supported check_b0d9c219fc9c_40 e :=
  matched_iff check_b0d9c219fc9c_40 e
example : tests check_b0d9c219fc9c_40 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第四十四条（节选）　应急管理部门、住房和城乡建设主管部门、消防救援机构的工作人员在消防工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_f8dcfaf8042b_44 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "应急管理部门、住房和城乡建设主管部门、消防救援机构的工作人员在消防工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_f8dcfaf8042b_44 (e : Evidence) :
    review check_f8dcfaf8042b_44 e = .matched ↔ supported check_f8dcfaf8042b_44 e :=
  matched_iff check_f8dcfaf8042b_44 e
example : tests check_f8dcfaf8042b_44 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文节选
第二十八条（节选）　市及区（市）县人民政府、有关部门及其工作人员发现破坏湿地的违法行为或者接到对违法行为的举报，不予查处或者不依法查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，依法给予处分。
履职行为处分核对
-/
def check_417873be954a_28 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市及区（市）县人民政府、有关部门及其工作人员发现破坏湿地的违法行为或者接到对违法行为的举报，不予查处或者不依法查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的", []⟩
theorem rule_417873be954a_28 (e : Evidence) :
    review check_417873be954a_28 e = .matched ↔ supported check_417873be954a_28 e :=
  matched_iff check_417873be954a_28 e
example : tests check_417873be954a_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第七十三条（节选）　违反本条例规定，物业主管部门、街道办事处或者乡镇人民政府以及其他有关行政主管部门及其工作人员有玩忽职守、徇私舞弊、滥用职权的行为的，由其主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分。
履职行为行政处分核对
-/
def check_588eaf6617b7_73 : Rule := ⟨"", "由其主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "其主管机关或者监察机关", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "违反本条例规定，物业主管部门、街道办事处或者乡镇人民政府以及其他有关行政主管部门及其工作人员有玩忽职守、徇私舞弊、滥用职权的行为的", []⟩
theorem rule_588eaf6617b7_73 (e : Evidence) :
    review check_588eaf6617b7_73 e = .matched ↔ supported check_588eaf6617b7_73 e :=
  matched_iff check_588eaf6617b7_73 e
example : tests check_588eaf6617b7_73 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第六十三条（节选）　市及区（市）县人民政府生活垃圾分类管理主管部门及其他部门工作人员滥用职权、徇私舞弊、玩忽职守的，依法对直接负责的主管人员和其他直接责任人员给予处分。
履职行为处分核对
-/
def check_4f9a76a581cd_63 : Rule := ⟨"", "依法对直接负责的主管人员和其他直接责任人员给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市及区（市）县人民政府生活垃圾分类管理主管部门及其他部门工作人员滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_4f9a76a581cd_63 (e : Evidence) :
    review check_4f9a76a581cd_63 e = .matched ↔ supported check_4f9a76a581cd_63 e :=
  matched_iff check_4f9a76a581cd_63 e
example : tests check_4f9a76a581cd_63 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第二十六条（节选）　种子执法人员滥用职权、玩忽职守、徇私舞弊的，由所在单位或上级主管机关给予行政处分；
履职行为行政处分核对
-/
def check_11720c215635_26 : Rule := ⟨"", "由所在单位或上级主管机关给予行政处分", some "所在单位或上级主管机关", none, .administrative,
    "种子执法人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_11720c215635_26 (e : Evidence) :
    review check_11720c215635_26 e = .matched ↔ supported check_11720c215635_26 e :=
  matched_iff check_11720c215635_26 e
example : tests check_11720c215635_26 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第三十六条（节选）　港口主管部门不依法履行职责，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违法批准建设港口设施使用港口岸线、违法批准建设港口危险货物作业场所或者实施卫生除害处理的专用场所的；（二）对不符合法定条件的申请人给予港口经营许可的；（三）对违反港口规划使用港口岸线、建设港口设施的行为，未经依法许可从事港口经营的行为，不遵守安全生产管理规定的行为，危及港口作业安全的行为，以及其他违反本条例规定的行为，不依法予以查处的；（四）其他徇私舞弊、玩忽职守、滥用职权的行为。
列举行为行政处分核对
-/
def check_073d63c669fb_36 : Rule := ⟨"港口主管部门不依法履行职责，", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "违法批准建设港口设施使用港口岸线、违法批准建设港口危险货物作业场所或者实施卫生除害处理的专用场所的", ["对不符合法定条件的申请人给予港口经营许可的", "对违反港口规划使用港口岸线、建设港口设施的行为，未经依法许可从事港口经营的行为，不遵守安全生产管理规定的行为，危及港口作业安全的行为，以及其他违反本条例规定的行为，不依法予以查处的", "其他徇私舞弊、玩忽职守、滥用职权的行为"]⟩
theorem rule_073d63c669fb_36 (e : Evidence) :
    review check_073d63c669fb_36 e = .matched ↔ supported check_073d63c669fb_36 e :=
  matched_iff check_073d63c669fb_36 e
example : tests check_073d63c669fb_36 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
