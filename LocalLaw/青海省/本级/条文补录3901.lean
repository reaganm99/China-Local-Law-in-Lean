import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第四十一条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该地方性法规案的审议即行终止。
表决前撤回程序核对
-/
def check_e847b4816944_41 : Rule := ⟨"常务委员会", "地方性法规案", .listed, .none, true,
    some "主任会议", some "常务委员会"⟩
theorem rule_e847b4816944_41 (e : Evidence) :
    review check_e847b4816944_41 e = .missingStep ↔ gap check_e847b4816944_41 e :=
  gap_iff check_e847b4816944_41 e
example : tests check_e847b4816944_41 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第二十九条（节选）　列入常务委员会会议议程的议案，在交付表决前，提案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_e2000a668a9f_29 : Rule := ⟨"常务委员会", "议案", .listed, .none, false,
    some "主任会议", none⟩
theorem rule_e2000a668a9f_29 (e : Evidence) :
    review check_e2000a668a9f_29 e = .missingStep ↔ gap check_e2000a668a9f_29 e :=
  gap_iff check_e2000a668a9f_29 e
example : tests check_e2000a668a9f_29 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第二十九条（节选）　列入会议议程的议案，在交付大会表决前，提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_b84ce2eb02a2_29 : Rule := ⟨"", "议案", .listed, .none, false,
    some "主席团", none⟩
theorem rule_b84ce2eb02a2_29 (e : Evidence) :
    review check_b84ce2eb02a2_29 e = .missingStep ↔ gap check_b84ce2eb02a2_29 e :=
  gap_iff check_b84ce2eb02a2_29 e
example : tests check_b84ce2eb02a2_29 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

end LocalLaw.Supplement
