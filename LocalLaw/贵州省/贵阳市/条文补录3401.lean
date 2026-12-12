import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第五十五条（节选）　有关部门及其工作人员在管理活动中玩忽职守、滥用职权、徇私舞弊的，由监察机关或者上级主管部门对直接负责的主管人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_eb030e4753ed_55 : Rule := ⟨"", "由监察机关或者上级主管部门对直接负责的主管人员和直接责任人员依法给予处分", some "监察机关或者上级主管部门", some "直接负责的主管人员和直接责任人员", .discipline,
    "有关部门及其工作人员在管理活动中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_eb030e4753ed_55 (e : Evidence) :
    review check_eb030e4753ed_55 e = .matched ↔ supported check_eb030e4753ed_55 e :=
  matched_iff check_eb030e4753ed_55 e
example : tests check_eb030e4753ed_55 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第四十条（节选）　市政设施管理工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者有关机关依法给予处分；
履职行为处分核对
-/
def check_4af20b95db40_40 : Rule := ⟨"", "由其所在单位或者有关机关依法给予处分", some "其所在单位或者有关机关", none, .discipline,
    "市政设施管理工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_4af20b95db40_40 (e : Evidence) :
    review check_4af20b95db40_40 e = .matched ↔ supported check_4af20b95db40_40 e :=
  matched_iff check_4af20b95db40_40 e
example : tests check_4af20b95db40_40 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第三十八条（节选）　有关主管部门及其工作人员违反本条例规定，在民用建筑节能工作中玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者有关机关依法给予处分。
履职行为处分核对
-/
def check_83ead596ad44_38 : Rule := ⟨"", "由其所在单位或者有关机关依法给予处分", some "其所在单位或者有关机关", none, .discipline,
    "有关主管部门及其工作人员违反本条例规定，在民用建筑节能工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_83ead596ad44_38 (e : Evidence) :
    review check_83ead596ad44_38 e = .matched ↔ supported check_83ead596ad44_38 e :=
  matched_iff check_83ead596ad44_38 e
example : tests check_83ead596ad44_38 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第三十四条（节选）　湿地公园主管部门和管理机构的工作人员不履行规定职责，玩忽职守、徇私枉法、滥用职权的，依法给予行政处分。
履职行为行政处分核对
-/
def check_c73f9a51d1e1_34 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "湿地公园主管部门和管理机构的工作人员不履行规定职责，玩忽职守、徇私枉法、滥用职权的", []⟩
theorem rule_c73f9a51d1e1_34 (e : Evidence) :
    review check_c73f9a51d1e1_34 e = .matched ↔ supported check_c73f9a51d1e1_34 e :=
  matched_iff check_c73f9a51d1e1_34 e
example : tests check_c73f9a51d1e1_34 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第三十二条（节选）　国家工作人员在科普工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_c61c8de13d92_32 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "国家工作人员在科普工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_c61c8de13d92_32 (e : Evidence) :
    review check_c61c8de13d92_32 e = .matched ↔ supported check_c61c8de13d92_32 e :=
  matched_iff check_c61c8de13d92_32 e
example : tests check_c61c8de13d92_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
