import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第三十六条（节选）　违反本条例规定，有关部门及其工作人员在出租房安全管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_f4fe4f2bf951_36 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，有关部门及其工作人员在出租房安全管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_f4fe4f2bf951_36 (e : Evidence) :
    review check_f4fe4f2bf951_36 e = .matched ↔ supported check_f4fe4f2bf951_36 e :=
  matched_iff check_f4fe4f2bf951_36 e
example : tests check_f4fe4f2bf951_36 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第三十七条（节选）　国家机关及其工作人员在红色文化资源保护利用工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_baf2b0814e43_37 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在红色文化资源保护利用工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_baf2b0814e43_37 (e : Evidence) :
    review check_baf2b0814e43_37 e = .matched ↔ supported check_baf2b0814e43_37 e :=
  matched_iff check_baf2b0814e43_37 e
example : tests check_baf2b0814e43_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第五十条（节选）　从事雅鲁藏布江流域保护工作的监管部门及其工作人员，未依法履行管理职责或者滥用职权、徇私舞弊、玩忽职守的，由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分;
履职行为处分核对
-/
def check_bca12989c8dc_50 : Rule := ⟨"", "由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分", some "有关部门", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "从事雅鲁藏布江流域保护工作的监管部门及其工作人员，未依法履行管理职责或者滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_bca12989c8dc_50 (e : Evidence) :
    review check_bca12989c8dc_50 e = .matched ↔ supported check_bca12989c8dc_50 e :=
  matched_iff check_bca12989c8dc_50 e
example : tests check_bca12989c8dc_50 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
