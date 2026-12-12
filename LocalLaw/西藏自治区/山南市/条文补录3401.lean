import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第三十二条（节选）　市、县（区）人民政府有关部门，乡（镇）人民政府、街道办事处及其工作人员未依照本条例履行职责或者有其他玩忽职守、滥用职权、徇私舞弊行为的，对直接负责的主管人员和其他责任人员依法给予处分。
履职行为处分核对
-/
def check_22bdd2e2cd33_32 : Rule := ⟨"", "对直接负责的主管人员和其他责任人员依法给予处分", none, some "直接负责的主管人员和其他责任人员", .discipline,
    "市、县（区）人民政府有关部门，乡（镇）人民政府、街道办事处及其工作人员未依照本条例履行职责或者有其他玩忽职守、滥用职权、徇私舞弊行为的", []⟩
theorem rule_22bdd2e2cd33_32 (e : Evidence) :
    review check_22bdd2e2cd33_32 e = .matched ↔ supported check_22bdd2e2cd33_32 e :=
  matched_iff check_22bdd2e2cd33_32 e
example : tests check_22bdd2e2cd33_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第四十九条（节选）　城市管理主管部门和其他有关部门工作人员，在城市建设管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_45e070625b82_49 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "城市管理主管部门和其他有关部门工作人员，在城市建设管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_45e070625b82_49 (e : Evidence) :
    review check_45e070625b82_49 e = .matched ↔ supported check_45e070625b82_49 e :=
  matched_iff check_45e070625b82_49 e
example : tests check_45e070625b82_49 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第三十八条（节选）　市、县（区、市）人民政府文化和旅游主管部门及其他有关部门在促进文化旅游融合发展工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_1e7beb315855_38 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "市、县（区、市）人民政府文化和旅游主管部门及其他有关部门在促进文化旅游融合发展工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_1e7beb315855_38 (e : Evidence) :
    review check_1e7beb315855_38 e = .matched ↔ supported check_1e7beb315855_38 e :=
  matched_iff check_1e7beb315855_38 e
example : tests check_1e7beb315855_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第四十七条（节选）　从事雅鲁藏布江流域保护工作的监管部门及其工作人员，未依法履行管理职责或者滥用职权、徇私舞弊、玩忽职守的，由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_c45053ce1cc2_47 : Rule := ⟨"", "由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分", some "有关部门", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "从事雅鲁藏布江流域保护工作的监管部门及其工作人员，未依法履行管理职责或者滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_c45053ce1cc2_47 (e : Evidence) :
    review check_c45053ce1cc2_47 e = .matched ↔ supported check_c45053ce1cc2_47 e :=
  matched_iff check_c45053ce1cc2_47 e
example : tests check_c45053ce1cc2_47 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
