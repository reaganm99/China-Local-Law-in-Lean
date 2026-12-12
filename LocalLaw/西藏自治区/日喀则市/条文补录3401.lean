import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第六十一条（节选）　城市管理主管部门和其他有关部门工作人员，在城市管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_1dd3474418d0_61 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "城市管理主管部门和其他有关部门工作人员，在城市管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_1dd3474418d0_61 (e : Evidence) :
    review check_1dd3474418d0_61 e = .matched ↔ supported check_1dd3474418d0_61 e :=
  matched_iff check_1dd3474418d0_61 e
example : tests check_1dd3474418d0_61 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第三十五条（节选）　市、县（区）人民政府供水主管部门和其他有关部门在城镇供水用水监督管理工作中，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_ce05725505c1_35 : Rule := ⟨"", "对直接负责的主管人员和直接责任人员依法给予处分", none, some "直接负责的主管人员和直接责任人员", .discipline,
    "市、县（区）人民政府供水主管部门和其他有关部门在城镇供水用水监督管理工作中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_ce05725505c1_35 (e : Evidence) :
    review check_ce05725505c1_35 e = .matched ↔ supported check_ce05725505c1_35 e :=
  matched_iff check_ce05725505c1_35 e
example : tests check_ce05725505c1_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第二十八条（节选）　有关部门及其工作人员在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_70d7f58dc077_28 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "有关部门及其工作人员在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_70d7f58dc077_28 (e : Evidence) :
    review check_70d7f58dc077_28 e = .matched ↔ supported check_70d7f58dc077_28 e :=
  matched_iff check_70d7f58dc077_28 e
example : tests check_70d7f58dc077_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第四十一条（节选）　市、县（区）房地产行政主管部门、其他部门及其工作人员在物业管理活动监督管理工作中，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_b6f896f333dd_41 : Rule := ⟨"", "对直接负责的主管人员和直接责任人员依法给予处分", none, some "直接负责的主管人员和直接责任人员", .discipline,
    "市、县（区）房地产行政主管部门、其他部门及其工作人员在物业管理活动监督管理工作中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_b6f896f333dd_41 (e : Evidence) :
    review check_b6f896f333dd_41 e = .matched ↔ supported check_b6f896f333dd_41 e :=
  matched_iff check_b6f896f333dd_41 e
example : tests check_b6f896f333dd_41 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第五十一条（节选）　从事雅鲁藏布江流域保护工作的监管部门及其工作人员，未依法履行管理职责或者滥用职权、徇私舞弊、玩忽职守的，由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_9b3688ca4533_51 : Rule := ⟨"", "由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分", some "有关部门", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "从事雅鲁藏布江流域保护工作的监管部门及其工作人员，未依法履行管理职责或者滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_9b3688ca4533_51 (e : Evidence) :
    review check_9b3688ca4533_51 e = .matched ↔ supported check_9b3688ca4533_51 e :=
  matched_iff check_9b3688ca4533_51 e
example : tests check_9b3688ca4533_51 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
