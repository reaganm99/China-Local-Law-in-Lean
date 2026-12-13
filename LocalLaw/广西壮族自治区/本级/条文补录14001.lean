import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第五十二条（节选）　县级以上人民政府及有关部门的工作人员，在对企业民主管理工作实施监督的过程中滥用职权、玩忽职守、徇私舞弊的,由同级人民政府或者上级主管部门依法给予行政处分；
履职行为行政处分核对
-/
def check_b25e711425e5_52 : Rule := ⟨"", "由同级人民政府或者上级主管部门依法给予行政处分", some "同级人民政府或者上级主管部门", none, .administrative,
    "县级以上人民政府及有关部门的工作人员，在对企业民主管理工作实施监督的过程中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_b25e711425e5_52 (e : Evidence) :
    review check_b25e711425e5_52 e = .matched ↔ supported check_b25e711425e5_52 e :=
  matched_iff check_b25e711425e5_52 e
example : tests check_b25e711425e5_52 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第三十九条（节选）　各级人民政府以及有关主管部门的工作人员在农村供水监督管理工作中滥用职权、玩忽职守或者徇私舞弊的,依法给予处分;
履职行为处分核对
-/
def check_a762b80d8c52_39 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "各级人民政府以及有关主管部门的工作人员在农村供水监督管理工作中滥用职权、玩忽职守或者徇私舞弊的", []⟩
theorem rule_a762b80d8c52_39 (e : Evidence) :
    review check_a762b80d8c52_39 e = .matched ↔ supported check_a762b80d8c52_39 e :=
  matched_iff check_a762b80d8c52_39 e
example : tests check_a762b80d8c52_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
