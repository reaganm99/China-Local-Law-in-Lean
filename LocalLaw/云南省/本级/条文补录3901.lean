import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第二十八条（节选）　列入省人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。
表决前撤回程序核对
-/
def check_97c3cc85b930_28 : Rule := ⟨"省人民代表大会", "地方性法规案", .listed, .none, true,
    some "主席团", some "大会"⟩
theorem rule_97c3cc85b930_28 (e : Evidence) :
    review check_97c3cc85b930_28 e = .missingStep ↔ gap check_97c3cc85b930_28 e :=
  gap_iff check_97c3cc85b930_28 e
example : tests check_97c3cc85b930_28 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第二十七条（节选）　列入常务委员会会议议程的议案，在交付表决前，提案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_3160e2171dd0_27 : Rule := ⟨"常务委员会", "议案", .listed, .none, false,
    some "主任会议", none⟩
theorem rule_3160e2171dd0_27 (e : Evidence) :
    review check_3160e2171dd0_27 e = .missingStep ↔ gap check_3160e2171dd0_27 e :=
  gap_iff check_3160e2171dd0_27 e
example : tests check_3160e2171dd0_27 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第三十八条（节选）　列入会议议程的议案，在交付大会全体会议表决前，提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_b8a7c30951b7_38 : Rule := ⟨"", "议案", .listed, .none, false,
    some "主席团", none⟩
theorem rule_b8a7c30951b7_38 (e : Evidence) :
    review check_b8a7c30951b7_38 e = .missingStep ↔ gap check_b8a7c30951b7_38 e :=
  gap_iff check_b8a7c30951b7_38 e
example : tests check_b8a7c30951b7_38 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

end LocalLaw.Supplement
