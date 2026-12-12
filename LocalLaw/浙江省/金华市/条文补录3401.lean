import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文节选
第二十九条（节选）　金华双龙风景名胜区管理机构、有关行政管理部门及其工作人员，不履行本条例规定的职责，玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_acbe2022b5f8_29 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "金华双龙风景名胜区管理机构、有关行政管理部门及其工作人员，不履行本条例规定的职责，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_acbe2022b5f8_29 (e : Evidence) :
    review check_acbe2022b5f8_29 e = .matched ↔ supported check_acbe2022b5f8_29 e :=
  matched_iff check_acbe2022b5f8_29 e
example : tests check_acbe2022b5f8_29 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第二十四条（节选）　市、县（市）人民政府及其有关部门在海绵城市规划建设管理过程中，不履行、不正确履行本条例规定的职责，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_bc4afa78558e_24 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县（市）人民政府及其有关部门在海绵城市规划建设管理过程中，不履行、不正确履行本条例规定的职责，或者有其他玩忽职守、滥用职权、徇私舞弊行为的", []⟩
theorem rule_bc4afa78558e_24 (e : Evidence) :
    review check_bc4afa78558e_24 e = .matched ↔ supported check_bc4afa78558e_24 e :=
  matched_iff check_bc4afa78558e_24 e
example : tests check_bc4afa78558e_24 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文节选
第二十九条（节选）　违反本条例规定，负有电梯安全监督管理职责的部门及其工作人员有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分:（一）未依法对电梯安全工作开展监督检查的；（二）发现在用电梯存在事故隐患未依法进行处理的；（三）在接到投诉、举报后未依法及时进行处理的；（四）发现违法行为未依法进行查处的；（五）在应急救援工作中失职的；（六）其他不依法履行本条例规定职责的。
列举行为处分核对
-/
def check_d935fa7b2b65_29 : Rule := ⟨"违反本条例规定，负有电梯安全监督管理职责的部门及其工作人员", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法对电梯安全工作开展监督检查的", ["发现在用电梯存在事故隐患未依法进行处理的", "在接到投诉、举报后未依法及时进行处理的", "发现违法行为未依法进行查处的", "在应急救援工作中失职的", "其他不依法履行本条例规定职责的"]⟩
theorem rule_d935fa7b2b65_29 (e : Evidence) :
    review check_d935fa7b2b65_29 e = .matched ↔ supported check_d935fa7b2b65_29 e :=
  matched_iff check_d935fa7b2b65_29 e
example : tests check_d935fa7b2b65_29 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第四十六条（节选）　交通运输主管部门和其他有关部门及其工作人员不履行本条例规定的职责，玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_f0df844969d1_46 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "交通运输主管部门和其他有关部门及其工作人员不履行本条例规定的职责，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_f0df844969d1_46 (e : Evidence) :
    review check_f0df844969d1_46 e = .matched ↔ supported check_f0df844969d1_46 e :=
  matched_iff check_f0df844969d1_46 e
example : tests check_f0df844969d1_46 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
