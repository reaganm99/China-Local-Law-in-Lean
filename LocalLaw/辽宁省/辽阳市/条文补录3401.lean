import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第三十条（节选）　生态环境等相关部门及其工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门、监察机关对负有直接责任的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可、行政处罚或者采取行政强制措施的；（二）未依法开展水源巡查、水质监测的；（三）未依法处置水源污染事故，造成严重后果的；（四）发现违法行为或者接到对违法行为的举报后不依法查处的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_474d8c5b5e06_30 : Rule := ⟨"生态环境等相关部门及其工作人员违反本条例规定，", "由其所在单位或者上级主管部门、监察机关对负有直接责任的主管人员和其他直接责任人员依法给予行政处分", some "其所在单位或者上级主管部门、监察机关", some "负有直接责任的主管人员和其他直接责任人员", .administrative,
    "违法实施行政许可、行政处罚或者采取行政强制措施的", ["未依法开展水源巡查、水质监测的", "未依法处置水源污染事故，造成严重后果的", "发现违法行为或者接到对违法行为的举报后不依法查处的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_474d8c5b5e06_30 (e : Evidence) :
    review check_474d8c5b5e06_30 e = .matched ↔ supported check_474d8c5b5e06_30 e :=
  matched_iff check_474d8c5b5e06_30 e
example : tests check_474d8c5b5e06_30 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
