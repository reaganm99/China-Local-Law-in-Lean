import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第二十一条（节选）　列入常务委员会会议议程的议案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_31051b4ec6b7_21 : Rule := ⟨"常务委员会", "议案", .listed, .none, true,
    some "主任会议", none⟩
theorem rule_31051b4ec6b7_21 (e : Evidence) :
    review check_31051b4ec6b7_21 e = .missingStep ↔ gap check_31051b4ec6b7_21 e :=
  gap_iff check_31051b4ec6b7_21 e
example : tests check_31051b4ec6b7_21 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第三十四条（节选）　列入会议议程的议案，在交付表决前，提案人要求撤回的，经主席团同意，并向大会报告，会议对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_bbf407120c28_34 : Rule := ⟨"", "议案", .listed, .none, false,
    some "主席团", some "大会"⟩
theorem rule_bbf407120c28_34 (e : Evidence) :
    review check_bbf407120c28_34 e = .missingStep ↔ gap check_bbf407120c28_34 e :=
  gap_iff check_bbf407120c28_34 e
example : tests check_bbf407120c28_34 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_50e926db5f3d_26 : Rule := ⟨"市人民代表大会", "法规案", .listed, .none, true,
    some "主席团", some "大会"⟩
theorem rule_50e926db5f3d_26 (e : Evidence) :
    review check_50e926db5f3d_26 e = .missingStep ↔ gap check_50e926db5f3d_26 e :=
  gap_iff check_50e926db5f3d_26 e
example : tests check_50e926db5f3d_26 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第五十三条（节选）　向市人民代表大会及其常务委员会提出的法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_50e926db5f3d_53 : Rule := ⟨"市人民代表大会及其常务委员会", "法规案", .early, .none, false,
    none, none⟩
theorem rule_50e926db5f3d_53 (e : Evidence) :
    review check_50e926db5f3d_53 e = .missingStep ↔ gap check_50e926db5f3d_53 e :=
  gap_iff check_50e926db5f3d_53 e
example : tests check_50e926db5f3d_53 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

end LocalLaw.Supplement
