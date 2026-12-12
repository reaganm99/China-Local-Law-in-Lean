import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第二十八条（节选）　列入常务委员会会议议程的议案，在交付表决前，提案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_b7c33371cae0_28 : Rule := ⟨"常务委员会", "议案", .listed, .none, false,
    some "主任会议", none⟩
theorem rule_b7c33371cae0_28 (e : Evidence) :
    review check_b7c33371cae0_28 e = .missingStep ↔ gap check_b7c33371cae0_28 e :=
  gap_iff check_b7c33371cae0_28 e
example : tests check_b7c33371cae0_28 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第二十八条（节选）　列入会议议程的议案，在交付大会表决前，提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_0e2a86c0d302_28 : Rule := ⟨"", "议案", .listed, .none, false,
    some "主席团", none⟩
theorem rule_0e2a86c0d302_28 (e : Evidence) :
    review check_0e2a86c0d302_28 e = .missingStep ↔ gap check_0e2a86c0d302_28 e :=
  gap_iff check_0e2a86c0d302_28 e
example : tests check_0e2a86c0d302_28 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第二十四条（节选）　向省人民代表大会提出的法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_5801dd930fe3_24 : Rule := ⟨"省人民代表大会", "法规案", .early, .none, false,
    none, none⟩
theorem rule_5801dd930fe3_24 (e : Evidence) :
    review check_5801dd930fe3_24 e = .missingStep ↔ gap check_5801dd930fe3_24 e :=
  gap_iff check_5801dd930fe3_24 e
example : tests check_5801dd930fe3_24 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第三十八条（节选）　向常务委员会提出的法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_5801dd930fe3_38 : Rule := ⟨"常务委员会", "法规案", .early, .none, false,
    none, none⟩
theorem rule_5801dd930fe3_38 (e : Evidence) :
    review check_5801dd930fe3_38 e = .missingStep ↔ gap check_5801dd930fe3_38 e :=
  gap_iff check_5801dd930fe3_38 e
example : tests check_5801dd930fe3_38 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

end LocalLaw.Supplement
