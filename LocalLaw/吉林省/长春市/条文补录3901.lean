import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第二十八条（节选）　列入常务委员会会议议程的议案，在交付表决前，提案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_9873515ea450_28 : Rule := ⟨"常务委员会", "议案", .listed, .none, false,
    some "主任会议", none⟩
theorem rule_9873515ea450_28 (e : Evidence) :
    review check_9873515ea450_28 e = .missingStep ↔ gap check_9873515ea450_28 e :=
  gap_iff check_9873515ea450_28 e
example : tests check_9873515ea450_28 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第三十三条（节选）　向市人民代表大会提出的议案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_ba56b5dabdff_33 : Rule := ⟨"市人民代表大会", "议案", .early, .none, false,
    none, none⟩
theorem rule_ba56b5dabdff_33 (e : Evidence) :
    review check_ba56b5dabdff_33 e = .missingStep ↔ gap check_ba56b5dabdff_33 e :=
  gap_iff check_ba56b5dabdff_33 e
example : tests check_ba56b5dabdff_33 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第三十六条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_3808b0159140_36 : Rule := ⟨"常务委员会", "法规案", .listed, .none, true,
    some "主任会议", some "常务委员会"⟩
theorem rule_3808b0159140_36 (e : Evidence) :
    review check_3808b0159140_36 e = .missingStep ↔ gap check_3808b0159140_36 e :=
  gap_iff check_3808b0159140_36 e
example : tests check_3808b0159140_36 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

end LocalLaw.Supplement
