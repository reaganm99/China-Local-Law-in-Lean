import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第三十八条（节选）　市、进贤县人民政府和水行政主管部门以及其他有关部门的工作人员违反本条例规定，有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反军山湖保护利用规划批准建设项目的；（二）批准围湖造田、造地、建鱼塘的；（三）对违反本条例规定的行为不及时处理造成严重后果的；（四）其他滥用职权、徇私舞弊、玩忽职守的。
列举行为处分核对
-/
def check_ec0337586ab5_38 : Rule := ⟨"市、进贤县人民政府和水行政主管部门以及其他有关部门的工作人员违反本条例规定，", "依法给予处分", none, none, .discipline,
    "违反军山湖保护利用规划批准建设项目的", ["批准围湖造田、造地、建鱼塘的", "对违反本条例规定的行为不及时处理造成严重后果的", "其他滥用职权、徇私舞弊、玩忽职守的"]⟩
theorem rule_ec0337586ab5_38 (e : Evidence) :
    review check_ec0337586ab5_38 e = .matched ↔ supported check_ec0337586ab5_38 e :=
  matched_iff check_ec0337586ab5_38 e
example : tests check_ec0337586ab5_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第六十七条（节选）　城市管理有关部门及其工作人员在城市管理工作中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行或者怠于履行监督管理职责的；（二）不按照规定实施行政许可、监督检查、行政处罚、行政强制的；（三）发现违法行为或者接到投诉、举报后不及时查处的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_9618c25b6bd6_67 : Rule := ⟨"城市管理有关部门及其工作人员在城市管理工作中，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行或者怠于履行监督管理职责的", ["不按照规定实施行政许可、监督检查、行政处罚、行政强制的", "发现违法行为或者接到投诉、举报后不及时查处的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_9618c25b6bd6_67 (e : Evidence) :
    review check_9618c25b6bd6_67 e = .matched ↔ supported check_9618c25b6bd6_67 e :=
  matched_iff check_9618c25b6bd6_67 e
example : tests check_9618c25b6bd6_67 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第四十六条（节选）　民政和其他有关部门及其工作人员在居家养老服务管理工作中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任:（一）对接到的举报、投诉，不按照规定处理；（二）未依法履行监督管理职责；（三）其他滥用职权、玩忽职守、徇私舞弊行为。
列举行为处分核对
-/
def check_4883b5fc2504_46 : Rule := ⟨"民政和其他有关部门及其工作人员在居家养老服务管理工作中，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对接到的举报、投诉，不按照规定处理", ["未依法履行监督管理职责", "其他滥用职权、玩忽职守、徇私舞弊行为"]⟩
theorem rule_4883b5fc2504_46 (e : Evidence) :
    review check_4883b5fc2504_46 e = .matched ↔ supported check_4883b5fc2504_46 e :=
  matched_iff check_4883b5fc2504_46 e
example : tests check_4883b5fc2504_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第二十八条（节选）　工业节能主管部门和节能监察机构及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）泄露被监察单位的技术秘密和商业秘密的；（二）向被监察单位推荐、指定产品或者服务的；（三）向被监察单位收取费用的；（四）不依法实施节能监察和行政处罚的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_91690f3dd64b_28 : Rule := ⟨"工业节能主管部门和节能监察机构及其工作人员", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "泄露被监察单位的技术秘密和商业秘密的", ["向被监察单位推荐、指定产品或者服务的", "向被监察单位收取费用的", "不依法实施节能监察和行政处罚的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_91690f3dd64b_28 (e : Evidence) :
    review check_91690f3dd64b_28 e = .matched ↔ supported check_91690f3dd64b_28 e :=
  matched_iff check_91690f3dd64b_28 e
example : tests check_91690f3dd64b_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第四十条（节选）　建设主管部门和有关部门的工作人员有下列情形之一的，由任免机关或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可、备案、收费、行政处罚等行政行为的；（二）违法干预建设工程的发包和承包的；（三）未按照本规定履行监督检查职责的；（四）发现违法行为不及时查处，或者包庇、纵容违法行为的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_dd59a274bea0_40 : Rule := ⟨"建设主管部门和有关部门的工作人员", "由任免机关或者监察机关依法给予处分", some "任免机关或者监察机关", none, .discipline,
    "违法实施行政许可、备案、收费、行政处罚等行政行为的", ["违法干预建设工程的发包和承包的", "未按照本规定履行监督检查职责的", "发现违法行为不及时查处，或者包庇、纵容违法行为的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_dd59a274bea0_40 (e : Evidence) :
    review check_dd59a274bea0_40 e = .matched ↔ supported check_dd59a274bea0_40 e :=
  matched_iff check_dd59a274bea0_40 e
example : tests check_dd59a274bea0_40 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第四十八条（节选）　国家机关及其工作人员在电动自行车监督管理工作中，有下列情形之一的，对负有责任的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）发现违法行为不予查处或者接到投诉举报不予处理的；（二）不依法履行电动自行车生产、销售监督管理职责的；（三）对不符合登记条件的电动自行车予以登记的；（四）对符合登记条件的电动自行车不予登记的；（五）无法定依据或者违反法定程序执法的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_fc47150c1b83_48 : Rule := ⟨"国家机关及其工作人员在电动自行车监督管理工作中，", "对负有责任的主管人员和其他直接责任人员，依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "发现违法行为不予查处或者接到投诉举报不予处理的", ["不依法履行电动自行车生产、销售监督管理职责的", "对不符合登记条件的电动自行车予以登记的", "对符合登记条件的电动自行车不予登记的", "无法定依据或者违反法定程序执法的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_fc47150c1b83_48 (e : Evidence) :
    review check_fc47150c1b83_48 e = .matched ↔ supported check_fc47150c1b83_48 e :=
  matched_iff check_fc47150c1b83_48 e
example : tests check_fc47150c1b83_48 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第三十三条（节选）　科学技术等有关行政部门的工作人员滥用职权、玩忽职守、徇私舞弊的，由所在单位或者主管机关给予处分。
履职行为处分核对
-/
def check_6314b74d9d4b_33 : Rule := ⟨"", "由所在单位或者主管机关给予处分", some "所在单位或者主管机关", none, .discipline,
    "科学技术等有关行政部门的工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_6314b74d9d4b_33 (e : Evidence) :
    review check_6314b74d9d4b_33 e = .matched ↔ supported check_6314b74d9d4b_33 e :=
  matched_iff check_6314b74d9d4b_33 e
example : tests check_6314b74d9d4b_33 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
