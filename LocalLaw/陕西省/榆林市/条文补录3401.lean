import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第三十一条（节选）　市、县（市、区）人民政府、生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门及其工作人员玩忽职守、滥用职权、徇私舞弊、弄虚作假的，依法给予处分；
履职行为处分核对
-/
def check_c17c298c4dee_31 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市、县（市、区）人民政府、生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门及其工作人员玩忽职守、滥用职权、徇私舞弊、弄虚作假的", []⟩
theorem rule_c17c298c4dee_31 (e : Evidence) :
    review check_c17c298c4dee_31 e = .matched ↔ supported check_c17c298c4dee_31 e :=
  matched_iff check_c17c298c4dee_31 e
example : tests check_c17c298c4dee_31 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
