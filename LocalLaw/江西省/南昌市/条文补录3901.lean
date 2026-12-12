import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第二十九条（节选）　列入会议议程的议案，在交付大会表决前，提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_04048ecbfdd0_29 : Rule := ⟨"", "议案", .listed, .none, false,
    some "主席团", none⟩
theorem rule_04048ecbfdd0_29 (e : Evidence) :
    review check_04048ecbfdd0_29 e = .missingStep ↔ gap check_04048ecbfdd0_29 e :=
  gap_iff check_04048ecbfdd0_29 e
example : tests check_04048ecbfdd0_29 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第四十四条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，会议对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_3147a4f1ca12_44 : Rule := ⟨"常务委员会", "法规案", .listed, .none, true,
    some "主任会议", some "常务委员会"⟩
theorem rule_3147a4f1ca12_44 (e : Evidence) :
    review check_3147a4f1ca12_44 e = .missingStep ↔ gap check_3147a4f1ca12_44 e :=
  gap_iff check_3147a4f1ca12_44 e
example : tests check_3147a4f1ca12_44 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

end LocalLaw.Supplement
