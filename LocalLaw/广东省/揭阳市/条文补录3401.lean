import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第二十一条（节选）　国家工作人员在义务植树工作中玩忽职守、弄虚作假、挪用义务植树绿化资金的，由所在单位或者有关部门给予处分；
履职行为处分核对
-/
def check_1c6400d2e016_21 : Rule := ⟨"", "由所在单位或者有关部门给予处分", some "所在单位或者有关部门", none, .discipline,
    "国家工作人员在义务植树工作中玩忽职守、弄虚作假、挪用义务植树绿化资金的", []⟩
theorem rule_1c6400d2e016_21 (e : Evidence) :
    review check_1c6400d2e016_21 e = .matched ↔ supported check_1c6400d2e016_21 e :=
  matched_iff check_1c6400d2e016_21 e
example : tests check_1c6400d2e016_21 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《揭阳市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9522c59c2e9c
原文节选
第二十四条（节选）　县级以上人民政府文化和旅游主管部门、其他有关部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分;构成犯罪的，依法追究刑事责任：（一）未依法履行保护传承管理职责的;（二）截留、挪用、挤占保护传承经费的；（三）在评审认定过程中存在徇私舞弊、弄虚作假的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_2b20791d0025_24 : Rule := ⟨"县级以上人民政府文化和旅游主管部门、其他有关部门及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法履行保护传承管理职责的", ["截留、挪用、挤占保护传承经费的", "在评审认定过程中存在徇私舞弊、弄虚作假的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_2b20791d0025_24 (e : Evidence) :
    review check_2b20791d0025_24 e = .matched ↔ supported check_2b20791d0025_24 e :=
  matched_iff check_2b20791d0025_24 e
example : tests check_2b20791d0025_24 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第四十五条（节选）　重点流域内各级人民政府及相关主管部门在履行职责过程中有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法将重点流域水环境保护工作纳入国民经济和社会发展规划的；（二）未依法制定重点流域水环境保护目标和年度实施计划的；（三）未依法开展城镇污水集中处理设施及配套管网的规划和建设的；（四）未依法制定突发水污染事故处置应急预案的；（五）未依法公开重点流域水环境相关信息的；（六）未及时受理和处理投诉举报的；（七）未依法开展重点流域日常监管巡查的；（八）在重点流域水环境保护工作中的其他违法行为。
列举行为处分核对
-/
def check_ff3fc6fe5f77_45 : Rule := ⟨"重点流域内各级人民政府及相关主管部门在履行职责过程中", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法将重点流域水环境保护工作纳入国民经济和社会发展规划的", ["未依法制定重点流域水环境保护目标和年度实施计划的", "未依法开展城镇污水集中处理设施及配套管网的规划和建设的", "未依法制定突发水污染事故处置应急预案的", "未依法公开重点流域水环境相关信息的", "未及时受理和处理投诉举报的", "未依法开展重点流域日常监管巡查的", "在重点流域水环境保护工作中的其他违法行为"]⟩
theorem rule_ff3fc6fe5f77_45 (e : Evidence) :
    review check_ff3fc6fe5f77_45 e = .matched ↔ supported check_ff3fc6fe5f77_45 e :=
  matched_iff check_ff3fc6fe5f77_45 e
example : tests check_ff3fc6fe5f77_45 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
