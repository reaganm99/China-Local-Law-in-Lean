import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《海口市万绿园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd81d4122142
原文节选
第十一条（节选）　万绿园管理机构、有关部门及其工作人员违反本规定，有下列情形之一的，由其上级机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未依照规定建立健全保护管理制度的；（二）未保持万绿园的环境卫生整洁、树木花草繁茂及各项设施完好的；（三）发现违反本规定的行为或者接到市民举报，未依法查处的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_3e6b904af512_11 : Rule := ⟨"万绿园管理机构、有关部门及其工作人员违反本规定，", "由其上级机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "其上级机关或者监察机关", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "未依照规定建立健全保护管理制度的", ["未保持万绿园的环境卫生整洁、树木花草繁茂及各项设施完好的", "发现违反本规定的行为或者接到市民举报，未依法查处的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_3e6b904af512_11 (e : Evidence) :
    review check_3e6b904af512_11 e = .matched ↔ supported check_3e6b904af512_11 e :=
  matched_iff check_3e6b904af512_11 e
example : tests check_3e6b904af512_11 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第二十三条（节选）　负有传统村落保护和发展工作职责的国家机关及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制传统村落保护发展规划的；（二）不依法履行监督管理职责的；（三）发现违法行为不依法查处的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_4ad65a9a9418_23 : Rule := ⟨"负有传统村落保护和发展工作职责的国家机关及其工作人员，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定编制传统村落保护发展规划的", ["不依法履行监督管理职责的", "发现违法行为不依法查处的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_4ad65a9a9418_23 (e : Evidence) :
    review check_4ad65a9a9418_23 e = .matched ↔ supported check_4ad65a9a9418_23 e :=
  matched_iff check_4ad65a9a9418_23 e
example : tests check_4ad65a9a9418_23 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第四十九条（节选）　依法负有保护海口历史文化名城职责的国家机关及其工作人员，违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法组织编制、修改保护规划和历史文化街区专项保护规划的；（二）未按照规定建立、调整历史建筑保护名录的；（三）违法调整历史文化街区保护范围的；（四）其他不依法履行监督管理职责的行为。
列举行为处分核对
-/
def check_606fdc3be4c2_49 : Rule := ⟨"依法负有保护海口历史文化名城职责的国家机关及其工作人员，违反本条例规定，", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法组织编制、修改保护规划和历史文化街区专项保护规划的", ["未按照规定建立、调整历史建筑保护名录的", "违法调整历史文化街区保护范围的", "其他不依法履行监督管理职责的行为"]⟩
theorem rule_606fdc3be4c2_49 (e : Evidence) :
    review check_606fdc3be4c2_49 e = .matched ↔ supported check_606fdc3be4c2_49 e :=
  matched_iff check_606fdc3be4c2_49 e
example : tests check_606fdc3be4c2_49 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第三十五条（节选）　有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对符合备案条件的申请不按规定予以备案的；（二）未在网上公示房地产中介服务机构和人员信用档案的；（三）未依法履行检查、投诉举报处理等职责的；（四）对违法行为未依法予以查处的；（五）妨碍房地产中介服务机构和人员正常经营活动，索取、收受财物或者谋取其他利益的；（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_30a32e3b248e_35 : Rule := ⟨"有关部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对符合备案条件的申请不按规定予以备案的", ["未在网上公示房地产中介服务机构和人员信用档案的", "未依法履行检查、投诉举报处理等职责的", "对违法行为未依法予以查处的", "妨碍房地产中介服务机构和人员正常经营活动，索取、收受财物或者谋取其他利益的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_30a32e3b248e_35 (e : Evidence) :
    review check_30a32e3b248e_35 e = .matched ↔ supported check_30a32e3b248e_35 e :=
  matched_iff check_30a32e3b248e_35 e
example : tests check_30a32e3b248e_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第三十二条（节选）　燃气行政主管部门的工作人员，有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对不符合法定安全生产条件的燃气企业发放经营许可证的；（二）发现未依法取得行政许可的企业擅自从事燃气经营业务接到举报后不予取缔或者不依法予以处理的；（三）对已经依法取得燃气经营许可证的企业不履行监督管理职责的；（四）对燃气生产安全事故隐瞒不报、谎报或者拖延不报的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_a85441047056_32 : Rule := ⟨"燃气行政主管部门的工作人员，", "依法给予行政处分", none, none, .administrative,
    "对不符合法定安全生产条件的燃气企业发放经营许可证的", ["发现未依法取得行政许可的企业擅自从事燃气经营业务接到举报后不予取缔或者不依法予以处理的", "对已经依法取得燃气经营许可证的企业不履行监督管理职责的", "对燃气生产安全事故隐瞒不报、谎报或者拖延不报的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_a85441047056_32 (e : Evidence) :
    review check_a85441047056_32 e = .matched ↔ supported check_a85441047056_32 e :=
  matched_iff check_a85441047056_32 e
example : tests check_a85441047056_32 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第三十一条（节选）　市、区生态环境保护、水行政主管部门和其他相关部门及其工作人员，违反本规定的规定，有下列行为之一，由相关主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可、行政处罚或者采取行政强制措施的；（二）未依法划定或者调整龙塘饮用水水源保护区、准保护区的；（三）未依法开展龙塘饮用水水源巡查、水质监测和综合评估的；（四）未依法处置龙塘饮用水水源污染事故，造成严重后果的；（五）发现违法行为或者接到对违法行为的举报后不依法查处的；（六）其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_c3860c10e9f3_31 : Rule := ⟨"市、区生态环境保护、水行政主管部门和其他相关部门及其工作人员，违反本规定的规定，", "由相关主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "相关主管部门、监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违法实施行政许可、行政处罚或者采取行政强制措施的", ["未依法划定或者调整龙塘饮用水水源保护区、准保护区的", "未依法开展龙塘饮用水水源巡查、水质监测和综合评估的", "未依法处置龙塘饮用水水源污染事故，造成严重后果的", "发现违法行为或者接到对违法行为的举报后不依法查处的", "其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_c3860c10e9f3_31 (e : Evidence) :
    review check_c3860c10e9f3_31 e = .matched ↔ supported check_c3860c10e9f3_31 e :=
  matched_iff check_c3860c10e9f3_31 e
example : tests check_c3860c10e9f3_31 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
