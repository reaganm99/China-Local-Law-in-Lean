import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第二十八条（节选）　违反本条例规定，市、旗（市、区）人民政府文化主管部门或者其他部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）截留、挪用、挤占非物质文化遗产代表性传承人保护管理经费；（二）违反规定认定非物质文化遗产代表性传承人；（三）侵犯非物质文化遗产代表性传承人风俗习惯或者合法权益，造成严重后果；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_091e3df74af0_28 : Rule := ⟨"违反本条例规定，市、旗（市、区）人民政府文化主管部门或者其他部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "截留、挪用、挤占非物质文化遗产代表性传承人保护管理经费", ["违反规定认定非物质文化遗产代表性传承人", "侵犯非物质文化遗产代表性传承人风俗习惯或者合法权益，造成严重后果", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_091e3df74af0_28 (e : Evidence) :
    review check_091e3df74af0_28 e = .matched ↔ supported check_091e3df74af0_28 e :=
  matched_iff check_091e3df74af0_28 e
example : tests check_091e3df74af0_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
