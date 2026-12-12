import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第二十四条（节选）　市、县（区）人民政府和有关部门及其工作人员在黄山传统名茶保护和管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_804c3d8efeb6_24 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市、县（区）人民政府和有关部门及其工作人员在黄山传统名茶保护和管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_804c3d8efeb6_24 (e : Evidence) :
    review check_804c3d8efeb6_24 e = .matched ↔ supported check_804c3d8efeb6_24 e :=
  matched_iff check_804c3d8efeb6_24 e
example : tests check_804c3d8efeb6_24 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第三十五条（节选）　负有养犬管理职责的行政管理部门及其工作人员滥用职权、玩忽职守、徇私舞弊或者未按照本条例规定履行职责的，对主管人员和直接责任人依法给予处分。
履职行为处分核对
-/
def check_1697c28ebab5_35 : Rule := ⟨"", "对主管人员和直接责任人依法给予处分", none, some "主管人员和直接责任人", .discipline,
    "负有养犬管理职责的行政管理部门及其工作人员滥用职权、玩忽职守、徇私舞弊或者未按照本条例规定履行职责的", []⟩
theorem rule_1697c28ebab5_35 (e : Evidence) :
    review check_1697c28ebab5_35 e = .matched ↔ supported check_1697c28ebab5_35 e :=
  matched_iff check_1697c28ebab5_35 e
example : tests check_1697c28ebab5_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第二十二条（节选）　市、县（区）人民政府及其有关部门在制止餐饮浪费监督管理过程中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_68630ddc37b0_22 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县（区）人民政府及其有关部门在制止餐饮浪费监督管理过程中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_68630ddc37b0_22 (e : Evidence) :
    review check_68630ddc37b0_22 e = .matched ↔ supported check_68630ddc37b0_22 e :=
  matched_iff check_68630ddc37b0_22 e
example : tests check_68630ddc37b0_22 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第二十七条（节选）　徽州文书档案主管部门和有关部门国家工作人员在徽州文书档案收集、保护、利用及其监督管理过程中，滥用职权、玩忽职守、徇私舞弊等造成徽州文书档案损毁或者流失的，对负有责任的主管人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_29a86f92f04e_27 : Rule := ⟨"", "对负有责任的主管人员和直接责任人员依法给予处分", none, some "负有责任的主管人员和直接责任人员", .discipline,
    "徽州文书档案主管部门和有关部门国家工作人员在徽州文书档案收集、保护、利用及其监督管理过程中，滥用职权、玩忽职守、徇私舞弊等造成徽州文书档案损毁或者流失的", []⟩
theorem rule_29a86f92f04e_27 (e : Evidence) :
    review check_29a86f92f04e_27 e = .matched ↔ supported check_29a86f92f04e_27 e :=
  matched_iff check_29a86f92f04e_27 e
example : tests check_29a86f92f04e_27 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
