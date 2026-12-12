import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第二十四条（节选）　向市人民代表大会提出的法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_1cf7b48db569_24 : Rule := ⟨"市人民代表大会", "法规案", .early, .none, false,
    none, none⟩
theorem rule_1cf7b48db569_24 (e : Evidence) :
    review check_1cf7b48db569_24 e = .missingStep ↔ gap check_1cf7b48db569_24 e :=
  gap_iff check_1cf7b48db569_24 e
example : tests check_1cf7b48db569_24 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_1cf7b48db569_29 : Rule := ⟨"市人民代表大会", "法规案", .listed, .none, true,
    some "主席团", some "大会"⟩
theorem rule_1cf7b48db569_29 (e : Evidence) :
    review check_1cf7b48db569_29 e = .missingStep ↔ gap check_1cf7b48db569_29 e :=
  gap_iff check_1cf7b48db569_29 e
example : tests check_1cf7b48db569_29 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第三十四条（节选）　向常务委员会提出的法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_1cf7b48db569_34 : Rule := ⟨"常务委员会", "法规案", .early, .none, false,
    none, none⟩
theorem rule_1cf7b48db569_34 (e : Evidence) :
    review check_1cf7b48db569_34 e = .missingStep ↔ gap check_1cf7b48db569_34 e :=
  gap_iff check_1cf7b48db569_34 e
example : tests check_1cf7b48db569_34 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

end LocalLaw.Supplement
