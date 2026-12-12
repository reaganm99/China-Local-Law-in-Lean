import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当提出书面报告，说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_94b268257578_23 : Rule := ⟨"市人民代表大会", "法规案", .listed, .report, true,
    some "主席团", some "大会"⟩
theorem rule_94b268257578_23 (e : Evidence) :
    review check_94b268257578_23 e = .missingStep ↔ gap check_94b268257578_23 e :=
  gap_iff check_94b268257578_23 e
example : tests check_94b268257578_23 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .missingStep,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第三十九条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当提出书面报告，说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_94b268257578_39 : Rule := ⟨"常务委员会", "法规案", .listed, .report, true,
    some "主任会议", some "常务委员会"⟩
theorem rule_94b268257578_39 (e : Evidence) :
    review check_94b268257578_39 e = .missingStep ↔ gap check_94b268257578_39 e :=
  gap_iff check_94b268257578_39 e
example : tests check_94b268257578_39 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .missingStep,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

end LocalLaw.Supplement
