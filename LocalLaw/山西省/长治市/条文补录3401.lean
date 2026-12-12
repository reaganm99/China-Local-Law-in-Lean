import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文节选
第二十一条（节选）　市、县人民政府有关部门发现破坏国家湿地公园的违法行为或者接到对违法行为的举报，不予查处或者不依法查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_812771473c87_21 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县人民政府有关部门发现破坏国家湿地公园的违法行为或者接到对违法行为的举报，不予查处或者不依法查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的", []⟩
theorem rule_812771473c87_21 (e : Evidence) :
    review check_812771473c87_21 e = .matched ↔ supported check_812771473c87_21 e :=
  matched_iff check_812771473c87_21 e
example : tests check_812771473c87_21 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第四十五条（节选）　市、县（区）人民政府生态环境主管部门和其他负有大气环境保护监督管理职责部门的工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分;
履职行为处分核对
-/
def check_7d1c0d672e3e_45 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市、县（区）人民政府生态环境主管部门和其他负有大气环境保护监督管理职责部门的工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_7d1c0d672e3e_45 (e : Evidence) :
    review check_7d1c0d672e3e_45 e = .matched ↔ supported check_7d1c0d672e3e_45 e :=
  matched_iff check_7d1c0d672e3e_45 e
example : tests check_7d1c0d672e3e_45 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
