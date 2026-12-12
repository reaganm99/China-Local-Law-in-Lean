import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第二十三条（节选）　负有养犬管理职责的管理部门直接负责的主管人员和其他直接责任人员滥用职权、玩忽职守、徇私舞弊或者未按照本条例规定履行职责的，对主管人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_0c9fa7fb8606_23 : Rule := ⟨"", "对主管人员和直接责任人员依法给予处分", none, some "主管人员和直接责任人员", .discipline,
    "负有养犬管理职责的管理部门直接负责的主管人员和其他直接责任人员滥用职权、玩忽职守、徇私舞弊或者未按照本条例规定履行职责的", []⟩
theorem rule_0c9fa7fb8606_23 (e : Evidence) :
    review check_0c9fa7fb8606_23 e = .matched ↔ supported check_0c9fa7fb8606_23 e :=
  matched_iff check_0c9fa7fb8606_23 e
example : tests check_0c9fa7fb8606_23 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安庆市长江江豚保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394
原文节选
第十九条（节选）　国家机关及其工作人员在从事长江江豚保护管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_e3b24f71ce2e_19 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关及其工作人员在从事长江江豚保护管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_e3b24f71ce2e_19 (e : Evidence) :
    review check_e3b24f71ce2e_19 e = .matched ↔ supported check_e3b24f71ce2e_19 e :=
  matched_iff check_e3b24f71ce2e_19 e
example : tests check_e3b24f71ce2e_19 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
原文节选
第十九条（节选）　市和县(市)、区人民政府文化主管部门和其他有关部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的,依法追究刑事责任：（一）不履行保护管理职责的；（二）在保护传承项目和传承人评审认定过程中徇私舞弊、弄虚作假的；（三）截留、挪用、挤占保护传承经费的。
列举行为处分核对
-/
def check_73100aae5da5_19 : Rule := ⟨"市和县(市)、区人民政府文化主管部门和其他有关部门及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行保护管理职责的", ["在保护传承项目和传承人评审认定过程中徇私舞弊、弄虚作假的", "截留、挪用、挤占保护传承经费的"]⟩
theorem rule_73100aae5da5_19 (e : Evidence) :
    review check_73100aae5da5_19 e = .matched ↔ supported check_73100aae5da5_19 e :=
  matched_iff check_73100aae5da5_19 e
example : tests check_73100aae5da5_19 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
