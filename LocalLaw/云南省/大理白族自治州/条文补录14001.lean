import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第二十六条（节选）　国家机关及其工作人员在名城保护工作中不履行保护管理职责，发现违法行为不予查处或者有其他玩忽职守、滥用职权、徇私舞弊行为的，依法给予处分；
履职行为处分核对
-/
def check_5fc6dee5a2ec_26 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关及其工作人员在名城保护工作中不履行保护管理职责，发现违法行为不予查处或者有其他玩忽职守、滥用职权、徇私舞弊行为的", []⟩
theorem rule_5fc6dee5a2ec_26 (e : Evidence) :
    review check_5fc6dee5a2ec_26 e = .matched ↔ supported check_5fc6dee5a2ec_26 e :=
  matched_iff check_5fc6dee5a2ec_26 e
example : tests check_5fc6dee5a2ec_26 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
