import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第十八条（节选）　列入常务委员会会议议程的议案，在交付表决前，提案人要求撤回的，经主任会议同意，会议对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_5b9d75f7c1e4_18 : Rule := ⟨"常务委员会", "议案", .listed, .none, false,
    some "主任会议", none⟩
theorem rule_5b9d75f7c1e4_18 (e : Evidence) :
    review check_5b9d75f7c1e4_18 e = .missingStep ↔ gap check_5b9d75f7c1e4_18 e :=
  gap_iff check_5b9d75f7c1e4_18 e
example : tests check_5b9d75f7c1e4_18 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第二十九条（节选）　列入会议议程的议案，在交付大会表决前，提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_c00bf9c04d49_29 : Rule := ⟨"", "议案", .listed, .none, false,
    some "主席团", none⟩
theorem rule_c00bf9c04d49_29 (e : Evidence) :
    review check_c00bf9c04d49_29 e = .missingStep ↔ gap check_c00bf9c04d49_29 e :=
  gap_iff check_c00bf9c04d49_29 e
example : tests check_c00bf9c04d49_29 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第三十二条（节选）　列入省人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_797d3d25c0f4_32 : Rule := ⟨"省人民代表大会", "法规案", .listed, .none, true,
    some "主席团", some "大会"⟩
theorem rule_797d3d25c0f4_32 (e : Evidence) :
    review check_797d3d25c0f4_32 e = .missingStep ↔ gap check_797d3d25c0f4_32 e :=
  gap_iff check_797d3d25c0f4_32 e
example : tests check_797d3d25c0f4_32 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第五十条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_797d3d25c0f4_50 : Rule := ⟨"常务委员会", "法规案", .listed, .none, true,
    some "主任会议", some "常务委员会"⟩
theorem rule_797d3d25c0f4_50 (e : Evidence) :
    review check_797d3d25c0f4_50 e = .missingStep ↔ gap check_797d3d25c0f4_50 e :=
  gap_iff check_797d3d25c0f4_50 e
example : tests check_797d3d25c0f4_50 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

end LocalLaw.Supplement
