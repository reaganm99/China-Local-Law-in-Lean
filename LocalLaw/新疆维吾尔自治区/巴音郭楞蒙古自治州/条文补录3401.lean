import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246
原文节选
第十六条（节选）　林业行政主管部门、保护区管理机构以及相关部门的工作人员滥用职权、玩忽职守、徇私舞弊的，给予行政处分；
履职行为行政处分核对
-/
def check_587681fe5ce2_16 : Rule := ⟨"", "给予行政处分", none, none, .administrative,
    "林业行政主管部门、保护区管理机构以及相关部门的工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_587681fe5ce2_16 (e : Evidence) :
    review check_587681fe5ce2_16 e = .matched ↔ supported check_587681fe5ce2_16 e :=
  matched_iff check_587681fe5ce2_16 e
example : tests check_587681fe5ce2_16 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
