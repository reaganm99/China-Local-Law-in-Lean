import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第三十四条（节选）　市和区（市）县渔业行政主管部门及其所属的渔政监督管理机构、渔政检查人员玩忽职守、滥用职权、徇私舞弊的，依法给予行政处分。
履职行为行政处分核对
-/
def check_10943c2a2fd2_34 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "市和区（市）县渔业行政主管部门及其所属的渔政监督管理机构、渔政检查人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_10943c2a2fd2_34 (e : Evidence) :
    review check_10943c2a2fd2_34 e = .matched ↔ supported check_10943c2a2fd2_34 e :=
  matched_iff check_10943c2a2fd2_34 e
example : tests check_10943c2a2fd2_34 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《成都市《中华人民共和国献血法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288700963e7e
原文节选
第二十二条（节选）　卫生行政管理部门及其工作人员在献血、用血的监督管理工作中，滥用职权、徇私舞弊、玩忽职守的，依法给予行政处分;
履职行为行政处分核对
-/
def check_a6da7749e7e3_22 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "卫生行政管理部门及其工作人员在献血、用血的监督管理工作中，滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_a6da7749e7e3_22 (e : Evidence) :
    review check_a6da7749e7e3_22 e = .matched ↔ supported check_a6da7749e7e3_22 e :=
  matched_iff check_a6da7749e7e3_22 e
example : tests check_a6da7749e7e3_22 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第四十九条（节选）　有关部门及其工作人员违反本条例规定，拒不履行法定职责或者在履行职责过程中玩忽职守、滥用职权、徇私舞弊的，由所在单位或者上级主管机关对负有责任的主管人员和其他直接责任人员依法给予行政处分。
履职行为行政处分核对
-/
def check_25e98c4a04dc_49 : Rule := ⟨"", "由所在单位或者上级主管机关对负有责任的主管人员和其他直接责任人员依法给予行政处分", some "所在单位或者上级主管机关", some "负有责任的主管人员和其他直接责任人员", .administrative,
    "有关部门及其工作人员违反本条例规定，拒不履行法定职责或者在履行职责过程中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_25e98c4a04dc_49 (e : Evidence) :
    review check_25e98c4a04dc_49 e = .matched ↔ supported check_25e98c4a04dc_49 e :=
  matched_iff check_25e98c4a04dc_49 e
example : tests check_25e98c4a04dc_49 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第三十五条（节选）　行政机关及其工作人员滥用职权、玩忽职守、徇私舞弊的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_09c8087cfe6e_35 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "行政机关及其工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_09c8087cfe6e_35 (e : Evidence) :
    review check_09c8087cfe6e_35 e = .matched ↔ supported check_09c8087cfe6e_35 e :=
  matched_iff check_09c8087cfe6e_35 e
example : tests check_09c8087cfe6e_35 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第四十八条（节选）　住建、城市管理综合执法等施工现场监督管理部门的工作人员滥用职权、玩忽职守或者拒不履行法定职责的，由所在单位或者有关主管部门给予行政处分。
履职行为行政处分核对
-/
def check_d299359a93b4_48 : Rule := ⟨"", "由所在单位或者有关主管部门给予行政处分", some "所在单位或者有关主管部门", none, .administrative,
    "住建、城市管理综合执法等施工现场监督管理部门的工作人员滥用职权、玩忽职守或者拒不履行法定职责的", []⟩
theorem rule_d299359a93b4_48 (e : Evidence) :
    review check_d299359a93b4_48 e = .matched ↔ supported check_d299359a93b4_48 e :=
  matched_iff check_d299359a93b4_48 e
example : tests check_d299359a93b4_48 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第三十六条（节选）　行政机关工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予行政处分。
履职行为行政处分核对
-/
def check_a0564e1806c3_36 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "行政机关工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_a0564e1806c3_36 (e : Evidence) :
    review check_a0564e1806c3_36 e = .matched ↔ supported check_a0564e1806c3_36 e :=
  matched_iff check_a0564e1806c3_36 e
example : tests check_a0564e1806c3_36 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
