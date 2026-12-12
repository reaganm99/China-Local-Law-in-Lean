import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第四十七条（节选）　国家工作人员在城市公共汽车客运管理中，滥用职权、徇私舞弊、玩忽职守、索贿受贿的，由有权机关给予行政处分。
履职行为行政处分核对
-/
def check_a1349aab887a_47 : Rule := ⟨"", "由有权机关给予行政处分", some "有权机关", none, .administrative,
    "国家工作人员在城市公共汽车客运管理中，滥用职权、徇私舞弊、玩忽职守、索贿受贿的", []⟩
theorem rule_a1349aab887a_47 (e : Evidence) :
    review check_a1349aab887a_47 e = .matched ↔ supported check_a1349aab887a_47 e :=
  matched_iff check_a1349aab887a_47 e
example : tests check_a1349aab887a_47 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
