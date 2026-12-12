import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第三十条（节选）　国家工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，依法给予行政处分。
履职行为行政处分核对
-/
def check_d878293bde03_30 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "国家工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_d878293bde03_30 (e : Evidence) :
    review check_d878293bde03_30 e = .matched ↔ supported check_d878293bde03_30 e :=
  matched_iff check_d878293bde03_30 e
example : tests check_d878293bde03_30 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
