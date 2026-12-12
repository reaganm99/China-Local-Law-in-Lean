import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第二十九条（节选）　城市绿化行政主管部门和相关行政主管部门及其工作人员违反本条例规定，在城市绿化工作中玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管机关、监察机关依法给予处分。
履职行为处分核对
-/
def check_82f56865cb01_29 : Rule := ⟨"", "由其所在单位或者上级主管机关、监察机关依法给予处分", some "其所在单位或者上级主管机关、监察机关", none, .discipline,
    "城市绿化行政主管部门和相关行政主管部门及其工作人员违反本条例规定，在城市绿化工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_82f56865cb01_29 (e : Evidence) :
    review check_82f56865cb01_29 e = .matched ↔ supported check_82f56865cb01_29 e :=
  matched_iff check_82f56865cb01_29 e
example : tests check_82f56865cb01_29 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第三十八条（节选）　有关主管部门及其工作人员违反本条例规定，在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守、弄虚作假的，由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_31e7b31fb763_38 : Rule := ⟨"", "由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分", some "有关机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关主管部门及其工作人员违反本条例规定，在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守、弄虚作假的", []⟩
theorem rule_31e7b31fb763_38 (e : Evidence) :
    review check_31e7b31fb763_38 e = .matched ↔ supported check_31e7b31fb763_38 e :=
  matched_iff check_31e7b31fb763_38 e
example : tests check_31e7b31fb763_38 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第二十七条（节选）　有关行政主管部门及其工作人员违反本条例规定，在海绵城市建设管理工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关依法对负有责任的主管人员和其他直接责任人员给予处分。
履职行为处分核对
-/
def check_f5a665315370_27 : Rule := ⟨"", "由有权机关依法对负有责任的主管人员和其他直接责任人员给予处分", some "有权机关", some "负有责任的主管人员和其他直接责任人员", .discipline,
    "有关行政主管部门及其工作人员违反本条例规定，在海绵城市建设管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_f5a665315370_27 (e : Evidence) :
    review check_f5a665315370_27 e = .matched ↔ supported check_f5a665315370_27 e :=
  matched_iff check_f5a665315370_27 e
example : tests check_f5a665315370_27 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
