import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第五十五条（节选）　各级人民政府和负有农村公路监管职责的部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）农村公路建设项目应当依法招标而未招标的；（二）在农村公路建设中监管失职造成重大质量问题的；（三）截留、侵占和挪用农村公路建设、养护资金的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_896bd4a8338d_55 : Rule := ⟨"各级人民政府和负有农村公路监管职责的部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "农村公路建设项目应当依法招标而未招标的", ["在农村公路建设中监管失职造成重大质量问题的", "截留、侵占和挪用农村公路建设、养护资金的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_896bd4a8338d_55 (e : Evidence) :
    review check_896bd4a8338d_55 e = .matched ↔ supported check_896bd4a8338d_55 e :=
  matched_iff check_896bd4a8338d_55 e
example : tests check_896bd4a8338d_55 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文节选
第二十五条（节选）　国家机关、企事业单位及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定认定古树名木的；（二）未依法履行古树名木保护与监督管理职责的；（三）违法批准移植古树名木的；（四）其他滥用职权、徇私舞弊、玩忽职守的行为。
列举行为处分核对
-/
def check_2063620f0223_25 : Rule := ⟨"国家机关、企事业单位及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定认定古树名木的", ["未依法履行古树名木保护与监督管理职责的", "违法批准移植古树名木的", "其他滥用职权、徇私舞弊、玩忽职守的行为"]⟩
theorem rule_2063620f0223_25 (e : Evidence) :
    review check_2063620f0223_25 e = .matched ↔ supported check_2063620f0223_25 e :=
  matched_iff check_2063620f0223_25 e
example : tests check_2063620f0223_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第四十六条（节选）　国家机关及其工作人员有下列行为之一的，对有关责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）违法审批山体保护范围内建设项目的；（二）违反本条例规定未履行山体修复治理职责的；（三）未履行监督检查职责或者发现违法行为未予查处的；（四）接到举报后在法定期限内未调查处理或者应当依法立案查处，无正当理由未立案查处的；（五）为违法人员通风报信的；（六）滥用职权、玩忽职守、徇私舞弊导致山体遭到破坏的；（七）法律法规规定的其他违法行为。
列举行为处分核对
-/
def check_0970d1bafc92_46 : Rule := ⟨"国家机关及其工作人员", "对有关责任人员给予处分", none, some "有关责任人员", .discipline,
    "违法审批山体保护范围内建设项目的", ["违反本条例规定未履行山体修复治理职责的", "未履行监督检查职责或者发现违法行为未予查处的", "接到举报后在法定期限内未调查处理或者应当依法立案查处，无正当理由未立案查处的", "为违法人员通风报信的", "滥用职权、玩忽职守、徇私舞弊导致山体遭到破坏的", "法律法规规定的其他违法行为"]⟩
theorem rule_0970d1bafc92_46 (e : Evidence) :
    review check_0970d1bafc92_46 e = .matched ↔ supported check_0970d1bafc92_46 e :=
  matched_iff check_0970d1bafc92_46 e
example : tests check_0970d1bafc92_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第二十四条（节选）　环城绿道管理相关部门及其工作人员违反本条例规定，有下列行为之一的，由所在单位或者上级主管部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依照法定程序和权限编制、调整环城绿道规划的；（二）未依法履行监管职责的；（三）其他滥用职权、徇私舞弊、玩忽职守的行为。
列举行为处分核对
-/
def check_dfeeb3f234f6_24 : Rule := ⟨"环城绿道管理相关部门及其工作人员违反本条例规定，", "由所在单位或者上级主管部门依法给予处分", some "所在单位或者上级主管部门", none, .discipline,
    "未依照法定程序和权限编制、调整环城绿道规划的", ["未依法履行监管职责的", "其他滥用职权、徇私舞弊、玩忽职守的行为"]⟩
theorem rule_dfeeb3f234f6_24 (e : Evidence) :
    review check_dfeeb3f234f6_24 e = .matched ↔ supported check_dfeeb3f234f6_24 e :=
  matched_iff check_dfeeb3f234f6_24 e
example : tests check_dfeeb3f234f6_24 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第四十四条（节选）　国家机关、企业事业单位及其工作人员，在饮用水水源保护管理工作中违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法划定或者及时调整饮用水水源保护区的;（二）未按照规定开展饮用水水源巡查、水质监测和评估的;（三）未按照规定处置饮用水水源污染事故，造成严重后果的;（四）对盗采、过量开采水资源行为未依法采取有效措施制止，造成严重后果的；（五）未依法对供水水质进行监测的；（六）未履行监督检查职责或者发现违法行为未予查处的；（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_c4070f56d359_44 : Rule := ⟨"国家机关、企业事业单位及其工作人员，在饮用水水源保护管理工作中违反本条例规定，", "对直接负责的主管人员和其他直接责任人依法给予处分", none, some "直接负责的主管人员和其他直接责任人", .discipline,
    "未依法划定或者及时调整饮用水水源保护区的", ["未按照规定开展饮用水水源巡查、水质监测和评估的", "未按照规定处置饮用水水源污染事故，造成严重后果的", "对盗采、过量开采水资源行为未依法采取有效措施制止，造成严重后果的", "未依法对供水水质进行监测的", "未履行监督检查职责或者发现违法行为未予查处的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_c4070f56d359_44 (e : Evidence) :
    review check_c4070f56d359_44 e = .matched ↔ supported check_c4070f56d359_44 e :=
  matched_iff check_c4070f56d359_44 e
example : tests check_c4070f56d359_44 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
