import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第三十七条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当提出书面报告，说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_de809fdb6188_37 : Rule := ⟨"常务委员会", "法规案", .listed, .report, true,
    some "主任会议", some "常务委员会"⟩
theorem rule_de809fdb6188_37 (e : Evidence) :
    review check_de809fdb6188_37 e = .missingStep ↔ gap check_de809fdb6188_37 e :=
  gap_iff check_de809fdb6188_37 e
example : tests check_de809fdb6188_37 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .missingStep,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第二十九条（节选）　列入会议议程的议案，在交付表决前，提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_e565cc57b887_29 : Rule := ⟨"", "议案", .listed, .none, false,
    some "主席团", none⟩
theorem rule_e565cc57b887_29 (e : Evidence) :
    review check_e565cc57b887_29 e = .missingStep ↔ gap check_e565cc57b887_29 e :=
  gap_iff check_e565cc57b887_29 e
example : tests check_e565cc57b887_29 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

end LocalLaw.Supplement
