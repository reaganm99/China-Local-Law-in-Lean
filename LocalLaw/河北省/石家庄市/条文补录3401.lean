import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第五十条（节选）　各级人民政府、生活垃圾分类主管等有关部门及其工作人员违反本条例规定，未履行生活垃圾分类监督管理职责，或者有其他滥用职权、玩忽职守、徇私舞弊行为的，依法给予处分。
履职行为处分核对
-/
def check_675c1008128c_50 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "各级人民政府、生活垃圾分类主管等有关部门及其工作人员违反本条例规定，未履行生活垃圾分类监督管理职责，或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_675c1008128c_50 (e : Evidence) :
    review check_675c1008128c_50 e = .matched ↔ supported check_675c1008128c_50 e :=
  matched_iff check_675c1008128c_50 e
example : tests check_675c1008128c_50 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第五十条（节选）　市轨道交通管理机构、其他有关部门的工作人员在轨道交通工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_a4c2352d23d0_50 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市轨道交通管理机构、其他有关部门的工作人员在轨道交通工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_a4c2352d23d0_50 (e : Evidence) :
    review check_a4c2352d23d0_50 e = .matched ↔ supported check_a4c2352d23d0_50 e :=
  matched_iff check_a4c2352d23d0_50 e
example : tests check_a4c2352d23d0_50 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
