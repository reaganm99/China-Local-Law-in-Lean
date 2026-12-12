import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第三十七条（节选）　市、县（区）人民政府及其有关部门的工作人员在全民健身工作中玩忽职守、滥用职权、徇私舞弊的，对负有责任的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_786d8fad970a_37 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "市、县（区）人民政府及其有关部门的工作人员在全民健身工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_786d8fad970a_37 (e : Evidence) :
    review check_786d8fad970a_37 e = .matched ↔ supported check_786d8fad970a_37 e :=
  matched_iff check_786d8fad970a_37 e
example : tests check_786d8fad970a_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第四十八条（节选）　公园主管部门、其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，对负有责任的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_d3134a3c0314_48 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "公园主管部门、其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_d3134a3c0314_48 (e : Evidence) :
    review check_d3134a3c0314_48 e = .matched ↔ supported check_d3134a3c0314_48 e :=
  matched_iff check_d3134a3c0314_48 e
example : tests check_d3134a3c0314_48 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第四十七条（节选）　生态环境部门和其他负有大气环境保护监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分。
履职行为处分核对
-/
def check_0246cfbb068a_47 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "生态环境部门和其他负有大气环境保护监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_0246cfbb068a_47 (e : Evidence) :
    review check_0246cfbb068a_47 e = .matched ↔ supported check_0246cfbb068a_47 e :=
  matched_iff check_0246cfbb068a_47 e
example : tests check_0246cfbb068a_47 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第四十一条（节选）　文物行政部门和其他行政管理部门及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对负有责任的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_02008b6a3c1d_41 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "文物行政部门和其他行政管理部门及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_02008b6a3c1d_41 (e : Evidence) :
    review check_02008b6a3c1d_41 e = .matched ↔ supported check_02008b6a3c1d_41 e :=
  matched_iff check_02008b6a3c1d_41 e
example : tests check_02008b6a3c1d_41 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第五十一条（节选）　市、区人民政府、有关部门及其工作人员违反本条例规定，在海岸带保护与利用管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_12cac828da32_51 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市、区人民政府、有关部门及其工作人员违反本条例规定，在海岸带保护与利用管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_12cac828da32_51 (e : Evidence) :
    review check_12cac828da32_51 e = .matched ↔ supported check_12cac828da32_51 e :=
  matched_iff check_12cac828da32_51 e
example : tests check_12cac828da32_51 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第三十七条（节选）　饮用水水源地保护有关行政主管部门及其工作人员违反本条例，在饮用水水源地保护工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_bf14dc861168_37 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "饮用水水源地保护有关行政主管部门及其工作人员违反本条例，在饮用水水源地保护工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_bf14dc861168_37 (e : Evidence) :
    review check_bf14dc861168_37 e = .matched ↔ supported check_bf14dc861168_37 e :=
  matched_iff check_bf14dc861168_37 e
example : tests check_bf14dc861168_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
