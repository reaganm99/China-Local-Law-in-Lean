import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第四十五条（节选）　文化主管部门和其他有关部门及其工作人员在淮剧保护工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行保护管理职责的；（二）违反法定条件和程序认定相关淮剧项目及其保护单位、代表性传承人的；（三）贪污、挪用保护经费的；（四）有其他滥用职权、玩忽职守、徇私舞弊、弄虚作假行为的。
列举行为处分核对
-/
def check_d3e36e1a80fc_45 : Rule := ⟨"文化主管部门和其他有关部门及其工作人员在淮剧保护工作中", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行保护管理职责的", ["违反法定条件和程序认定相关淮剧项目及其保护单位、代表性传承人的", "贪污、挪用保护经费的", "有其他滥用职权、玩忽职守、徇私舞弊、弄虚作假行为的"]⟩
theorem rule_d3e36e1a80fc_45 (e : Evidence) :
    review check_d3e36e1a80fc_45 e = .matched ↔ supported check_d3e36e1a80fc_45 e :=
  matched_iff check_d3e36e1a80fc_45 e
example : tests check_d3e36e1a80fc_45 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
