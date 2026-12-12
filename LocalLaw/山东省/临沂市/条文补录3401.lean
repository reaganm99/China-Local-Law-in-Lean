import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第四十二条（节选）　供热主管部门或者其他部门的工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的，依法给予处分；
履职行为处分核对
-/
def check_48a761f06ac4_42 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "供热主管部门或者其他部门的工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_48a761f06ac4_42 (e : Evidence) :
    review check_48a761f06ac4_42 e = .matched ↔ supported check_48a761f06ac4_42 e :=
  matched_iff check_48a761f06ac4_42 e
example : tests check_48a761f06ac4_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第六十一条（节选）　城乡规划、城市管理等有关部门的工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的，依法给予处分;
履职行为处分核对
-/
def check_d85671a16a8c_61 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "城乡规划、城市管理等有关部门的工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_d85671a16a8c_61 (e : Evidence) :
    review check_d85671a16a8c_61 e = .matched ↔ supported check_d85671a16a8c_61 e :=
  matched_iff check_d85671a16a8c_61 e
example : tests check_d85671a16a8c_61 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
