import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第十九条（节选）　水行政主管部门或者其他有关部门及其工作人员在黄河水资源节约集约利用工作中滥用职权、徇私舞弊、玩忽职守的，依法给予处分;
履职行为处分核对
-/
def check_dcde4a77fc55_19 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "水行政主管部门或者其他有关部门及其工作人员在黄河水资源节约集约利用工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_dcde4a77fc55_19 (e : Evidence) :
    review check_dcde4a77fc55_19 e = .matched ↔ supported check_dcde4a77fc55_19 e :=
  matched_iff check_dcde4a77fc55_19 e
example : tests check_dcde4a77fc55_19 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
