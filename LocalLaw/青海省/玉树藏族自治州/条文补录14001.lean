import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第四十七条（节选）　违反本条例规定，州、县（市）人民政府及其有关部门的工作人员，不履行法定职责，发现违法行为不予查处或者有滥用职权、玩忽职守、徇私舞弊行为的，依法给予处分；
履职行为处分核对
-/
def check_2523b0ec3d4b_47 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，州、县（市）人民政府及其有关部门的工作人员，不履行法定职责，发现违法行为不予查处或者有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_2523b0ec3d4b_47 (e : Evidence) :
    review check_2523b0ec3d4b_47 e = .matched ↔ supported check_2523b0ec3d4b_47 e :=
  matched_iff check_2523b0ec3d4b_47 e
example : tests check_2523b0ec3d4b_47 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
