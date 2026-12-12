import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《运城市关圣文化建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c
原文节选
第十八条（节选）　有关行政部门、关圣文化建筑群保护管理机构及其工作人员，在关圣文化建筑群保护工作中，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_4be78726363f_18 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关行政部门、关圣文化建筑群保护管理机构及其工作人员，在关圣文化建筑群保护工作中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_4be78726363f_18 (e : Evidence) :
    review check_4be78726363f_18 e = .matched ↔ supported check_4be78726363f_18 e :=
  matched_iff check_4be78726363f_18 e
example : tests check_4be78726363f_18 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第三十五条（节选）　国家机关工作人员在农村环境卫生管理工作中违反本办法规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未依法履行监督管理职责的；（二）未将农村生活垃圾处理设施和农村污水处理等设施建设用地纳入相关规划的；（三）挤占、挪用农村环境卫生管理经费的；（四）其他滥用职权、徇私舞弊、玩忽职守的。
列举行为行政处分核对
-/
def check_d49ce57f65e5_35 : Rule := ⟨"国家机关工作人员在农村环境卫生管理工作中违反本办法规定，", "对直接负责的主管人员和其他直接责任人依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人", .administrative,
    "未依法履行监督管理职责的", ["未将农村生活垃圾处理设施和农村污水处理等设施建设用地纳入相关规划的", "挤占、挪用农村环境卫生管理经费的", "其他滥用职权、徇私舞弊、玩忽职守的"]⟩
theorem rule_d49ce57f65e5_35 (e : Evidence) :
    review check_d49ce57f65e5_35 e = .matched ↔ supported check_d49ce57f65e5_35 e :=
  matched_iff check_d49ce57f65e5_35 e
example : tests check_d49ce57f65e5_35 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
