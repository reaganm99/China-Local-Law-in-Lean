import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第五十七条（节选）　违反本条例规定，特种设备安全监督管理部门、有关部门、单位及其工作人员玩忽职守、滥用职权、徇私舞弊的，依法给予处分;
履职行为处分核对
-/
def check_67190466cbb5_57 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，特种设备安全监督管理部门、有关部门、单位及其工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_67190466cbb5_57 (e : Evidence) :
    review check_67190466cbb5_57 e = .matched ↔ supported check_67190466cbb5_57 e :=
  matched_iff check_67190466cbb5_57 e
example : tests check_67190466cbb5_57 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
