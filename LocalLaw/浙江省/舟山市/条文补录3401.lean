import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第四十八条（节选）　犬只管理相关部门及其工作人员未按照本条例规定履行职责或者滥用职权、徇私舞弊、玩忽职守的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_771c48d5516c_48 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "犬只管理相关部门及其工作人员未按照本条例规定履行职责或者滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_771c48d5516c_48 (e : Evidence) :
    review check_771c48d5516c_48 e = .matched ↔ supported check_771c48d5516c_48 e :=
  matched_iff check_771c48d5516c_48 e
example : tests check_771c48d5516c_48 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第四十一条（节选）　风景区管理机构和其他按照本条例规定负有风景区相关监督管理职责的行政机关及其工作人员滥用职权、玩忽职守、徇私舞弊的,由有权机关依法给予处分。
履职行为处分核对
-/
def check_c9b5e131215f_41 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "风景区管理机构和其他按照本条例规定负有风景区相关监督管理职责的行政机关及其工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_c9b5e131215f_41 (e : Evidence) :
    review check_c9b5e131215f_41 e = .matched ↔ supported check_c9b5e131215f_41 e :=
  matched_iff check_c9b5e131215f_41 e
example : tests check_c9b5e131215f_41 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第三十七条（节选）　按照本条例负有船舶污染物相关监督管理职责的部门及其工作人员玩忽职守、滥用职权、徇私舞弊的，由有权机关给予处分。
履职行为处分核对
-/
def check_490b523c692c_37 : Rule := ⟨"", "由有权机关给予处分", some "有权机关", none, .discipline,
    "按照本条例负有船舶污染物相关监督管理职责的部门及其工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_490b523c692c_37 (e : Evidence) :
    review check_490b523c692c_37 e = .matched ↔ supported check_490b523c692c_37 e :=
  matched_iff check_490b523c692c_37 e
example : tests check_490b523c692c_37 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第四十三条（节选）　有关国家机关及其工作人员违反本条例规定,在网格化服务管理工作中滥用职权、玩忽职守、徇私舞弊的,对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_17ccaf099dbb_43 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关国家机关及其工作人员违反本条例规定,在网格化服务管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_17ccaf099dbb_43 (e : Evidence) :
    review check_17ccaf099dbb_43 e = .matched ↔ supported check_17ccaf099dbb_43 e :=
  matched_iff check_17ccaf099dbb_43 e
example : tests check_17ccaf099dbb_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
