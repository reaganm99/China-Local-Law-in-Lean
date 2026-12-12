import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第四十条（节选）　城市绿化行政主管部门及其他有关部门工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管机关依法给予处分。
履职行为处分核对
-/
def check_e84057daca7b_40 : Rule := ⟨"", "由其所在单位或者上级主管机关依法给予处分", some "其所在单位或者上级主管机关", none, .discipline,
    "城市绿化行政主管部门及其他有关部门工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_e84057daca7b_40 (e : Evidence) :
    review check_e84057daca7b_40 e = .matched ↔ supported check_e84057daca7b_40 e :=
  matched_iff check_e84057daca7b_40 e
example : tests check_e84057daca7b_40 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第三十二条（节选）　有关部门在文明行为促进工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_4fdea2e1b9e2_32 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关部门在文明行为促进工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_4fdea2e1b9e2_32 (e : Evidence) :
    review check_4fdea2e1b9e2_32 e = .matched ↔ supported check_4fdea2e1b9e2_32 e :=
  matched_iff check_4fdea2e1b9e2_32 e
example : tests check_4fdea2e1b9e2_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《伊春市红松保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac98399741f3
原文节选
第十八条（节选）　红松保护行政主管部门、相关部门及其工作人员在保护管理工作中滥用职权、玩忽职守、徇私舞弊的，由有关行政机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_5c992a948841_18 : Rule := ⟨"", "由有关行政机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有关行政机关或者监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "红松保护行政主管部门、相关部门及其工作人员在保护管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_5c992a948841_18 (e : Evidence) :
    review check_5c992a948841_18 e = .matched ↔ supported check_5c992a948841_18 e :=
  matched_iff check_5c992a948841_18 e
example : tests check_5c992a948841_18 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文节选
第二十一条（节选）　市容环境卫生主管部门和其他有关部门工作人员不依法履行监督管理职责，滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_7e07b7ef9d38_21 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市容环境卫生主管部门和其他有关部门工作人员不依法履行监督管理职责，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_7e07b7ef9d38_21 (e : Evidence) :
    review check_7e07b7ef9d38_21 e = .matched ↔ supported check_7e07b7ef9d38_21 e :=
  matched_iff check_7e07b7ef9d38_21 e
example : tests check_7e07b7ef9d38_21 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
